# Google Workspace CLI - Docker

Dockerized build of the [Google Workspace CLI](https://github.com/googleworkspace/cli) (`gws`) for systems where the prebuilt binaries aren't compatible (e.g. older glibc).

A prebuilt image is published to GHCR and rebuilt weekly to pick up new releases.

## Quick Start (prebuilt image)

```bash
docker run --rm -it -v gws-config:/root/.config/gws ghcr.io/mattferrante/googleworkspace-docker:latest --help
```

Or with Docker Compose:

```bash
docker compose run --rm gws --help
docker compose run --rm gws auth login
docker compose run --rm gws drive files list
```

Auth credentials are persisted in the `gws-config` Docker volume across runs.

## Build Locally

If you prefer to build from source:

```bash
docker compose build
docker compose run --rm gws --help
```

The first build compiles Rust from source and takes several minutes.

## Shell Alias

Add to your `~/.bashrc` or `~/.zshrc`:

```bash
alias gws='docker run --rm -it -v gws-config:/root/.config/gws ghcr.io/mattferrante/googleworkspace-docker:latest'
```

Then use `gws` as if it were installed natively:

```bash
gws --help
gws auth login
gws drive files list
```
