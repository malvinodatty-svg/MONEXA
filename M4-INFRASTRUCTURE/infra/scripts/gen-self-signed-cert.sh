#!/bin/sh
# Membuat sertifikat self-signed untuk demo HTTPS lokal.
set -e
DIR="$(dirname "$0")/../nginx/certs"
mkdir -p "$DIR"
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout "$DIR/cloudwallet.key" \
  -out "$DIR/cloudwallet.crt" \
  -subj "/C=ID/O=CloudWallet/CN=localhost"
echo "Sertifikat dibuat di $DIR"
