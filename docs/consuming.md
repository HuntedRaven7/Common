# Consuming common

Images and server pin this layer by digest and copy it at build time:

```dockerfile
ARG COMMON_IMAGE=ghcr.io/huntedraven7/common@sha256:<digest>
FROM ${COMMON_IMAGE} AS common
COPY --from=common / /
```

Rules: never consume a floating `:stable`/`:testing` tag in a release
build; bump the digest pin deliberately (Renovate or dispatch) so a broken
common publish cannot silently enter an image; common carries configs only,
packages belong to the images builder/packages layer. Plan: Fristad#91.
