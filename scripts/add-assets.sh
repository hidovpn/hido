#!/usr/bin/env bash
# Upload more files to an existing release (e.g. a build finished later) and update that release's SHA256SUMS.
#
# Cách dùng:
#   scripts/add-assets.sh 2.0.5 /Volumes/UGREEN/Hido/dist/windows/Hido-2.0.5-windows-amd64-setup.exe \
#                               /Volumes/UGREEN/Hido/dist/windows/Hido-2.0.5-windows-amd64.zip
#
# File names must be Hido-<v>-<platform>-<arch>.<ext>; the app only installs a file with a matching SHA256SUMS line.
set -euo pipefail

REPO="hidovpn/hido"
VERSION="${1:?Missing version, e.g. 2.0.5}"; shift
TAG="v${VERSION#v}"; VERSION="${TAG#v}"
[[ $# -gt 0 ]] || { echo "No files to upload"; exit 1; }

for f in "$@"; do
  [[ -f "$f" ]] || { echo "Not found: $f"; exit 1; }
  [[ "$(basename "$f")" == "Hido-$VERSION-"* ]] || { echo "Wrong name: $(basename "$f") (must be Hido-$VERSION-…)"; exit 1; }
done

TMP=$(mktemp -d)
gh release download "$TAG" -R "$REPO" -p SHA256SUMS -D "$TMP" 2>/dev/null || touch "$TMP/SHA256SUMS"
for f in "$@"; do
  n=$(basename "$f")
  grep -v "  $n\$" "$TMP/SHA256SUMS" > "$TMP/s" || true
  (cd "$(dirname "$f")" && shasum -a 256 "$n") >> "$TMP/s"
  mv "$TMP/s" "$TMP/SHA256SUMS"
done
sort -k2 "$TMP/SHA256SUMS" -o "$TMP/SHA256SUMS"
cat "$TMP/SHA256SUMS"

gh release upload "$TAG" -R "$REPO" --clobber "$@" "$TMP/SHA256SUMS"

# Add a download row for each new file at the end of the release notes table
gh release view "$TAG" -R "$REPO" --json body --jq .body > "$TMP/body.md"
for f in "$@"; do
  n=$(basename "$f")
  grep -q "$n" "$TMP/body.md" && continue
  case "$n" in
    *setup.exe) p="Windows x64 — installer";;
    *amd64.zip) p="Windows x64 — portable";;
    *.dmg)      p="macOS";;
    *.apk)      p="Android";;
    *linux-amd64.deb)      p="Linux x64 — .deb (experimental)";;
    *linux-amd64.rpm)      p="Linux x64 — .rpm (experimental)";;
    *linux-amd64.AppImage) p="Linux x64 — AppImage (experimental)";;
    *linux-arm64.deb)      p="Linux arm64 — .deb (experimental)";;
    *linux-arm64.rpm)      p="Linux arm64 — .rpm (experimental)";;
    *linux-arm64.AppImage) p="Linux arm64 — AppImage (experimental)";;
    *)          p="";;
  esac
  row="| $p | [\`$n\`](https://github.com/$REPO/releases/download/$TAG/$n) |"
  last=$(grep -n '^| ' "$TMP/body.md" | tail -1 | cut -d: -f1)
  awk -v r="$row" -v n="$last" '{print} NR==n{print r}' "$TMP/body.md" > "$TMP/b2"
  mv "$TMP/b2" "$TMP/body.md"
done
gh release edit "$TAG" -R "$REPO" --notes-file "$TMP/body.md" >/dev/null
echo "Done: https://github.com/$REPO/releases/tag/$TAG"
