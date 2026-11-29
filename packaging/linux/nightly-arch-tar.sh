#!/usr/bin/env bash
# Stage the SinWrite Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.sinwrite-nightly"
mv "$stage/bin/sinwrite" "$stage/bin/.sinwrite-nightly/sinwrite"
cp "$here/nightly-launcher.sh" "$stage/bin/sinwrite"
chmod 755 "$stage/bin/sinwrite"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
