#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/../greetd" && pwd)"

sudo pacman -S --needed --noconfirm greetd greetd-tuigreet gnome-keyring
sudo install -m 0644 "$SRC/config.toml" /etc/greetd/config.toml
sudo install -m 0644 "$SRC/pam" /etc/pam.d/greetd
sudo systemctl enable greetd.service
systemctl --user enable gnome-keyring-daemon.socket
