# Image that only carries one Lightpanda macOS binary.
FROM scratch
ARG FILE
COPY --chmod=755 ${FILE} /
LABEL org.opencontainers.image.source="https://github.com/aston668334/lightpanda" \
      org.opencontainers.image.description="Lightpanda browser (lightpanda-io/browser) macOS binary mirror" \
      org.opencontainers.image.licenses="AGPL-3.0"
