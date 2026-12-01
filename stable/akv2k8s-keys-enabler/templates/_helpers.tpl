{{/*
Expand the name of the chart.
*/}}
{{- define "akv2k8s-keys-enabler.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "akv2k8s-keys-enabler.fullname" -}}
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

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "akv2k8s-keys-enabler.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "akv2k8s-keys-enabler.labels" -}}
helm.sh/chart: {{ include "akv2k8s-keys-enabler.chart" . }}
{{ include "akv2k8s-keys-enabler.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "akv2k8s-keys-enabler.selectorLabels" -}}
app.kubernetes.io/name: {{ include "akv2k8s-keys-enabler.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "akv2k8s-keys-enabler.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "akv2k8s-keys-enabler.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}


{{/*
Nom valide RFC 1123 pour une ressource AzureKeyVaultSecret.
Remplace les underscores par des tirets, passe en minuscules et tronque à 63 caractères.
*/}}
{{- define "akv2k8s-keys-enabler.akvsName" -}}
{{- printf "%s-%s-%s" (include "akv2k8s-keys-enabler.fullname" .root) .secret .key | replace "_" "-" | lower | trunc 253 | trimSuffix "-" -}}
{{- end }}