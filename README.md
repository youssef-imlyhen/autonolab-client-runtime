# AutonoLab Client Runtime

This public repository owns the deployable OCI runtime for AutonoLab's static web client.

It **does not contain AutonoLab's private application source**. The published runtime contains only the same browser assets already delivered to visitors, an Nginx configuration, and provenance metadata.

## Release model

1. The private AutonoLab repository verifies PostHog privacy contracts and builds the production client.
2. CI exports a deterministic runtime archive and SHA-256 checksum.
3. That archive is attached to a release in this repository.
4. This repository verifies the checksum and embedded source commit, builds the Nginx image, and publishes an immutable image tag.
5. CI logs out of GHCR and pulls the image anonymously before it is eligible for deployment.

Image namespace:

```text
ghcr.io/youssef-imlyhen/autonolab-web-runtime:<autonolab-source-sha>
```

The `main` tag is convenient for inspection; production deployment should use the immutable source-SHA tag.

## Security boundary

- No server bundle, database credentials, API keys, source maps containing secrets, or Fly credentials are stored here.
- Release inputs are pinned by a full Git commit SHA and checked against the embedded manifest.
- Production should only consume an image after the workflow's anonymous-pull verification passes.

This repository is deployment infrastructure, not the public source repository for the AutonoLab product.
