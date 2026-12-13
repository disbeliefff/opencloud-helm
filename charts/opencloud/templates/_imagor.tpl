{{- define "opencloud.imagor.name" -}}
{{- printf "%s-imagor" (include "opencloud.fullname" .) -}}
{{- end -}}
