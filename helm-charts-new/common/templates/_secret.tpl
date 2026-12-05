{{- define "common.secret" }}

{{- if (.Values.secret.create | default false) }}
apiVersion: v1
kind: Secret
metadata:
  name: {{ .Values.secret.name }}                            # shopverse-secret
  # namespace: {{ .Values.namespace }}                       # shopverse-dev
  {{- with .Values.labels }}
  labels:
  {{- toYaml . | nindent 4 }}
  {{- end }}
type: Opaque
{{- if .Values.secret.values }}
stringData:
  {{- range $key, $value := .Values.secret.values }}
  {{ $key }}: {{ $value | quote }}
  {{- end }}
{{- end }}
{{- end }}

{{- end }}
