#!/usr/bin/env bash
# Copy a released image from ECR to Artifact Registry without rebuilding it.
# Usage: copy-image-to-gcp.sh <version>
set -euo pipefail

version="$1"
cd "$(git rev-parse --show-toplevel)"

src="$(terraform -chdir=terraform/bootstrap/aws output -raw ecr_repository_url):$version"
dst="$(terraform -chdir=terraform/bootstrap/gcp output -raw registry_url)/quest:$version"
region="$(cut -d. -f4 <<<"${src%%/*}")"

aws ecr get-login-password --region "$region" | docker login --username AWS --password-stdin "${src%%/*}"
gcloud auth configure-docker "${dst%%/*}" --quiet

# --prefer-index=false keeps the image, and its digest, exactly as it was
docker buildx imagetools create --prefer-index=false --tag "$dst" "$src"

docker buildx imagetools inspect "$src" | grep Digest
docker buildx imagetools inspect "$dst" | grep Digest
