# Docker images

## DOC-1. One Dockerfile per app, with stages

| Stage | What it does |
|---|---|
| `base` | the runtime and the package manager, with fixed versions |
| `pruned` | `turbo prune --docker`: only this app's packages, with the lockfile cut down to them |
| `deps` | installs from the manifests, before any source is copied |
| `local` | development: runs `dev` over the mounted repo |
| `builder` | copies the source and builds |
| `prod-deps` | installs only production dependencies |
| `prod` | copies the build and `prod-deps`, and nothing else |

A static frontend has no `prod-deps`: its `prod` is a web server with the built files.

**Why**: a change in the code does not reinstall dependencies, a change in another app does not touch this image, and the compiler never reaches production.

## DOC-2. The production image has only what it runs

It has no source, tests, development dependencies or build tools. It runs as a user that is not root.

**Why**: what is not there cannot be attacked, and a small image deploys faster.

## DOC-3. Everything has a fixed version

The base image has a full version, never `latest`. Tools installed in the image have one too. Dependencies install with `--frozen-lockfile`. The Node version is the one in `mise.toml`.

Use a Debian slim base for Node. Alpine uses musl, and many native binaries need glibc.

**Why**: the same commit must give the same image next month.

## DOC-4. The cache is used on purpose

The package store is a cache mount (`RUN --mount=type=cache`). In CI, the layers are kept in the registry next to the image. Order the instructions from what changes least to what changes most.

## DOC-5. No secret enters the image

No secret goes in an `ARG`, an `ENV` or a copied file: all of them stay in its layers. The entrypoint asks for them at startup ([CFG-3](../code/configuration.md)). `.dockerignore` leaves out `.git`, `.env*`, `.sops.env`, `age-key.age`, `node_modules` and build output.

## DOC-6. The image says whether it is alive and which commit it is

It has a `HEALTHCHECK` against `/health`. `APP_VERSION` and `GIT_SHA` are required build arguments, saved as labels.

## DOC-7. The process receives the stop signal

The command uses the array form, and any script ends with `exec`, so SIGTERM reaches the app and it can finish what it has open.

**Why**: otherwise each deploy cuts requests and waits for the kill timeout.
