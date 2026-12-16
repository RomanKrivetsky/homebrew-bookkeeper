#!/bin/bash
# Build Homebrew tap formula: validate version, fetch release data, and generate formula
#
# This script performs the complete workflow for updating the Homebrew formula:
# 1. Validates semantic version format
# 2. Fetches release metadata from GitHub API (single request)
# 3. Extracts download URL and SHA256 checksum from API response
# 4. Generates Formula/bookkeeper.rb from template using envsubst
#
# Usage: ./formula.sh <version>
# Environment: GITHUB_TOKEN (required for private repository access)
# Output: Creates Formula/bookkeeper.rb and outputs VERSION, URL, SHA256 to GITHUB_OUTPUT

# GITHUB_TOKEN is mandatory for private repository access
# if [ -z "${GITHUB_TOKEN:-}" ]; then
#   echo "ERROR: GITHUB_TOKEN environment variable is required"
#   echo "This is needed to access private repository releases"
#   exit 1
# fi

# Strict mode: exit on errors (-o errexit), undefined variables (-o nounset),
# pipeline failures (-o pipefail)
set -o errexit -o nounset -o pipefail

# Print error message with line number on failure
trap 'echo "ERROR: Script failed on line $LINENO" >&2' ERR

VERSION="${1}"
TEMPLATE_FILE="Formula/bookkeeper.template.rb"
OUTPUT_FILE="Formula/bookkeeper.rb"

# Validate version argument is provided
if [ -z "$VERSION" ]; then
  echo "ERROR: Version argument is required"
  echo "Usage: $0 <version>"
  echo "Example: $0 1.0.0"
  exit 1
fi

# Validate semantic version format (X.Y.Z with optional pre-release and build metadata)
if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9]+)?(\+[a-zA-Z0-9]+)?$ ]]; then
  echo "ERROR: Invalid version format: $VERSION"
  echo "Expected format: X.Y.Z (e.g., 1.0.0, 0.5.0-alpha, 1.0.0+build.1)"
  exit 1
fi
echo "✓ Valid version: $VERSION"

# Fetch release metadata from GitHub API
echo "⏳ Fetching release metadata..."

RELEASE_DATA=$(curl \
  --fail \
  --silent \
  --header "Authorization: token $GITHUB_TOKEN" \
  "https://api.github.com/repos/RomanKrivetsky/bookkeeper/releases/tags/${VERSION}")

if [ -z "$RELEASE_DATA" ]; then
  echo "ERROR: Failed to fetch release data (release may not exist: v${VERSION})"
  exit 1
fi

# Extract URL and SHA256 from API response
URL=$(echo "$RELEASE_DATA" | jq --raw-output '.assets[0].browser_download_url')
SHA256=$(echo "$RELEASE_DATA" | jq --raw-output '.assets[0].digest' | awk -F: '{print $2}')

if [ -z "$URL" ] || [ -z "$SHA256" ]; then
  echo "ERROR: Failed to extract URL or checksum from release data"
  exit 1
fi

echo "✓ Release URL: $URL"
echo "✓ SHA256: $SHA256"

# Check if template exists
if [ ! -f "$TEMPLATE_FILE" ]; then
  echo "ERROR: Template file not found: $TEMPLATE_FILE"
  exit 1
fi

# Build formula from template using envsubst
export VERSION URL SHA256
envsubst '$VERSION $URL $SHA256' < "$TEMPLATE_FILE" > "$OUTPUT_FILE"

echo "✓ Formula built successfully: $OUTPUT_FILE"
printf "\tVERSION=%s\n" "$VERSION" >> "$GITHUB_OUTPUT"
printf "\tURL=%s\n" "$URL" >> "$GITHUB_OUTPUT"
printf "\tSHA256=%s\n" "$SHA256" >> "$GITHUB_OUTPUT"
