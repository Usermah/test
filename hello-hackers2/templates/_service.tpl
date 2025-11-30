{{- define "_service" -}}
{{- with .Values.service -}}
{{- if .enabled -}}
apiVersion: v1
kind: Service
metadata:
  name: {{ .metadata.name | default (printf "%s-service" $.Release.Name) }}
  labels:
    {{- toYaml .metadata.labels | nindent 4 }}
spec:
  type: {{ .spec.type | default "ClusterIP" }}
  ports:
    {{- toYaml .spec.ports | nindent 4 }}
  selector:
    {{- toYaml .spec.selector | nindent 4 }}
{{- end }}
{{- end }}
{{- end }}
