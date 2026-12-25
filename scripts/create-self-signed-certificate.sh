#!/usr/bin/env bash
# Create a self-signed certificate for the load balancer and import it into ACM.
# Usage: create-cert.sh <load-balancer-dns-name>
set -euo pipefail

host="$1"
region="us-east-2"

# Work in a temporary folder that is deleted on exit, so the private key isn't left behind
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

cat >"$dir/openssl.cnf" <<CNF
[req]
prompt = no
distinguished_name = name
x509_extensions = ext
[name]
CN = quest.internal
[ext]
subjectAltName = DNS:$host
CNF

openssl req -x509 -newkey rsa:2048 -nodes -days 30 \
  -config "$dir/openssl.cnf" -keyout "$dir/key.pem" -out "$dir/cert.pem"

aws acm import-certificate --region "$region" \
  --certificate "fileb://$dir/cert.pem" \
  --private-key "fileb://$dir/key.pem" \
  --tags Key=Project,Value=quest \
  --query CertificateArn --output text
  