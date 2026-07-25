#!/usr/bin/env bash
#
# One-command installer for UClip (macOS). Downloads the latest release for your
# Mac's architecture, installs it to /Applications, and clears the quarantine
# flag so the (unsigned) app opens without a Gatekeeper prompt.
#
#   curl -fsSL https://raw.githubusercontent.com/sankethks25/uclip-releases/main/install.sh | bash
#
# Override the source repo with:  UCLIP_REPO=owner/name  before the pipe.
#
# NOTE: ASCII-only output on purpose. A Unicode glyph directly after a $variable
# breaks under non-UTF-8 locales (bash folds the bytes into the variable name).
set -euo pipefail

REPO="${UCLIP_REPO:-sankethks25/uclip-releases}"
APP="UClip"
DEST="/Applications/${APP}.app"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "UClip's installer supports macOS only." >&2
  exit 1
fi
ARCH="$(uname -m)"                       # arm64 (Apple Silicon) or x86_64 (Intel)
ASSET="UClip-macos-${ARCH}.zip"
URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"

echo "==> Downloading ${APP} for ${ARCH}..."
TMP="$(mktemp -d)"; trap 'rm -rf "${TMP}"' EXIT
if ! curl -fL --retry 3 "${URL}" -o "${TMP}/uclip.zip"; then
  echo "ERROR: Could not download: ${URL}" >&2
  echo "       Ensure repo '${REPO}' has a latest release with asset '${ASSET}'." >&2
  echo "       (Intel Mac? The x86_64 build may still be publishing.)" >&2
  exit 1
fi

echo "==> Installing to /Applications..."
ditto -x -k "${TMP}/uclip.zip" "${TMP}/x"
SRC="$(find "${TMP}/x" -maxdepth 2 -name "${APP}.app" -type d | head -1)"
if [ -z "${SRC}" ]; then
  echo "ERROR: ${APP}.app not found inside the download." >&2
  exit 1
fi
rm -rf "${DEST}"
ditto "${SRC}" "${DEST}"

# Unsigned app: strip the download quarantine so it opens on first launch.
xattr -dr com.apple.quarantine "${DEST}" 2>/dev/null || true

echo "OK: Installed -> ${DEST}"
echo "==> Launching..."
open "${DEST}" || true
