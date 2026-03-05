FROM rust:1.93-bookworm AS builder

RUN apt-get update && apt-get install -y pkg-config libdbus-1-dev && rm -rf /var/lib/apt/lists/*
RUN cargo install --git https://github.com/googleworkspace/cli.git

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y ca-certificates libdbus-1-3 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /usr/local/cargo/bin/gws /usr/local/bin/gws

ENTRYPOINT ["gws"]
