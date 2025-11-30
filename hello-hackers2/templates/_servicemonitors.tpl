{{- define "_servicemonitors" -}}
{{- if .Values.serviceMonitors }}
{{- range .Values.serviceMonitors }}
{{- if and .enabled .spec }}
---
apiVersion: monitoring.coreos.com/v1
kind: ServiceMonitor
metadata:
  name: {{ .metadata.name | default (printf "%s-servicemonitor" $.Release.Name) }}
  labels:
    {{- toYaml .metadata.labels | nindent 4 }}
spec:
  {{- toYaml .spec | nindent 2 }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
