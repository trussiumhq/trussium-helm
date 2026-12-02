{{- define "trussium.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "trussium.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{- define "trussium.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "trussium.labels" -}}
helm.sh/chart: {{ include "trussium.chart" . }}
{{ include "trussium.selectorLabels" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: runtime
{{- end }}

{{- define "trussium.selectorLabels" -}}
app.kubernetes.io/name: {{ include "trussium.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "trussium.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "trussium.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "trussium.image" -}}
{{- printf "%s:%s" .Values.image.repository (default .Chart.AppVersion .Values.image.tag) }}
{{- end }}

{{- define "trussium.mcpSandbox.fullname" -}}
{{- printf "%s-mcp-sandbox" (include "trussium.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "trussium.mcpSandbox.selectorLabels" -}}
app.kubernetes.io/name: {{ include "trussium.name" . }}-mcp-sandbox
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "trussium.mcpSandbox.labels" -}}
helm.sh/chart: {{ include "trussium.chart" . }}
{{ include "trussium.mcpSandbox.selectorLabels" . }}
app.kubernetes.io/version: {{ .Values.mcpSandbox.image.tag | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: mcp-sandbox
{{- end }}

{{- define "trussium.mcpSandbox.image" -}}
{{- printf "%s:%s" .Values.mcpSandbox.image.repository .Values.mcpSandbox.image.tag }}
{{- end }}
