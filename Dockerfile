FROM n8nio/n8n:latest

USER root
RUN apt-get update && apt-get install -y \
  postgresql-client \
  python3 \
  python3-pip \
  bash \
  curl \
  && rm -rf /var/lib/apt/lists/*
USER node