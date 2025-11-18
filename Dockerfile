# syntax=docker/dockerfile:1
ARG UBUNTU_VERSION
FROM ubuntu:$UBUNTU_VERSION
RUN apt-get update \
 && apt-get install -y curl \
 && rm -rf /var/lib/apt/lists/*
ENV PATH=/opt/wal-g:$PATH
ARG TARGETARCH UBUNTU_VERSION VARIANT VERSION
RUN mkdir /opt/wal-g \
 && cd /opt/wal-g \
 && if [ "$TARGETARCH" = "arm64" ]; then ARCH=aarch64; else ARCH="$TARGETARCH"; fi \
 && curl -fLOs "https://github.com/wal-g/wal-g/releases/download/$VERSION/wal-g-$VARIANT-ubuntu-$UBUNTU_VERSION-$ARCH.tar.gz"{.sha256,} \
 && sha256sum -c *.sha256 \
 && rm *.sha256 \
 && tar -xvzf *.tar.gz \
 && rm *.tar.gz \
 && mv * wal-g
USER daemon
