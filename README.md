# OpenCloud Helm chart

[![charts](https://github.com/disbeliefff/opencloud-helm/actions/workflows/charts.yml/badge.svg)](https://github.com/disbeliefff/opencloud-helm/actions/workflows/charts.yml)

Helm chart for a single-node [OpenCloud](https://opencloud.eu/) deployment on Kubernetes.

| | |
| --- | --- |
| Chart | `charts/opencloud` |
| Chart version | `0.8.1` |
| OpenCloud version | `9.1.2` |
| Kubernetes | `>= 1.29` |

## What it deploys

- one OpenCloud `Deployment` running the full-stack server;
- an optional Helm hook Job that initializes `opencloud.yaml`;
- a `PersistentVolumeClaim` mounted as configuration and data;
- a `Service` and optional `Ingress`;
- optional Companion for Importer;
- optional imagor for HEIC/HEIF/AVIF thumbnails;
- optional metrics scrape and Grafana dashboard;
- static web extensions copied into the OpenCloud container.

The chart deploys one replica with a `Recreate` strategy and a `ReadWriteOnce` PVC.

## Requirements

- Helm 3;
- Kubernetes 1.29 or newer;
- a storage class that can provision a `ReadWriteOnce` volume;
- an ingress controller, or your own routing resource (Gateway API is not supported yet);
- an initialized OpenCloud configuration file, or `config.init.enabled=true` to create it;
- whatever identity provider you use.

## Install

```sh
git clone https://github.com/disbeliefff/opencloud-helm.git
cd opencloud-helm

helm install opencloud ./charts/opencloud \
  --namespace opencloud --create-namespace \
  --set config.url=https://cloud.example.com
```

The chart does not initialize `/etc/opencloud/opencloud.yaml` by default. Add
`--set config.init.enabled=true` to let a Helm hook Job create it when it is missing, or run
`opencloud init --insecure no` in a Pod or Job that mounts the config PVC at `/etc/opencloud`
before starting the server. The hook never overwrites an existing config.

For production, pin the image and keep the config on a backed-up PVC:

```yaml
image:
  tag: "9.1.2"
  digest: sha256:...

persistence:
  storageClass: your-storage-class
  size: 50Gi

config:
  url: https://cloud.example.com
```

## Optional services

Enable imagor if users need HEIC, HEIF or AVIF previews:

```yaml
imagor:
  enabled: true
```

Enable Companion and Importer if users should import files from external clouds:

```yaml
companion:
  enabled: true
  url: https://cloud.example.com/companion
  uploadUrlRegex: '^https://cloud\.example\.com/'

webExtensions:
  items:
    - name: importer
      image: opencloudeu/web-extensions:importer-2.0.2
```

Importer's Google Drive or OneDrive providers also need the corresponding OAuth credentials in
Companion. Public WebDAV links work without provider credentials.

## Documentation

- Full chart documentation and values: [`charts/opencloud/README.md`](charts/opencloud/README.md)
- Chart defaults: `helm show values ./charts/opencloud`
- Upgrade notes: see the chart README's upgrade section
- Gateway API support: tracked in issue [#1](https://github.com/disbeliefff/opencloud-helm/issues/1)

The chart uses a standard `networking.k8s.io/v1` Ingress today. It can route `/` to OpenCloud and
an optional `/companion` path to Companion.

## Roadmap

- Gateway API routing: [#1](https://github.com/disbeliefff/opencloud-helm/issues/1)

## Validation

```sh
helm lint --strict charts/opencloud
helm unittest charts/opencloud
helm template opencloud charts/opencloud \
  -f charts/opencloud/tests/fixtures/valid-importer.yaml \
  | kubeconform -strict -ignore-missing-schemas
```
