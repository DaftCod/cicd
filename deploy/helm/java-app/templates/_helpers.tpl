{{- define "java-app.labels" -}}
app.kubernetes.io/part-of: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end }}

{{- define "java-app.pullSecretName" -}}
{{ .Release.Name }}-registry
{{- end }}

{{- define "java-app.dbHost" -}}
{{ .Release.Name }}-postgresql
{{- end }}

{{- define "java-app.redisHost" -}}
{{ .Release.Name }}-redis
{{- end }}

{{/*
Пароль: из values → из уже существующего Secret (ключ password) → случайный (только при первой установке).
Вызов: include "java-app.password" (dict "ctx" . "secret" "<имя Secret>" "value" .Values.x.password)
*/}}
{{- define "java-app.password" -}}
{{- $pw := .value -}}
{{- if not $pw -}}
  {{- with (lookup "v1" "Secret" .ctx.Release.Namespace .secret) -}}
    {{- $pw = index .data "password" | b64dec -}}
  {{- end -}}
{{- end -}}
{{- if not $pw -}}
  {{- $pw = randAlphaNum 24 -}}
{{- end -}}
{{- $pw -}}
{{- end }}

{{/* Образ: полная ссылка image.ref (GitHub) или repository:tag (GitLab) */}}
{{- define "java-app.image" -}}
{{- if .ref -}}
{{ .ref }}
{{- else -}}
{{ required "image.repository или image.ref" .repository }}:{{ required "image.tag" .tag }}
{{- end -}}
{{- end }}
