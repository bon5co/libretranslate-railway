# libretranslate-railway

[LibreTranslate](https://github.com/LibreTranslate/LibreTranslate) packaged for [Railway](https://railway.com).
Image: `ghcr.io/bon5co/libretranslate-railway:v1`.

- **Rolling inside LibreTranslate v1.** Upstream publishes no `v1` tag, only `latest` and exact
  `v1.x.y`. A weekly GitHub Actions job resolves upstream's newest `v1.x.y` on Docker Hub, rebuilds
  and pushes `:v1` (and `:latest`). A new major version is not followed automatically.
- **No changes to the server.** The Dockerfile is `FROM libretranslate/libretranslate:<newest v1.x.y>`
  plus labels. The start command (API key, language selection, data directory on the volume) is set
  by the Railway template.

Railway template: https://railway.com/deploy/libretranslate-or-just-updated-translati
