# syntax=docker/dockerfile:1
ARG UBUNTU_VERSION
FROM ubuntu:$UBUNTU_VERSION
ARG ARCH UBUNTU_VERSION VARIANT VERSION
ADD --link --chmod=+rx https://github.com/wal-g/wal-g/releases/download/$VERSION/wal-g-$VARIANT-ubuntu-$UBUNTU_VERSION-$ARCH /usr/local/bin/wal-g
USER daemon
