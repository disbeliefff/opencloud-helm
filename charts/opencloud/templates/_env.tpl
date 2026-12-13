{{- define "opencloud.env" -}}
{{- with .Values.config.url }}
- name: OC_URL
  value: {{ . | quote }}
{{- end }}
- name: OC_INSECURE
  value: {{ .Values.config.insecure | toString | quote }}
{{- with .Values.config.cspConfigFile }}
- name: PROXY_CSP_CONFIG_FILE_LOCATION
  value: {{ . | quote }}
{{- end }}
- name: PROXY_HTTP_ADDR
  value: {{ .Values.config.proxy.httpAddr | quote }}
- name: PROXY_TLS
  value: {{ .Values.config.proxy.tls | toString | quote }}
{{- with .Values.config.proxy.trustedProxies }}
- name: PROXY_TRUSTED_PROXIES
  value: {{ join "," . | quote }}
{{- end }}
- name: PROXY_ENABLE_BASIC_AUTH
  value: {{ .Values.config.proxy.enableBasicAuth | toString | quote }}
- name: IDM_CREATE_DEMO_USERS
  value: {{ .Values.config.idm.createDemoUsers | toString | quote }}
- name: OC_LOG_LEVEL
  value: {{ .Values.config.logging.level | quote }}
- name: OC_LOG_COLOR
  value: {{ .Values.config.logging.color | toString | quote }}
- name: OC_LOG_PRETTY
  value: {{ .Values.config.logging.pretty | toString | quote }}
- name: FRONTEND_CHECK_FOR_UPDATES
  value: {{ .Values.config.frontend.checkForUpdates | toString | quote }}
- name: THUMBNAILS_MAX_INPUT_WIDTH
  value: {{ .Values.config.thumbnails.maxInputWidth | toString | quote }}
- name: THUMBNAILS_MAX_INPUT_HEIGHT
  value: {{ .Values.config.thumbnails.maxInputHeight | toString | quote }}
- name: THUMBNAILS_MAX_INPUT_IMAGE_FILE_SIZE
  value: {{ .Values.config.thumbnails.maxInputImageFileSize | quote }}
- name: THUMBNAILS_MAX_CONCURRENT_REQUESTS
  value: {{ .Values.config.thumbnails.maxConcurrentRequests | toString | quote }}
{{- if .Values.webExtensions.items }}
- name: WEB_ASSET_APPS_PATH
  value: {{ .Values.webExtensions.path | quote }}
{{- end }}
{{- range $key, $value := .Values.env }}
- name: {{ $key }}
  {{- if kindIs "map" $value }}
  {{- toYaml $value | nindent 2 }}
  {{- else }}
  value: {{ $value | quote }}
  {{- end }}
{{- end }}
{{- end }}
