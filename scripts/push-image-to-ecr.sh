#!/usr/bin/env bash
# Build the quest image from an app-vX.Y.Z git tag and push it to ECR as X.Y.Z.

# Fail fast
set -euo pipefail

# Find the repo's top folder and go there so the script works from any subfolder
root="$(git rev-parse --show-toplevel)"
cd "$root"

# Check for uncommitted changes
if [[ -n "$(git status --porcelain -- app)" ]]; then
  echo "app/ has uncommitted changes. Commit them first." >&2
  exit 1
fi

# Get the ECR repo_url, registry, repo_name and region
repo_url="$(terraform -chdir=terraform/bootstrap/aws output -raw ecr_repository_url)"
registry="${repo_url%%/*}"
repo_name="${repo_url#*/}"
region="$(cut -d. -f4 <<<"$registry")"

# Check that this commit has a release tag
if ! release="$(git describe --tags --exact-match --match 'app-v*' 2>/dev/null)"; then
  echo "This commit has no app-v* tag. Check out a release first, e.g. git checkout app-v1.0.0" >&2
  exit 1
fi

tag="${release#app-v}"

# Skip if this version is already in ECR
if aws ecr describe-images --region "$region" --repository-name "$repo_name" --image-ids imageTag="$tag" >/dev/null 2>&1; then
  echo "$tag is already in ECR, nothing to push."
  exit 0
fi

aws ecr get-login-password --region "$region" | docker login --username AWS --password-stdin "$registry"

docker build --platform linux/amd64 --provenance=false \
  --label "org.opencontainers.image.version=$tag" \
  --label "org.opencontainers.image.revision=$(git rev-parse HEAD)" \
  -t "$repo_url:$tag" app

docker push "$repo_url:$tag"

echo "Pushed image tag: $tag"
