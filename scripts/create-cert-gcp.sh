#!/usr/bin/emv bash
# Create a self signed certificate for the GKE load balancer an upload it to GCP
# Usage: create-cert-gcp.sh <load-balancer-ip>
set -euo pipefail

ip="$1"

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
subjectAltName = IP:$ip
CNF

openssl req -x509 -newkey rsa:2048 -nodes -days 30 \
    -config "$dir/openssl.cnf" -keyout "$dir/key.pem" -out "$dir/cert.pem"

gcloud compute ssl-certificates create quest --global \
    --certificate "$dir/cert.pem" --private-key "$dir/key.pem"
