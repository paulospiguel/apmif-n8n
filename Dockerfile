FROM python:3.11-alpine AS python-runtime

FROM n8nio/n8n:latest

USER root
COPY --from=python-runtime /usr/local /usr/local
RUN set -eux; \
  ln -sf /usr/local/bin/python3 /usr/local/bin/python; \
  python3 --version; \
  pip3 --version
USER node
