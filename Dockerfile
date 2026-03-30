FROM n8nio/n8n:latest

# Atualizar índice de pacotes e instalar dependências
RUN apk update && apk add --no-cache \
  postgresql-client \
  python3 \
  py3-pip \
  bash \
  curl

# Instalar bibliotecas Python úteis para backup
RUN pip3 install --no-cache-dir \
  psycopg2-binary \
  python-dotenv \
  requests