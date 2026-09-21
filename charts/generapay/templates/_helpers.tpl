{{/*
Expand the name of the chart.
*/}}
{{- define "cloudpay.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a fully qualified application name.
*/}}
{{- define "cloudpay.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{/*
Chart name and version.
*/}}
{{- define "cloudpay.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "cloudpay.labels" -}}
helm.sh/chart: {{ include "cloudpay.chart" . }}
app.kubernetes.io/name: {{ include "cloudpay.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: generapay
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/environment: {{ .Values.global.environment | quote }}
{{- end }}

{{/*
Selector labels.
*/}}
{{- define "cloudpay.selectorLabels" -}}
app.kubernetes.io/name: {{ include "cloudpay.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the service account name.
*/}}
{{- define "cloudpay.serviceAccountName" -}}
{{- if .Values.global.serviceAccount.create }}
{{- default (include "cloudpay.fullname" .) .Values.global.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.global.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Environment name.
*/}}
{{- define "cloudpay.environment" -}}
{{- default "dev" .Values.global.environment }}
{{- end }}

{{/*
GeneraPay aliases — templates renamed from cloudpay.* to generapay.*
Keep both so individual service charts (cloudpay.*) and umbrella templates (generapay.*) both work.
*/}}
{{- define "generapay.name" -}}{{ include "cloudpay.name" . }}{{- end }}
{{- define "generapay.fullname" -}}{{ include "cloudpay.fullname" . }}{{- end }}
{{- define "generapay.chart" -}}{{ include "cloudpay.chart" . }}{{- end }}
{{- define "generapay.selectorLabels" -}}{{ include "cloudpay.selectorLabels" . }}{{- end }}
{{- define "generapay.serviceAccountName" -}}{{ include "cloudpay.serviceAccountName" . }}{{- end }}
{{- define "generapay.environment" -}}{{ include "cloudpay.environment" . }}{{- end }}

{{/*
generapay.labels — full label set used by all umbrella chart templates.
*/}}
{{- define "generapay.labels" -}}
helm.sh/chart: {{ include "generapay.chart" . }}
app.kubernetes.io/name: {{ include "generapay.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: generapay
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/environment: {{ .Values.global.environment | quote }}
{{- end }}
