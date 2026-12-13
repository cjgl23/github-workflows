#!/usr/bin/env bash
set -euo pipefail

VERSION="0.77.0"
EXPECTED_SHA256="c9504e6ff8184b91e8e7266c84ad8538f76347f1e5488e07cb083855883cd9a6"
DEST="${1:-${RUNNER_TEMP:-/tmp}/trivy-bin}"
ARCHIVE="${RUNNER_TEMP:-/tmp}/trivy_${VERSION}_Linux-64bit.tar.gz"
URL="https://github.com/aquasecurity/trivy/releases/download/v${VERSION}/trivy_${VERSION}_Linux-64bit.tar.gz"

mkdir -p "$DEST"
curl --fail --silent --show-error --location "$URL" --output "$ARCHIVE"
echo "${EXPECTED_SHA256}  ${ARCHIVE}" | sha256sum --check --strict
tar -xzf "$ARCHIVE" -C "$DEST" trivy
chmod +x "$DEST/trivy"
echo "$DEST" >> "${GITHUB_PATH:-/dev/null}"
"$DEST/trivy" --version
