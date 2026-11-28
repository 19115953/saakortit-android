#!/usr/bin/env bash
# Publishes one Sääkortit Android version in this (public) channel repo.
#
#   scripts/publish.sh 0.1.0
#
# Builds the signed release APK from the private source repo checked out next to this
# one (../fmi-weather-app, tag android-<version> must exist there and be checked out
# clean), verifies it's signed with the release key, and creates release v<version>
# here with saakortit-<version>.apk, saakortit.apk (same file, for the stable "latest"
# link) and SHA256SUMS. Release notes come from this repo's CHANGELOG.md section
# "## <version> – ...": write it first.
#
# Needs: gh (logged in), Docker with the vartit-android-build image, and the signing
# key in ~/.config/saakortit-android (see the source repo's android/build.sh).
set -euo pipefail

version="${1:?usage: scripts/publish.sh <version>}"
channel_repo=19115953/saakortit-android
expected_cert=3b98becbcdbafc7f3a0075fc3a3c5dedaff71cc5daa742e66590344e1c0e5ef9

here="$(cd "$(dirname "$0")/.." && pwd)"
src="$(cd "$here/../fmi-weather-app" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

notes="$(awk -v v="$version" '
    $0 ~ "^## " v "( |$)" { on = 1; next }
    on && /^## / { exit }
    on { print }
' "$here/CHANGELOG.md")"
[ -n "${notes//[[:space:]]/}" ] || { echo "No CHANGELOG.md section for $version" >&2; exit 1; }

# Source must be exactly the tagged version, with no local changes.
[ -z "$(git -C "$src" status --porcelain)" ] || { echo "$src has uncommitted changes" >&2; exit 1; }
[ "$(git -C "$src" rev-parse HEAD)" = "$(git -C "$src" rev-parse "android-$version^{commit}" 2>/dev/null)" ] \
    || { echo "$src HEAD is not tag android-$version" >&2; exit 1; }
grep -q "versionName = \"$version\"" "$src/android/app/build.gradle.kts" \
    || { echo "versionName in build.gradle.kts is not $version" >&2; exit 1; }

"$src/android/build.sh" testDebugUnitTest assembleRelease
cp "$src/android/app/build/outputs/apk/release/app-release.apk" "$work/saakortit-$version.apk"

cert="$(docker run --rm -v "$work:/a:ro" vartit-android-build \
    /opt/android-sdk/build-tools/36.0.0/apksigner verify --print-certs "/a/saakortit-$version.apk" \
    | sed -n 's/^Signer #1 certificate SHA-256 digest: //p')"
[ "$cert" = "$expected_cert" ] || { echo "Unexpected signing certificate: ${cert:-none}" >&2; exit 1; }

cp "$work/saakortit-$version.apk" "$work/saakortit.apk"
(cd "$work" && sha256sum "saakortit-$version.apk" saakortit.apk > SHA256SUMS)

gh release create "v$version" -R "$channel_repo" \
    --title "Sääkortit $version" \
    --notes "$notes

**Lataa / Download:** \`saakortit-$version.apk\` (tai \`saakortit.apk\`, sama tiedosto). Asennusohjeet: [README](https://github.com/$channel_repo#asennus).

SHA-256: \`$(cut -d' ' -f1 "$work/SHA256SUMS" | head -1)\`" \
    --latest \
    "$work/saakortit-$version.apk" "$work/saakortit.apk" "$work/SHA256SUMS"

echo "Published https://github.com/$channel_repo/releases/tag/v$version"
echo "Latest:   https://github.com/$channel_repo/releases/latest/download/saakortit.apk"
