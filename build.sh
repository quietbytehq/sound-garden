#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
v=$(cat VERSION)
[[ "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
grep -Fx "version: '$v'" snapcraft.yaml
if [[ ${GITHUB_REF_TYPE:-} == tag ]]; then [[ "$GITHUB_REF_NAME" == "v$v" ]]; fi
node tests/check.cjs --preview
base="dist/sound-garden-$v"
mkdir -p dist
cp src/index.html "$base.html"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
root="$tmp/AppDir"
install -Dm755 packaging/launch "$root/usr/bin/sound-garden"
install -Dm644 packaging/icon.svg "$root/usr/share/icons/hicolor/scalable/apps/sound-garden.svg"
install -Dm644 packaging/sound-garden.desktop "$root/usr/share/applications/sound-garden.desktop"
install -Dm644 src/index.html "$root/usr/share/sound-garden/index.html"
cp LICENSE NOTICE "$root/usr/share/sound-garden/"
mkdir -p "$root/DEBIAN"
cat > "$root/DEBIAN/control" <<CONTROL
Package: sound-garden
Version: $v
Architecture: all
Maintainer: Quiet Byte <348174427+quietbyte2026dev@users.noreply.github.com>
Depends: xdg-utils
Description: Offline teacher-led early reading activities
CONTROL
dpkg-deb --root-owner-group --build "$root" "$base-all.deb"
dpkg-deb -x "$base-all.deb" "$tmp/check"
cmp "$tmp/check/usr/share/sound-garden/index.html" src/index.html
if [[ ${1:-} == --appimage ]]; then
  rm "$root/DEBIAN/control"
  rmdir "$root/DEBIAN"
  cp packaging/launch "$root/AppRun"
  cp packaging/sound-garden.desktop "$root/"
  cp packaging/icon.svg "$root/sound-garden.svg"
  ARCH=x86_64 appimagetool --appimage-extract-and-run "$root" "$base-x86_64.AppImage"
fi
