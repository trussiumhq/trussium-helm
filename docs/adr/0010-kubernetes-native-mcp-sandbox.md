# ADR 0010: Keep MCP Sandbox discovery and trust Kubernetes-native

- **Status:** Accepted
- **Date:** 2026-12-23

## Context

The Trussium chart can run an MCP Sandbox worker beside the runtime. A pod
cannot rely on link-local mDNS to be reachable from the Harness, and discovery
records cannot establish trust. The chart must support ordinary Kubernetes
clusters without requiring a cloud-specific discovery service.

## Decision

- Use a ClusterIP Service and its stable Kubernetes DNS name as the worker
  endpoint; do not advertise pods through mDNS.
- Require a pre-created TLS Secret for the HTTPS listener. The organization
  owns certificate issuance and must provide a certificate whose SAN covers
  the Service DNS endpoint.
- Keep the private CA trust configured on the Harness side. The chart
  references existing credentials and does not generate, display, or store
  secret values in chart configuration.
- Keep read-only tools as the default and make NetworkPolicy controls explicit
  and configurable for the deployment's real Harness location.
- Treat image updates as Kubernetes rollouts. Workstation update relays do not
  replace Helm's or the Operator's desired-state update flow.

## Consequences

This is portable across Kubernetes providers with Service DNS, Secret mounts,
and the storage class required by the optional durable approval ledger.
Cross-cluster access needs private routing and trusted TLS configuration;
automatic cross-network discovery is not provided.

Single-replica updates can interrupt requests during restart. The chart must
not claim zero downtime without a tested multi-replica state and rollout
contract.

## Validation

Render and schema checks, Kubernetes minor-version compatibility, Kind
installation, pod readiness, and an authenticated Harness-to-worker request
are required before claiming the deployment path is verified. Plain HTTP is
not a production default.
