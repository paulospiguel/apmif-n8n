FROM n8nio/n8n:latest

USER root
RUN set -eux; \
  if command -v apk >/dev/null 2>&1; then \
    apk add --no-cache \
      bash \
      curl \
      postgresql-client \
      python3 \
      py3-pip \
      python3-dev \
      build-base; \
    ln -sf /usr/bin/python3 /usr/local/bin/python; \
  elif command -v apt-get >/dev/null 2>&1; then \
    apt-get update; \
    apt-get install -y --no-install-recommends \
      bash \
      curl \
      postgresql-client \
      python3 \
      python3-pip \
      python3-dev \
      build-essential; \
    ln -sf /usr/bin/python3 /usr/local/bin/python; \
    rm -rf /var/lib/apt/lists/*; \
  else \
    echo "Unsupported base image: no apk/apt-get found" >&2; \
    exit 1; \
  fi
USER node