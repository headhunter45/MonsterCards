#!/usr/bin/env bash
# Prints this commit's version. Kept for CI and existing callers; the rules live
# in compute-version.sh.
#
# Usage: scripts/get-version.sh [--prefix|--tag|--github-env]
#   --prefix, --tag   print it with the leading "v"
#   --github-env      write version_name and version_tag to $GITHUB_OUTPUT
set -euo pipefail

VERSION="$("$(dirname "${BASH_SOURCE[0]}")/compute-version.sh")"

case "${1:-}" in
  --prefix|--tag) echo "v$VERSION" ;;
  --github-env)
    if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
      {
        echo "version_name=$VERSION"
        echo "version_tag=v$VERSION"
      } >> "$GITHUB_OUTPUT"
    fi
    echo "Resolved version: $VERSION (tag: v$VERSION)"
    ;;
  *) echo "$VERSION" ;;
esac
