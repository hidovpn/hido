#!/usr/bin/env bash
# Publish a Hido version to GitHub Releases (hidovpn/hido).
#
# Cách dùng:
#   scripts/release.sh 2.0.6                 # takes files from /Volumes/UGREEN/Hido/dist
#   scripts/release.sh 2.0.6 /path/to/dist -y
#
# The dist folder holds (a missing file is skipped):
#   android/Hido-<v>-android-{arm64-v8a,armeabi-v7a,x86_64}.apk   (scripts/build_android_release.sh)
#   macos/Hido-<v>-macos-arm64.dmg                                 (scripts/build_macos_release.sh)
#   windows/Hido-<v>-windows-amd64-setup.exe, Hido-<v>-windows-amd64.zip
#   linux/packages-<v without dots>/Hido-<v>-linux-{amd64,arm64}.{deb,rpm,AppImage}   (experimental)
#
# File names MUST keep this form and SHA256SUMS must exist: the in-app updater looks for
# Hido-<v>-<suffix> in the latest hidovpn/hido release and checks its SHA-256 before installing.
#
# Release notes come from the [VERSION] section of CHANGELOG.md — write it first.
set -euo pipefail

REPO="hidovpn/hido"
VERSION="${1:?Missing version, e.g. 2.0.6}"
DIST="${2:-/Volumes/UGREEN/Hido/dist}"
YES="${3:-}"
TAG="v${VERSION#v}"
VERSION="${TAG#v}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist/$TAG"

command -v gh >/dev/null || { echo "GitHub CLI required: brew install gh"; exit 1; }
gh release view "$TAG" -R "$REPO" >/dev/null 2>&1 && { echo "Release $TAG already exists"; exit 1; }

FILES=(
  "android/Hido-$VERSION-android-arm64-v8a.apk"
  "android/Hido-$VERSION-android-armeabi-v7a.apk"
  "android/Hido-$VERSION-android-x86_64.apk"
  "macos/Hido-$VERSION-macos-arm64.dmg"
  "windows/Hido-$VERSION-windows-amd64-setup.exe"
  "windows/Hido-$VERSION-windows-amd64.zip"
)
LINUX_DIR="linux/packages-${VERSION//./}"
for arch in amd64 arm64; do
  for ext in deb rpm AppImage; do
    FILES+=("$LINUX_DIR/Hido-$VERSION-linux-$arch.$ext")
  done
done

rm -rf "$OUT"; mkdir -p "$OUT"
for f in "${FILES[@]}"; do
  if [[ -f "$DIST/$f" ]]; then cp "$DIST/$f" "$OUT/"; echo "✓ $(basename "$f")"; else echo "– skipped (missing) $f"; fi
done
ls "$OUT"/Hido-* >/dev/null 2>&1 || { echo "No files to upload"; exit 1; }

# APK: right versionName, release-signed (a debug build has the .dev suffix and cannot update in place)
AAPT=$(ls -d /Volumes/UGREEN/Hido/toolchains/android-sdk/build-tools/*/aapt2 2>/dev/null | tail -1 || true)
for apk in "$OUT"/*.apk; do
  [[ -f "$apk" && -n "$AAPT" ]] || continue
  line=$("$AAPT" dump badging "$apk" | awk 'NR==1')
  [[ "$line" == *"name='com.hido.vpn'"* ]] || { echo "⚠️  $(basename "$apk") is not com.hido.vpn: $line"; exit 1; }
  [[ "$line" == *"versionName='$VERSION'"* ]] || { echo "⚠️  $(basename "$apk") has the wrong version: $line"; exit 1; }
done

(cd "$OUT" && shasum -a 256 Hido-* > SHA256SUMS)

# Release notes = the matching CHANGELOG.md section
NOTES="$OUT/notes.md"
awk -v v="$VERSION" '
  $0 ~ "^## \\[" v "\\]" {on=1; next}
  on && /^## \[/ {exit}
  on && /^\[.*\]: / {exit}
  on {print}' "$ROOT/CHANGELOG.md" > "$NOTES"
[[ -s "$NOTES" ]] || { echo "CHANGELOG.md has no [$VERSION] section"; exit 1; }
{
  echo
  echo "### Downloads"
  echo "| Platform | File |"
  echo "|---|---|"
  for f in "$OUT"/Hido-*; do
    n=$(basename "$f")
    case "$n" in
      *arm64-v8a.apk)   p="Android (arm64-v8a — most phones)";;
      *armeabi-v7a.apk) p="Android (armeabi-v7a — 32-bit phones)";;
      *x86_64.apk)      p="Android (x86_64)";;
      *macos-arm64.dmg) p="macOS Apple Silicon";;
      *setup.exe)       p="Windows x64 — installer";;
      *amd64.zip)       p="Windows x64 — portable";;
      *linux-amd64.deb)      p="Linux x64 — .deb (experimental)";;
      *linux-amd64.rpm)      p="Linux x64 — .rpm (experimental)";;
      *linux-amd64.AppImage) p="Linux x64 — AppImage (experimental)";;
      *linux-arm64.deb)      p="Linux arm64 — .deb (experimental)";;
      *linux-arm64.rpm)      p="Linux arm64 — .rpm (experimental)";;
      *linux-arm64.AppImage) p="Linux arm64 — AppImage (experimental)";;
      *)                p="";;
    esac
    echo "| $p | [\`$n\`](https://github.com/$REPO/releases/download/$TAG/$n) |"
  done
  echo
  echo "SHA-256: see \`SHA256SUMS\`."
} >> "$NOTES"

echo; cat "$OUT/SHA256SUMS"; echo; cat "$NOTES"; echo
if [[ "$YES" != "-y" ]]; then
  read -r -p "Publish $TAG to $REPO? [y/N] " ok
  [[ "$ok" == [yY] ]] || { echo "Cancelled."; exit 0; }
fi

# The README links straight to versioned files — point it at the new version
OLD=$(grep -oE 'releases/download/v[0-9][^/]*/' "$ROOT/README.md" | head -1 | sed -E 's|releases/download/v([^/]*)/|\1|')
if [[ -n "$OLD" && "$OLD" != "$VERSION" ]]; then
  for r in "$ROOT/README.md"; do
    sed -i '' -e "s/Hido-$OLD-/Hido-$VERSION-/g" -e "s|download/v$OLD/|download/v$VERSION/|g" -e "s/\*\*v$OLD\*\*/**v$VERSION**/g" "$r"
  done
fi
git -C "$ROOT" add -A
git -C "$ROOT" diff --cached --quiet || git -C "$ROOT" commit -q -m "Hido $TAG"
git -C "$ROOT" push -q origin HEAD

gh release create "$TAG" -R "$REPO" \
  --title "Hido $TAG" \
  --notes-file "$NOTES" \
  --latest \
  "$OUT"/Hido-* "$OUT/SHA256SUMS"

echo "Done: https://github.com/$REPO/releases/tag/$TAG"
