{{- define "static-site.selectorLabels" -}}
app.kubernetes.io/name: static-site
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "static-site.labels" -}}
{{ include "static-site.selectorLabels" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
