# Open WebUI Helm chart mirror

This repository mirrors the upstream [`open-webui` Helm chart](https://github.com/open-webui/helm-charts) as an unchanged OCI artifact in this repository's GHCR package. The pipeline downloads the pinned upstream tarball and pushes it byte-for-byte; it does not repackage the chart, add a local `Chart.yaml`, or run `helm lint` / `helm template`. Upstream chart versioning is preserved.

The published reference is:

```
oci://ghcr.io/bacluc-agent/openwebui-upstream-chart-mirror/open-webui:<version>
```

The current pin is chart version `17.0.0` (appVersion `0.12.0`).

## Install / pull

```bash
helm install open-webui \
  oci://ghcr.io/bacluc-agent/openwebui-upstream-chart-mirror/open-webui \
  --version 17.0.0

helm pull oci://ghcr.io/bacluc-agent/openwebui-upstream-chart-mirror/open-webui \
  --version 17.0.0
```

If the GHCR package is private, authenticate first (the token needs `read:packages`; publishing needs `write:packages`):

```bash
helm registry login ghcr.io --username <your-username> --password-stdin
```

## Renovate update flow

Renovate watches the version pins in `.github/workflows/publish.yaml` and opens a PR when a new chart or Helm image version is available. On a PR the hosted workflow only verifies the artifact: it downloads the pinned tarball and asserts the chart `name` and `version` with `helm show chart`. Nothing is published from a PR. After the PR is merged to `main`, the workflow logs in to GHCR, pushes the chart if that version is not already present, then pulls it back and byte-compares it with the downloaded tarball.

Renovate tracks stable chart releases and excludes prereleases such as `17.5.1-dev.*`. The mirror starts at chart `17.0.0`; newer majors arrive as normal Renovate PRs.

## GHCR package visibility

Link the GHCR package to this repository (or make it public) so consumers can pull it. If the package remains private, consumers must run `helm registry login` as shown above.

The upstream `LICENSE` is retained in this repository.
