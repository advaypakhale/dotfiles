#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/../faillock" && pwd)"

sudo install -m 0644 "$SRC/faillock.conf" /etc/security/faillock.conf
