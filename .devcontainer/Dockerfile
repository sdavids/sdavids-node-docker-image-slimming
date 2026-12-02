# syntax=docker/dockerfile:1
# check=error=true

# SPDX-FileCopyrightText: © 2025 Sebastian Davids <sdavids@gmx.de>
# SPDX-License-Identifier: Apache-2.0

# https://docs.docker.com/engine/reference/builder/

# https://hub.docker.com/_/debian
FROM debian:trixie-20261123-slim

LABEL \
  org.opencontainers.image.authors="Sebastian Davids <sdavids@gmx.de>" \
  org.opencontainers.image.licenses="Apache-2.0" \
  org.opencontainers.image.source="https://github.com/sdavids/sdavids-node-docker-image-slimming" \
  org.opencontainers.image.vendor="Sebastian Davids"

SHELL ["/bin/bash", "-Eeuo", "pipefail", "-c"]

ARG USERNAME=node
ARG UID=1000
ARG GID=1000

COPY testing.list /etc/apt/sources.list.d/
COPY testing.pref /etc/apt/preferences.d/

# hadolint ignore=DL3008
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
  apt-get update \
  && apt-get --yes upgrade --no-install-recommends \
  && apt-get --yes install --no-install-recommends \
    ca-certificates \
    curl \
    git \
    jq \
    libstdc++6 \
    locales \
    neovim \
    openssh-client \
    reuse \
    shellcheck \
    shfmt \
    sudo \
    yamllint \
  && printf 'en_US.UTF-8 UTF-8\nde_DE.UTF-8 UTF-8\n' >/etc/locale.gen \
  && locale-gen \
  && groupadd --gid "${GID}" "${USERNAME}" \
  && useradd --uid "${UID}" --gid "${GID}" --create-home --shell /bin/bash "${USERNAME}" \
  && printf '%s ALL=(ALL:ALL) NOPASSWD:ALL\n' "${USERNAME}" >/etc/sudoers.d/"${USERNAME}" \
  && chmod 0440 /etc/sudoers.d/"${USERNAME}"

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8
ENV SHELL /bin/bash

USER ${USERNAME}

WORKDIR /home/${USERNAME}
