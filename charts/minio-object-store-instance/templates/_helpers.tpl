{{- define "license.remoteKey" -}}
{{- if .Values.license.remoteKey -}}
  {{ .Values.license.remoteKey | quote }}
{{- else -}}
  {{ printf "%s/%s" .Values.global.envName .Values.name }}
{{- end -}}
{{- end }}
{{- define "configuration.remoteKey" -}}
{{- if .Values.configuration.remoteKey -}}
  {{ .Values.configuration.remoteKey | quote }}
{{- else -}}
  {{ printf "%s/%s" .Values.global.envName .Values.name }}
{{- end -}}
{{- end }}
{{- define "global.appsDomain" -}}
{{- if .Values.appsDomain -}}
  {{ .Values.appsDomain }}
{{- else -}}
  {{- printf "%s.%s.%s" .Values.global.ingressSuffix .Values.global.envName .Values.global.baseDomain -}}
{{- end }}
{{- end }}
