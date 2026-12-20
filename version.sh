#!/bin/bash
set -eu
cd "$(dirname "$0")"
v=${1:?Supply a new X.Y.Z}
[[ "$v" =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]
dpkg --compare-versions "$v" gt "$(cat VERSION)"
sed -i "s/^version: .*/version: '$v'/" snapcraft.yaml
printf '%s\n' "$v" > VERSION
