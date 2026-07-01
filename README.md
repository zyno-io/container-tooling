# container-tooling

CI image for container build jobs that need both Buildah and Skopeo without paying
for a package install during every pipeline run.

Published image:

```sh
ghcr.io/zyno-io/container-tooling:latest
```

The image is based on `quay.io/containers/buildah:latest` and adds `skopeo` with
`microdnf`. GitHub Actions rebuilds and republishes it daily, on pushes to
`main`, and on manual workflow dispatch.

## GitLab CI

Use this image in jobs that currently install Skopeo into the upstream Buildah
image:

```yaml
image: ghcr.io/zyno-io/container-tooling:latest
```

The upstream Buildah image still requires the same runner privileges and storage
configuration as before; this image only preinstalls Skopeo.
