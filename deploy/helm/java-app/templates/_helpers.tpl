{{/* Образ: полная ссылка image.ref (GitHub) или repository:tag (GitLab) */}}
{{- define "java-app.image" -}}
{{- if .ref -}}
{{ .ref }}
{{- else -}}
{{ required "image.repository или image.ref" .repository }}:{{ required "image.tag" .tag }}
{{- end -}}
{{- end }}
