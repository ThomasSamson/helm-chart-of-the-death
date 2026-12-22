{{/* values */}}
{{- define "database.valkeyOperator.defaultValues" }}
{{- $me := .Values.components.database.valkeyOperator }}
{{- if include "common.used" .Values.components.monitoring.kubePrometheusStack }}
metrics:
  serviceMonitor:
    enabled: true
{{- end }}
{{- end }}

{{/* merged values : default + user  */}}
{{- define "database.valkeyOperator.mergedValues" }}
{{- $me := .Values.components.database.valkeyOperator }}
{{- $defaultValues := include "database.valkeyOperator.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
