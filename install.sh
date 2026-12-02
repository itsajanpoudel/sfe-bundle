#!/bin/sh
# Installs sfe from its latest release. sfe is one binary; sfe-apply, sfe-guard and sfe-mcp are
# links to it, made here. Run it straight from the web:
#
#   curl -fsSL https://raw.githubusercontent.com/itsajanpoudel/sfe-bundle/main/install.sh | sh
#
# Or, having cloned this repo, run ./install.sh. It downloads nothing it cannot check: each
# binary carries its own code, and sfe writes nothing to a system until a person allows it.
set -eu

REPO="${SFE_BUNDLE_REPO:-itsajanpoudel/sfe-bundle}"
BIN_DIR="${SFE_BIN_DIR:-$HOME/.local/bin}"
LINKS="sfe-apply sfe-guard sfe-mcp"

say() { printf '%s\n' "$*"; }
die() { printf 'sfe install: %s\n' "$*" >&2; exit 1; }

# sfe is a macOS program: it keeps sign-ins in the Keychain and asks on screen through the macOS
# dialog. On another system the binary would run but could neither sign in nor ask.
[ "$(uname -s)" = "Darwin" ] || die "sfe runs on macOS; this is $(uname -s)."

case "$(uname -m)" in
  arm64) ASSET="sfe-darwin-arm64" ;;
  x86_64) ASSET="sfe-darwin-x64" ;;
  *) die "no sfe build for the processor $(uname -m)." ;;
esac

URL="https://github.com/$REPO/releases/latest/download/$ASSET"
mkdir -p "$BIN_DIR"
TARGET="$BIN_DIR/sfe"
TMP="$(mktemp "${TMPDIR:-/tmp}/sfe.XXXXXX")"
trap 'rm -f "$TMP"' EXIT

say "Downloading $ASSET from the latest release of $REPO ..."
curl -fSL --proto '=https' "$URL" -o "$TMP" ||
  die "the download failed. Check that $REPO has a release with the file $ASSET."

chmod 755 "$TMP"
# A file some browsers mark as quarantined would not run; a file curl fetched is not marked, but
# this clears the mark either way so the binary starts without a Gatekeeper prompt.
xattr -d com.apple.quarantine "$TMP" 2>/dev/null || true

mv -f "$TMP" "$TARGET"
trap - EXIT
for name in $LINKS; do
  ln -sf sfe "$BIN_DIR/$name"
done

say "Installed sfe and $LINKS in $BIN_DIR."
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    say ""
    say "Add $BIN_DIR to your PATH, then open a new terminal:"
    say "  echo 'export PATH=\"$BIN_DIR:\$PATH\"' >> ~/.zshrc"
    ;;
esac
say ""
say "Then run:  sfe start"
