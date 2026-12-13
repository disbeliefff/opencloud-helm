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
{{- if .Values.metrics.enabled }}
- name: PROXY_DEBUG_ADDR
  value: {{ printf "0.0.0.0:%v" .Values.metrics.port | quote }}
{{- end }}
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
{{- with .Values.config.idp.identityManager }}
- name: IDP_IDENTITY_MANAGER
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.uriBasePath }}
- name: IDP_URI_BASE_PATH
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.signInURI }}
- name: IDP_SIGN_IN_URI
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.signedOutURI }}
- name: IDP_SIGN_OUT_URI
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.endpointURI }}
- name: IDP_ENDPOINT_URI
  value: {{ . | quote }}
{{- end }}
{{- if .Values.config.idp.allowClientGuests }}
- name: IDP_ALLOW_CLIENT_GUESTS
  value: "true"
{{- end }}
{{- if .Values.config.idp.allowDynamicClientRegistration }}
- name: IDP_ALLOW_DYNAMIC_CLIENT_REGISTRATION
  value: "true"
{{- end }}
{{- with .Values.config.idp.encryptionSecretFile }}
- name: IDP_ENCRYPTION_SECRET_FILE
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.loginBackgroundUrl }}
- name: IDP_LOGIN_BACKGROUND_URL
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.defaultSignInPageText }}
- name: IDP_DEFAULT_SIGNIN_PAGE_TEXT
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.defaultLogoTargetURI }}
- name: IDP_DEFAULT_LOGO_TARGET_URI
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.signingKid }}
- name: IDP_SIGNING_KID
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.signingMethod }}
- name: IDP_SIGNING_METHOD
  value: {{ . | quote }}
{{- end }}
{{- with .Values.config.idp.signingPrivateKeyFiles }}
- name: IDP_SIGNING_PRIVATE_KEY_FILES
  value: {{ join "," . | quote }}
{{- end }}
{{- with .Values.config.idp.validationKeysPath }}
- name: IDP_VALIDATION_KEYS_PATH
  value: {{ . | quote }}
{{- end }}
{{- if gt (int .Values.config.idp.accessTokenExpiration) 0 }}
- name: IDP_ACCESS_TOKEN_EXPIRATION
  value: {{ .Values.config.idp.accessTokenExpiration | toString | quote }}
{{- end }}
{{- if gt (int .Values.config.idp.idTokenExpiration) 0 }}
- name: IDP_ID_TOKEN_EXPIRATION
  value: {{ .Values.config.idp.idTokenExpiration | toString | quote }}
{{- end }}
{{- if gt (int .Values.config.idp.refreshTokenExpiration) 0 }}
- name: IDP_REFRESH_TOKEN_EXPIRATION
  value: {{ .Values.config.idp.refreshTokenExpiration | toString | quote }}
{{- end }}
{{- if gt (int .Values.config.idp.dynamicClientSecretDuration) 0 }}
- name: IDP_DYNAMIC_CLIENT_SECRET_DURATION
  value: {{ .Values.config.idp.dynamicClientSecretDuration | toString | quote }}
{{- end }}
- name: THUMBNAILS_MAX_INPUT_WIDTH
  value: {{ .Values.config.thumbnails.maxInputWidth | toString | quote }}
- name: THUMBNAILS_MAX_INPUT_HEIGHT
  value: {{ .Values.config.thumbnails.maxInputHeight | toString | quote }}
- name: OC_THUMBNAILS_MAX_INPUT_IMAGE_FILE_SIZE
  value: {{ .Values.config.thumbnails.maxInputImageFileSize | quote }}
- name: THUMBNAILS_MAX_CONCURRENT_REQUESTS
  value: {{ .Values.config.thumbnails.maxConcurrentRequests | toString | quote }}
{{- if eq .Values.storage.driver "decomposeds3" }}
- name: STORAGE_USERS_DRIVER
  value: decomposeds3
{{- with .Values.storage.s3.endpoint }}
- name: STORAGE_USERS_DECOMPOSEDS3_ENDPOINT
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.region }}
- name: STORAGE_USERS_DECOMPOSEDS3_REGION
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.bucket }}
- name: STORAGE_USERS_DECOMPOSEDS3_BUCKET
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.accessKeySecret.name }}
- name: STORAGE_USERS_DECOMPOSEDS3_ACCESS_KEY
  valueFrom:
    secretKeyRef:
      name: {{ . | quote }}
      key: {{ $.Values.storage.s3.accessKeySecret.key | quote }}
{{- end }}
{{- with .Values.storage.s3.secretKeySecret.name }}
- name: STORAGE_USERS_DECOMPOSEDS3_SECRET_KEY
  valueFrom:
    secretKeyRef:
      name: {{ . | quote }}
      key: {{ $.Values.storage.s3.secretKeySecret.key | quote }}
{{- end }}
{{- end }}
{{- if .Values.webExtensions.items }}
- name: WEB_ASSET_APPS_PATH
  value: {{ .Values.webExtensions.path | quote }}
{{- end }}
{{- if .Values.imagor.enabled }}
- name: WEBDAV_THUMBNAILS_GENERATOR_URL
  value: {{ printf "http://%s:8000" (include "opencloud.imagor.name" .) | quote }}
- name: OC_THUMBNAILS_ADDITIONAL_SOURCE_TYPES
  value: {{ .Values.imagor.additionalSourceTypes | quote }}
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
