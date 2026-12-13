#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
git() {
    case "$1" in
        ls-remote) return 128 ;;
        rev-parse) echo test ;;
        *) return 1 ;;
    esac
}
export -f git
if RELEASE_DRY_RUN=1 bash scripts/release-version.sh ''; then
    echo 'expected tag lookup failure to stop release' >&2
    exit 1
fi
