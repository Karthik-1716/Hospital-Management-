{{- define "hospital-chart.name" -}}
{{- default .Chart.Name .Values.nameOverride -}}
{{- end -}}

{{- define "hospital-chart.fullname" -}}
{{- printf "%s" (include "hospital-chart.name" . ) -}}
{{- end -}}