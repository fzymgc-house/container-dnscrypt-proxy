FROM alpine:edge@sha256:2dea97a48e36f00d50cb2bb9dda99384da355affd1e2041e85dcf20321d9cc83

# Add standard labels following OCI image spec
LABEL org.opencontainers.image.title="dnscrypt-proxy"
LABEL org.opencontainers.image.description="dnscrypt-proxy"
LABEL org.opencontainers.image.source="https://github.com/${GITHUB_REPOSITORY}"
LABEL org.opencontainers.image.vendor="fzymgc-house"
LABEL org.opencontainers.image.created="${BUILD_DATE}"
LABEL maintainer="fzymgc-house"

RUN apk update && apk add --no-cache dnscrypt-proxy

CMD ["dnscrypt-proxy", "-config", "/etc/dnscrypt-proxy/dnscrypt-proxy.toml"]
