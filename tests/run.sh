#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d "$here/work.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fail=0
sha=1111111111111111111111111111111111111111111111111111111111111111

check() {
  local name="$1"
  shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; fail=1; fi
}

cp "$here/fixture/Casks/testcask.rb" "$work/cask.rb"
CASK_FILE="$work/cask.rb" VERSION=2026.12.2 SHA256="$sha" "$here/../scripts/bump.sh"
check "the version is set" grep -q '^  version "2026.12.2"$' "$work/cask.rb"
check "the sha256 is set" grep -q "^  sha256 \"$sha\"$" "$work/cask.rb"
check "the url keeps its interpolation" grep -q 'v#{version}/Testcask-#{version}.dmg' "$work/cask.rb"

cp "$here/fixture/Casks/testcask.rb" "$work/bad.rb"
if CASK_FILE="$work/bad.rb" VERSION='1.0"; system "x' SHA256="$sha" "$here/../scripts/bump.sh" 2> /dev/null; then
  check "a version with a quote is refused" false
else
  check "a version with a quote is refused" true
fi
check "a refused version leaves the cask as it was" cmp -s "$here/fixture/Casks/testcask.rb" "$work/bad.rb"

if CASK_FILE="$work/bad.rb" VERSION=2026.12.2 SHA256=abc "$here/../scripts/bump.sh" 2> /dev/null; then
  check "a short sha256 is refused" false
else
  check "a short sha256 is refused" true
fi

exit "$fail"
