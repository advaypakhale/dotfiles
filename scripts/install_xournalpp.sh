#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$HOME/projects/xournalpp"

if ! command -v makepkg >/dev/null; then
  exit 0
fi

commit="$(git -C "$REPO_DIR" rev-parse --short HEAD)"
if pacman -Q xournalpp-two-margins 2>/dev/null | grep -q "\.g${commit}"; then
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

(
  cd "$REPO_DIR/packaging/arch"
  BUILDDIR="$tmp/build" PKGDEST="$tmp/pkg" SRCDEST="$tmp/src" \
    makepkg -si --needed --noconfirm
)
