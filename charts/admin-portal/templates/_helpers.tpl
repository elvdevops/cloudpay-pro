{{/*
Expand the chart name.
*/}}
{{- define "admin-portal.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Create the fully qualified app name.
*/}}
{{- define "admin-portal.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name (include "admin-portal.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "admin-portal.labels" -}}
helm.sh/chart: {{ include "admin-portal.chart" . }}
app.kubernetes.io/name: {{ include "admin-portal.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: generapay
{{- end }}

{{/*
Selector labels.
*/}}
{{- define "admin-portal.selectorLabels" -}}
app.kubernetes.io/name: {{ include "admin-portal.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Chart name and version.
*/}}
{{- define "admin-portal.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Service account.
*/}}
{{- define "admin-portal.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "admin-portal.fullname" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end }}
