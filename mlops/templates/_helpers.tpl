{{/*
Expand the name of the chart.
*/}}
{{- define "mlops.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "mlops.fullname" -}}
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
{{- define "mlops.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "mlops.labels" -}}
helm.sh/chart: {{ include "mlops.chart" . }}
{{ include "mlops.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "mlops.selectorLabels" -}}
app.kubernetes.io/name: {{ include "mlops.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "mlops.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "mlops.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create the envs variable
*/}}
{{- define "mlops.global.envs" -}}
- name: APP_VERSION
  value: {{ .Values.global.image.tag | quote }}
# **********************
# lakeFS Config
# **********************
- name: LAKEFS_SERVER_ENDPOINT_URL
  value: {{ .Values.global.envs.serverEndpointUrl | default "https://lakefs.wenex.org/api/v1" | quote }}
- name: LAKEFS_CREDENTIALS_ACCESS_KEY_ID
  value: {{ .Values.global.envs.credentialsAccessKeyId | default "AKIAIOSFOLQUICKSTART" | quote }}
- name: LAKEFS_CREDENTIALS_SECRET_ACCESS_KEY
  value: {{ .Values.global.envs.credentialsSecretAccessKey | default "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY" | quote }}
# **********************
# Kafka Config
# **********************
- name: KAFKA_BOOTSTRAP_SERVERS
  value: {{ .Values.global.envs.bootstrapServers | default "wenex-kafka-bootstrap.kafka.svc.cluster.local:9092" | quote }}
# **********************
# Postgres Config
# **********************
- name: PG_DB
  value: {{ .Values.global.envs.db | default "lakefs" | quote }}
- name: PG_HOST
  value: {{ .Values.global.envs.host | default "postgres-cluster-rw.cnpg-system.svc.cluster.local" | quote }}
- name: PG_PORT
  value: {{ .Values.global.envs.port | default "5432" | quote }}
- name: PG_USER
  value: {{ .Values.global.envs.user | default "postgres" | quote }}
- name: PG_PASSWORD
  value: {{ .Values.global.envs.password | default "postgres" | quote }}
# **********************
# Redis Config
# **********************
- name: REDIS_PREFIX
  value: {{ .Values.global.envs.prefix | default "mlops" | quote }}
- name: REDIS_PORT
  value: {{ .Values.global.envs.port | default "6379" | quote }}
- name: REDIS_HOST
  value: {{ .Values.global.envs.host | default "redis-stack-master.redis.svc.cluster.local" | quote }}
- name: REDIS_PASSWORD
  value: {{ .Values.global.envs.password | quote }}
# **********************
# Celery Config
# **********************
- name: CELERY_BROKER
  value: {{ .Values.global.envs.broker | default "redis://redis-stack-master.redis.svc.cluster.local:6379/0" | quote }}
- name: CELERY_BACKEND
  value: {{ .Values.global.envs.backend | default "redis://redis-stack-master.redis.svc.cluster.local:6379/0" | quote }}
# **********************
# Mongodb Config
# **********************
- name: MONGO_URI
  value: {{ .Values.global.envs.uri | default "mongodb://user:pass@psmdb-server-psmdb-db-rs0.mongodb.svc.cluster.local/?replicaSet=rs0&authSource=admin" | quote }}
{{- end }}
