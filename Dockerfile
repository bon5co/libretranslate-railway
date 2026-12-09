# LibreTranslate for Railway, rolling inside the LibreTranslate v1 line.
#
# Upstream publishes no `v1` tag (only `latest`, `latest-cuda` and exact `v1.x.y`), so the
# scheduled build in .github/workflows/publish.yml resolves the newest v1.x.y on Docker Hub,
# passes it as LIBRETRANSLATE_TAG, and pushes ghcr.io/bon5co/libretranslate-railway:v1 (and :latest).
# The default below names the line, not a tag that exists: build through CI, or pass the build arg.
# The image adds nothing to upstream; it exists so a Railway template can name a tag that follows
# the v1 line. The start command, API key, language selection and volume live in the template.
# upstream: LibreTranslate/LibreTranslate
ARG LIBRETRANSLATE_TAG=v1
FROM libretranslate/libretranslate:${LIBRETRANSLATE_TAG}

ARG LIBRETRANSLATE_TAG
LABEL org.opencontainers.image.source="https://github.com/bon5co/libretranslate-railway" \
      io.bon5co.libretranslate.upstream-tag="${LIBRETRANSLATE_TAG}"
