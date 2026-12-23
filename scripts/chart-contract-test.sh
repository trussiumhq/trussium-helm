#!/bin/sh

set -eu

repository_root="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
chart="$repository_root/charts/trussium"
custom_values="$repository_root/tests/fixtures/custom-values.yaml"
network_policy_values="$repository_root/tests/fixtures/network-policy-values.yaml"
ingress_values="$repository_root/tests/fixtures/ingress-values.yaml"
mcp_sandbox_values="$repository_root/tests/fixtures/mcp-sandbox-values.yaml"
default_render="$(mktemp)"
custom_render="$(mktemp)"
service_monitor_render="$(mktemp)"
network_policy_render="$(mktemp)"
ingress_render="$(mktemp)"
model_serving_render="$(mktemp)"
mcp_sandbox_render="$(mktemp)"
error_output="$(mktemp)"

cleanup() {
    rm -f "$default_render" "$custom_render" "$service_monitor_render" "$network_policy_render" "$ingress_render" "$model_serving_render" "$mcp_sandbox_render" "$error_output"
}
trap cleanup EXIT INT TERM

fail() {
    echo "chart contract failure: $*" >&2
    exit 1
}

assert_equal() {
    actual="$1"
    expected="$2"
    description="$3"
    [ "$actual" = "$expected" ] || fail "$description: expected '$expected', got '$actual'"
}

assert_contains() {
    needle="$1"
    file="$2"
    description="$3"
    grep -Fq "$needle" "$file" || fail "$description: missing '$needle'"
}

assert_not_contains() {
    needle="$1"
    file="$2"
    description="$3"
    if grep -Fq "$needle" "$file"; then
        fail "$description: found '$needle'"
    fi
}

expect_template_failure() {
    description="$1"
    shift
    if helm template trussium "$chart" "$@" > /dev/null 2>"$error_output"; then
        fail "$description: template unexpectedly succeeded"
    fi
}

command -v helm >/dev/null 2>&1 || fail "helm is required"
command -v yq >/dev/null 2>&1 || fail "yq is required"
command -v jq >/dev/null 2>&1 || fail "jq is required"

helm lint --strict "$chart"
helm lint --strict "$chart" --values "$custom_values"
helm template trussium "$chart" --namespace trussium-system >"$default_render"
helm template trussium "$chart" --namespace trussium-custom \
    --values "$custom_values" \
    --set observability.serviceMonitor.enabled=true >"$custom_render"
helm template trussium "$chart" --namespace trussium-monitoring \
    --set observability.serviceMonitor.enabled=true \
    --set observability.serviceMonitor.namespace=monitoring \
    --set observability.serviceMonitor.labels.team=platform \
    --set observability.serviceMonitor.interval=15s \
    --set observability.serviceMonitor.scrapeTimeout=5s >"$service_monitor_render"
helm lint --strict "$chart" --values "$network_policy_values"
helm template trussium "$chart" --namespace trussium-network \
    --values "$network_policy_values" >"$network_policy_render"
helm lint --strict "$chart" --values "$ingress_values"
helm template trussium "$chart" --namespace trussium-ingress \
    --values "$ingress_values" >"$ingress_render"
helm template trussium "$chart" --namespace trussium-serving \
    --set modelServing.enabled=true \
    --set-string modelServing.endpoint=http://vllm.inference.svc:8000/v1 >"$model_serving_render"
helm lint --strict "$chart" --values "$mcp_sandbox_values"
helm template trussium "$chart" --namespace trussium-system \
    --values "$mcp_sandbox_values" >"$mcp_sandbox_render"

assert_equal "$(yq -r 'select(.kind == "Deployment") | .metadata.name' "$default_render")" \
    "trussium" "default deployment name"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.revisionHistoryLimit' "$default_render")" \
    "3" "revision history limit"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.securityContext.runAsUser' "$default_render")" \
    "10001" "runtime UID"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.securityContext.runAsGroup' "$default_render")" \
    "10001" "runtime GID"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.securityContext.seccompProfile.type' "$default_render")" \
    "RuntimeDefault" "seccomp profile"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].image' "$default_render")" \
    "ghcr.io/trussiumhq/trussium:1.27.0" "default runtime image"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].ports[0].containerPort' "$default_render")" \
    "9000" "runtime port"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].securityContext.readOnlyRootFilesystem' "$default_render")" \
    "true" "read-only root filesystem"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].securityContext.capabilities.drop[0]' "$default_render")" \
    "ALL" "dropped capabilities"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].readinessProbe.httpGet.path' "$default_render")" \
    "/health/ready" "readiness probe"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.containers[0].livenessProbe.httpGet.path' "$default_render")" \
    "/health/live" "liveness probe"
assert_equal "$(yq -r 'select(.kind == "Service") | .spec.ports[0].port' "$default_render")" \
    "9000" "service port"
assert_equal "$(yq -r 'select(.kind == "Service") | .spec.ports[0].targetPort' "$default_render")" \
    "http" "service target port"
assert_equal "$(yq -r 'select(.kind == "HorizontalPodAutoscaler") | .spec.minReplicas' "$default_render")" \
    "2" "minimum autoscaler replicas"
assert_equal "$(yq -r 'select(.kind == "HorizontalPodAutoscaler") | .spec.maxReplicas' "$default_render")" \
    "10" "maximum autoscaler replicas"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_RUNTIME__CAPABILITY_AVAILABILITY_TIMEOUT_SECONDS' "$default_render")" \
    "1" "capability availability timeout"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_READINESS__DEPENDENCY_CHECKS_ENABLED' "$default_render")" \
    "false" "readiness disabled by default"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_OBSERVABILITY__METRICS_ENABLED' "$default_render")" \
    "true" "metrics enabled"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_OBSERVABILITY__TRACING_ENABLED' "$default_render")" \
    "false" "tracing disabled by default"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_PROVIDER__BASE_URL' "$default_render")" \
    "null" "model serving endpoint disabled by default"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_PROVIDER__BASE_URL' "$model_serving_render")" \
    "http://vllm.inference.svc:8000/v1" "external model serving endpoint"

assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.replicas' "$custom_render")" \
    "3" "custom replica count"
assert_equal "$(yq -r 'select(.kind == "Service") | .spec.type' "$custom_render")" \
    "LoadBalancer" "custom service type"
assert_equal "$(yq -r 'select(.kind == "Service") | .spec.ports[0].port' "$custom_render")" \
    "8080" "custom service port"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.template.spec.serviceAccountName' "$custom_render")" \
    "trussium-existing" "custom service account"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_READINESS__DEPENDENCY_CHECKS_ENABLED' "$custom_render")" \
    "true" "custom readiness enablement"
assert_equal "$(yq -r 'select(.kind == "ConfigMap") | .data.TRUSSIUM_OBSERVABILITY__TRACING_ENABLED' "$custom_render")" \
    "true" "custom tracing enablement"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .metadata.namespace' "$service_monitor_render")" \
    "monitoring" "ServiceMonitor namespace"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .spec.namespaceSelector.matchNames[0]' "$service_monitor_render")" \
    "trussium-monitoring" "ServiceMonitor target namespace"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .spec.selector.matchLabels["app.kubernetes.io/instance"]' "$service_monitor_render")" \
    "trussium" "ServiceMonitor instance selector"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .spec.endpoints[0].port' "$service_monitor_render")" \
    "http" "ServiceMonitor port"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .spec.endpoints[0].path' "$service_monitor_render")" \
    "/metrics" "ServiceMonitor path"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .spec.endpoints[0].interval' "$service_monitor_render")" \
    "15s" "ServiceMonitor interval"
assert_equal "$(yq -r 'select(.kind == "ServiceMonitor") | .metadata.labels.team' "$service_monitor_render")" \
    "platform" "ServiceMonitor custom label"

assert_not_contains "kind: Secret" "$default_render" "default credential rendering"
assert_not_contains "API_KEY" "$default_render" "credential key rendering"
assert_not_contains "grafana" "$default_render" "Grafana rendering"
assert_not_contains "loki" "$default_render" "Loki rendering"
assert_not_contains "tempo" "$default_render" "Tempo rendering"
assert_not_contains "alertmanager" "$default_render" "Alertmanager rendering"
assert_not_contains "ServiceMonitor" "$default_render" "ServiceMonitor rendering"
assert_not_contains "ServiceMonitor" "$custom_render" "metrics-disabled ServiceMonitor rendering"
assert_not_contains "NetworkPolicy" "$default_render" "default NetworkPolicy rendering"
assert_equal "$(yq -r 'select(.kind == "NetworkPolicy") | .spec.policyTypes[0]' "$network_policy_render")" \
    "Ingress" "NetworkPolicy ingress policy type"
assert_equal "$(yq -r 'select(.kind == "NetworkPolicy") | .spec.ingress[0].from[0].namespaceSelector.matchLabels["kubernetes.io/metadata.name"]' "$network_policy_render")" \
    "ingress-nginx" "NetworkPolicy ingress namespace"
assert_equal "$(yq -r 'select(.kind == "NetworkPolicy") | .spec.egress[0].ports[0].port' "$network_policy_render")" \
    "443" "NetworkPolicy provider port"
assert_equal "$(yq -r 'select(.kind == "NetworkPolicy") | .spec.egress[1].ports[0].port' "$network_policy_render")" \
    "53" "NetworkPolicy DNS port"
assert_not_contains "kind: Ingress" "$default_render" "default Ingress rendering"
assert_equal "$(yq -r 'select(.kind == "Ingress") | .spec.ingressClassName' "$ingress_render")" \
    "nginx" "Ingress class"
assert_equal "$(yq -r 'select(.kind == "Ingress") | .spec.rules[0].host' "$ingress_render")" \
    "api.example.com" "Ingress host"
assert_equal "$(yq -r 'select(.kind == "Ingress") | .spec.rules[0].http.paths[0].path' "$ingress_render")" \
    "/api" "Ingress path"
assert_equal "$(yq -r 'select(.kind == "Ingress") | .spec.rules[0].http.paths[0].backend.service.port.name' "$ingress_render")" \
    "http" "Ingress service port"
assert_equal "$(yq -r 'select(.kind == "Ingress") | .spec.tls[0].secretName' "$ingress_render")" \
    "trussium-tls" "Ingress TLS Secret"
assert_not_contains "PrometheusRule" "$default_render" "PrometheusRule rendering"

expect_template_failure "replicaCount schema" --set replicaCount=0
assert_contains "replicaCount" "$error_output" "replicaCount error"
expect_template_failure "autoscaling target schema" \
    --set autoscaling.targetCPUUtilizationPercentage=0
assert_contains "targetCPUUtilizationPercentage" "$error_output" "autoscaling target error"
expect_template_failure "unknown tracing value" --set observability.tracing.unexpected=true
assert_contains "Additional property" "$error_output" "unknown tracing error"
expect_template_failure "unknown readiness value" --set readiness.unexpected=true
assert_contains "Additional property" "$error_output" "unknown readiness error"
expect_template_failure "unknown runtime value" --set runtime.unexpected=true
assert_contains "Additional property" "$error_output" "unknown runtime error"
expect_template_failure "invalid capability deadline" \
    --set runtime.capabilityAvailabilityTimeoutSeconds=0
assert_contains "capabilityAvailabilityTimeoutSeconds" "$error_output" "capability deadline error"
expect_template_failure "enabled model serving requires a valid endpoint" \
    --set modelServing.enabled=true
assert_contains "endpoint" "$error_output" "model serving endpoint error"
expect_template_failure "enabled model serving rejects a non-URL endpoint" \
    --set modelServing.enabled=true --set-string modelServing.endpoint=not-a-url
assert_contains "endpoint" "$error_output" "invalid model serving endpoint error"
expect_template_failure "invalid readiness timeout" --set readiness.dependencyTimeoutSeconds=0
assert_contains "dependencyTimeoutSeconds" "$error_output" "readiness timeout error"
expect_template_failure "invalid tracing endpoint" \
    --set-string observability.tracing.otlpTracesEndpoint=grpc://collector:4317
assert_contains "otlpTracesEndpoint" "$error_output" "tracing endpoint error"
expect_template_failure "inverted autoscaling bounds" --set autoscaling.minReplicas=11
assert_contains "autoscaling.minReplicas must be less than or equal" "$error_output" "autoscaling bounds error"

helm template trussium "$chart" --set deploymentStrategy.type=Recreate >"$default_render"
assert_equal "$(yq -r 'select(.kind == "Deployment") | .spec.strategy | tojson' "$default_render" | jq -c .)" \
    '{"type":"Recreate"}' "recreate deployment strategy"

assert_not_contains "trussium-mcp-sandbox" "$default_render" "mcpSandbox disabled by default"
helm template trussium "$chart" --set mcpSandbox.enabled=true --set mcpSandbox.screenshotMaxDim=1024 >"$custom_render"
assert_contains "trussium-mcp-sandbox" "$custom_render" "mcpSandbox Deployment/Service/NetworkPolicy rendered"
assert_contains "SCREENSHOT_MAX_DIM" "$custom_render" "mcpSandbox screenshotMaxDim env rendered"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_NODE_ID") | .value][0]' "$custom_render")" \
    "trussium-mcp-sandbox.default" "stable generated Sandbox node ID"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.replicas' "$mcp_sandbox_render")" \
    "1" "single-identity MCP Sandbox replica"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_NODE_ID") | .value][0]' "$mcp_sandbox_render")" \
    "worker-ci.trussium-system" "stable MCP Sandbox node ID"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_ALLOWED_TOOLS") | .value][0]' "$mcp_sandbox_render")" \
    "get_workspace_info,read_file,search_files" "restricted Sandbox tool default"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_MDNS_ENABLED") | .value][0]' "$mcp_sandbox_render")" \
    "false" "Kubernetes uses Service DNS instead of mDNS"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_FLEET_APPROVAL_SECRET") | .valueFrom.secretKeyRef.key][0]' "$mcp_sandbox_render")" \
    "approval-secret" "approval secret is referenced, not rendered"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_TLS_KEYFILE") | .value][0]' "$mcp_sandbox_render")" \
    "/var/run/trussium/mcp-sandbox-tls/tls.key" "TLS key path"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.template.spec.containers[0].readinessProbe.httpGet.scheme' "$mcp_sandbox_render")" \
    "HTTPS" "TLS readiness probe"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.volumes[] | select(.name == "tls") | .secret.secretName][0]' "$mcp_sandbox_render")" \
    "worker-ci-tls" "TLS certificate Secret mount"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | [.spec.template.spec.containers[0].volumeMounts[] | select(.name == "tls") | .readOnly][0]' "$mcp_sandbox_render")" \
    "true" "TLS private key mount is read-only"
assert_equal "$(yq -r 'select(.kind == "Service" and .metadata.name == "trussium-mcp-sandbox") | .spec.type' "$mcp_sandbox_render")" \
    "ClusterIP" "Sandbox stays cluster-internal"
assert_equal "$(yq -r 'select(.kind == "Service" and .metadata.name == "trussium-mcp-sandbox") | .spec.ports[0].targetPort' "$mcp_sandbox_render")" \
    "https" "TLS service target"
assert_equal "$(yq -r 'select(.kind == "NetworkPolicy" and .metadata.name == "trussium-mcp-sandbox") | [.spec.ingress[0].from[] | select(.namespaceSelector.matchLabels["kubernetes.io/metadata.name"] == "trussium-control") | .podSelector.matchLabels["app.kubernetes.io/name"]][0]' "$mcp_sandbox_render")" \
    "trussium-agent-harness" "explicit cross-namespace Harness ingress"
assert_not_contains "node-token-value" "$mcp_sandbox_render" "bearer secret value is not rendered"
assert_not_contains "approval-secret-value" "$mcp_sandbox_render" "approval secret value is not rendered"

expect_template_failure "Sandbox replica identity schema" --set mcpSandbox.enabled=true --set mcpSandbox.replicaCount=2
assert_contains "replicaCount" "$error_output" "Sandbox replica identity error"
expect_template_failure "Sandbox service remains ClusterIP" --set mcpSandbox.service.type=NodePort
assert_contains "ClusterIP" "$error_output" "Sandbox service type error"
assert_not_contains "SANDBOX_APPROVAL_STATE_PATH" "$custom_render" "approval persistence disabled by default"
assert_not_contains "kind: PersistentVolumeClaim" "$custom_render" "approval state PVC disabled by default"

helm template trussium "$chart" --set mcpSandbox.enabled=true \
    --set mcpSandbox.approvalState.persistence.enabled=true \
    --set mcpSandbox.approvalState.secretRef.name=node-approval \
    --set mcpSandbox.approvalState.secretRef.key=secret >"$custom_render"
assert_equal "$(yq -r 'select(.kind == "PersistentVolumeClaim") | .metadata.name' "$custom_render")" \
    "trussium-mcp-sandbox-approval-state" "approval state PVC name"
assert_equal "$(yq -r 'select(.kind == "PersistentVolumeClaim") | .spec.accessModes[0]' "$custom_render")" \
    "ReadWriteOnce" "approval state PVC access mode"
assert_equal "$(yq -r 'select(.kind == "PersistentVolumeClaim") | .spec.resources.requests.storage' "$custom_render")" \
    "1Gi" "approval state PVC size"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.strategy.type' "$custom_render")" \
    "Recreate" "approval state deployment rollout strategy"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_APPROVAL_STATE_PATH").value' "$custom_render")" \
    "/var/lib/trussium-mcp-sandbox/approval-nonces.sqlite3" "approval state path"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.template.spec.containers[0].env[] | select(.name == "SANDBOX_FLEET_APPROVAL_SECRET").valueFrom.secretKeyRef.name' "$custom_render")" \
    "node-approval" "approval authentication secret reference"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.template.spec.volumes[] | select(.name == "approval-state").persistentVolumeClaim.claimName' "$custom_render")" \
    "trussium-mcp-sandbox-approval-state" "approval state PVC mount"
expect_template_failure "approval persistence requires one sandbox replica" \
    --set mcpSandbox.enabled=true --set mcpSandbox.replicaCount=2 \
    --set mcpSandbox.approvalState.persistence.enabled=true \
    --set mcpSandbox.approvalState.secretRef.name=node-approval \
    --set mcpSandbox.approvalState.secretRef.key=secret
assert_contains "mcpSandbox.replicaCount" "$error_output" "single-writer ledger replica guard"

expect_template_failure "approval persistence requires its node secret" \
    --set mcpSandbox.enabled=true --set mcpSandbox.approvalState.persistence.enabled=true
assert_contains "secretRef.name and key are required" "$error_output" "approval secret guard"

expect_template_failure "approval persistence rejects multi-writer storage" \
    --set mcpSandbox.enabled=true \
    --set mcpSandbox.approvalState.persistence.enabled=true \
    --set mcpSandbox.approvalState.secretRef.name=node-approval \
    --set mcpSandbox.approvalState.secretRef.key=secret \
    --set mcpSandbox.approvalState.persistence.accessModes[0]=ReadWriteMany
assert_contains "accessModes" "$error_output" "single-writer access mode schema guard"

helm template trussium "$chart" --set mcpSandbox.enabled=true \
    --set mcpSandbox.approvalState.persistence.enabled=true \
    --set mcpSandbox.approvalState.secretRef.name=node-approval \
    --set mcpSandbox.approvalState.secretRef.key=secret \
    --set-string mcpSandbox.approvalState.persistence.existingClaim=approval-state-claim >"$custom_render"
assert_not_contains "kind: PersistentVolumeClaim" "$custom_render" "existing approval state claim suppresses PVC creation"
assert_equal "$(yq -r 'select(.kind == "Deployment" and .metadata.name == "trussium-mcp-sandbox") | .spec.template.spec.volumes[] | select(.name == "approval-state").persistentVolumeClaim.claimName' "$custom_render")" \
    "approval-state-claim" "existing approval state claim mounted"

echo "Helm chart contract tests passed"
