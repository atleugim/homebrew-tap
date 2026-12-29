#!/usr/bin/env bash
# Points Casks/visr.rb at the latest release of Visr. Changes nothing when it already is.
# Needs gh, signed in or with GH_TOKEN.
set -euo pipefail

cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/visr.rb"
release="$(gh release view --repo atleugim/visr --json tagName,assets)"
version="$(jq -r '.tagName | ltrimstr("v")' <<<"${release}")"
sha256="$(jq -r --arg name "visr-v${version}-macos-universal.dmg" \
  '.assets[] | select(.name == $name) | .digest | ltrimstr("sha256:")' <<<"${release}")"

# Both end up in a file that Homebrew runs, so nothing else gets through.
[[ "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "unexpected version: ${version}" >&2; exit 1
}
[[ "${sha256}" =~ ^[0-9a-f]{64}$ ]] || {
  echo "no checksum for the dmg of ${version}" >&2; exit 1
}

sed -E -i.bak \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha256}\"/" "${cask}"
rm "${cask}.bak"
echo "${version}"
