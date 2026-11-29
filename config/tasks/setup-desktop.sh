#!/usr/bin/env bash

#MISE description = "Initialize KeePassXC credentials and DMS desktop setup"
#MISE skip_if = "[ \"$(uname -s)\" != 'Linux' ]"

set -euo pipefail

CRED_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/credstore.encrypted"
mkdir -p "$CRED_DIR"

if [[ ! -s "$CRED_DIR/keepassxc-pw" ]]; then
  systemd-ask-password -n "KeePassXC database password:" | \
    systemd-creds --user --name=keepassxc-pw encrypt - "$CRED_DIR/keepassxc-pw"
else
  echo "Skipping keepassxc-pw (already exists)"
fi

if [[ ! -s "$CRED_DIR/oo7.keyring-encryption-password" ]]; then
  systemd-ask-password -n "oo7 keyring encryption password:" | \
    systemd-creds --user --name=oo7.keyring-encryption-password encrypt - "$CRED_DIR/oo7.keyring-encryption-password"
else
  echo "Skipping oo7.keyring-encryption-password (already exists)"
fi

# Deploy Niri/Kitty DMS fragments & bind dms.service to niri.service without prompts
if [[ ! -d ~/.config/dms ]]; then
  dms setup headless --compositor niri --terminal kitty --skip-existing
else
  echo "Skipping DMS setup (~/.config/dms already exists)"
fi

if [[ ! -d /etc/greetd/niri ]]; then
  dms-greeter install --yes
else
  echo "Skipping dms-greeter install (/etc/greetd/niri already exists)"
fi
