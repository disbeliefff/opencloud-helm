# OpenCloud Helm chart

GitHub mirror of the OpenCloud chart from the homelab charts repository. Only
`charts/opencloud` is published here.

- Chart documentation: [`charts/opencloud/README.md`](charts/opencloud/README.md)
- Chart version: `0.8.0`
- OpenCloud version: `9.1.2`

## Install

```sh
git clone https://github.com/disbeliefff/charts.git
helm install opencloud ./charts/opencloud \
  --namespace opencloud --create-namespace \
  --set config.url=https://cloud.example.com
```

Read the [chart documentation](charts/opencloud/README.md) for persistence, IDP, storage,
Importer/Companion, imagor (HEIC/HEIF/AVIF previews), ingress and upgrade notes.
