FROM n8nio/n8n:latest

# Instalar postgresql-client, python3 e pip
RUN apk add --no-cache \
  postgresql-client \
  python3 \
  py3-pip \
  bash

# Instalar bibliotecas Python úteis para backup
RUN pip3 install --no-cache-dir \
  psycopg2-binary \
  python-dotenv \
  requests