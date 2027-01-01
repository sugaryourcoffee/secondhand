# syntax=docker/dockerfile:1
#
# One Dockerfile, three targets (build context = repository root):
#
#   base  OS + build deps + Ruby + Bundler. No gems, no app code, no user.
#   dev   base + dev tools + non-root user. Source is bind-mounted, gems live
#         in a volume. Used by compose.yaml (and through it .devcontainer).
#   ci    base + gems + app code. Self-contained, runs the test suite.
#
#   docker build -f docker/Dockerfile --target dev -t secondhand:dev .
#
# Ruby 2.7 needs OpenSSL 1.1, so we stay on Debian bullseye. Bullseye is EOL
# and only available from archive.debian.org.

ARG BUNDLER_VERSION=1.17.3
ARG RUBY_BUILD_VERSION=v20261226

# --------------------------------------------------------------------------
FROM debian:bullseye-slim AS base

ARG BUNDLER_VERSION
ARG RUBY_BUILD_VERSION

ENV LANG=C.UTF-8 \
    DEBIAN_FRONTEND=noninteractive

RUN printf '%s\n' \
      'deb http://archive.debian.org/debian bullseye main' \
      'deb http://archive.debian.org/debian-security bullseye-security main' \
      > /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99archive \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
         autoconf \
         build-essential \
         ca-certificates \
         chromium \
         chromium-driver \
         curl \
         fonts-liberation \
         git \
         libdb-dev \
         libffi-dev \
         libgdbm-dev \
         libgmp-dev \
         libncurses5-dev \
         libnotify4 \
         libreadline-dev \
         libsqlite3-dev \
         libssl-dev \
         libyaml-dev \
         nodejs \
         patch \
         pkg-config \
         sqlite3 \
         uuid-dev \
         xz-utils \
         zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Ruby via ruby-build only (no rbenv needed: one Ruby per image). The version
# comes from .ruby-version, the single source of truth.
COPY .ruby-version /tmp/.ruby-version
RUN RUBY_VERSION="$(cat /tmp/.ruby-version)" \
    && git clone --depth 1 --branch "${RUBY_BUILD_VERSION}" \
        https://github.com/rbenv/ruby-build.git /tmp/ruby-build \
    && /tmp/ruby-build/install.sh \
    && MAKE_OPTS="-j$(nproc)" ruby-build --verbose "${RUBY_VERSION}" /usr/local \
    && rm -rf /tmp/ruby-build /tmp/ruby-build.* /tmp/.ruby-version \
    && gem install bundler -v "${BUNDLER_VERSION}" --no-document

# Gems go to a fixed, easily mountable location; production gems (mysql2) are
# not needed here.
ENV GEM_HOME=/usr/local/bundle \
    BUNDLE_APP_CONFIG=/usr/local/bundle \
    BUNDLE_WITHOUT=production \
    PATH=/usr/local/bundle/bin:$PATH

WORKDIR /app

# --------------------------------------------------------------------------
FROM base AS dev

ARG USER_NAME=dev
ARG USER_UID=1000
ARG USER_GID=1000

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
         less \
         locales \
         openssh-client \
         procps \
         vim \
    && rm -rf /var/lib/apt/lists/* \
    && (getent group "${USER_GID}" || groupadd --gid "${USER_GID}" "${USER_NAME}") \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" --create-home --shell /bin/bash "${USER_NAME}" \
    && mkdir -p /usr/local/bundle \
    && chown -R "${USER_UID}:${USER_GID}" /usr/local/bundle /app

USER ${USER_NAME}

EXPOSE 3000
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]

# --------------------------------------------------------------------------
FROM base AS ci

# Gems first so this layer is cached until Gemfile/Gemfile.lock change.
COPY .ruby-version Gemfile Gemfile.lock ./
RUN bundle install --jobs "$(nproc)" --retry 3

COPY . .
RUN cp -n config/database.yml.example config/database.yml

CMD ["bundle", "exec", "rspec"]
