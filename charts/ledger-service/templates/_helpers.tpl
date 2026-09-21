{{/*
Expand the chart name.
*/}}
{{- define "ledger-service.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Create the fully qualified app name.
*/}}
{{- define "ledger-service.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name (include "ledger-service.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "ledger-service.labels" -}}
helm.sh/chart: {{ include "ledger-service.chart" . }}
app.kubernetes.io/name: {{ include "ledger-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: generapay
{{- end }}

{{/*
Selector labels.
*/}}
{{- define "ledger-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "ledger-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Chart name and version.
*/}}
{{- define "ledger-service.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Service account.
*/}}
{{- define "ledger-service.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "ledger-service.fullname" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end }}
