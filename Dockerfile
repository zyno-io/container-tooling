FROM quay.io/containers/buildah:latest

LABEL org.opencontainers.image.title="container-tooling" \
      org.opencontainers.image.description="Buildah image with Skopeo preinstalled for CI container builds." \
      org.opencontainers.image.source="https://github.com/zyno-io/container-tooling"

RUN microdnf install -y skopeo \
    && microdnf clean all \
    && rm -rf /var/cache/dnf /var/cache/yum

CMD ["buildah", "--version"]
