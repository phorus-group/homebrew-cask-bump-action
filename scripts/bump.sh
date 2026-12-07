#!/bin/bash
set -euo pipefail

cask="$CASK_FILE"
if [ ! -f "$cask" ]; then
  echo "$cask does not exist" >&2
  exit 1
fi
case "$VERSION" in
  *[!0-9A-Za-z.,_-]*|"") echo "version '$VERSION' has characters a cask version does not take" >&2; exit 1 ;;
esac
case "$SHA256" in
  *[!0-9a-f]*|"") echo "sha256 '$SHA256' is not a lowercase hex SHA-256" >&2; exit 1 ;;
esac
if [ "${#SHA256}" -ne 64 ]; then
  echo "sha256 '$SHA256' is not 64 characters long" >&2
  exit 1
fi
for field in version sha256; do
  if [ "$(grep -c -E "^  $field \"[^\"]*\"$" "$cask")" -ne 1 ]; then
    echo "$cask has no single '$field' line" >&2
    exit 1
  fi
done

tmp="$cask.tmp"
sed -E -e "s/^  version \"[^\"]*\"$/  version \"$VERSION\"/" -e "s/^  sha256 \"[^\"]*\"$/  sha256 \"$SHA256\"/" "$cask" > "$tmp"
mv "$tmp" "$cask"
