#!/usr/bin/env bash
# Bump PKGBUILD metadata from upstream's latest.json feed.
# Usage: ./update.sh
set -euo pipefail

cd "$(dirname "$0")"

feed="$(curl -fsSL https://static.heygen.ai/hyperframes-oss/desktop/latest.json)"
build="$(jq -r '.deb.build' <<<"$feed")"
sha="$(jq -r '.deb.sha256' <<<"$feed")"
url="$(jq -r '.deb.url' <<<"$feed")"

[[ "$build" =~ ^b?[0-9]+$ ]] || { echo "unexpected build: $build" >&2; exit 1; }
build="${build#b}"

# Guard against the feed and the URL disagreeing.
[[ "$url" == *"-b${build}.deb" ]] || { echo "unexpected url: $url" >&2; exit 1; }

old_build="$(sed -n 's/^_build=//p' PKGBUILD)"
if [[ "$old_build" == "$build" ]]; then
  echo "Already at build b${build}."
  exit 0
fi

sed -i -E \
  -e "s/^pkgver=.*/pkgver=0.1.0+b${build}/" \
  -e "s/^_build=.*/_build=${build}/" \
  -e "s/^sha256sums_x86_64=.*/sha256sums_x86_64=('${sha}')/" \
  PKGBUILD

makepkg --printsrcinfo > .SRCINFO
echo "Updated to build b${build} (${sha})."
