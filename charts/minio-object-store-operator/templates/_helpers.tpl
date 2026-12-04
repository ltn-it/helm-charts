{{- define "license.remoteKey" -}}
{{- if .Values.license.remoteKey -}}
  {{ .Values.license.remoteKey | quote }}
{{- else -}}
  {{ printf "%s/%s" .Values.global.envName .Values.name }}
{{- end -}}
{{- end }}
