#!/usr/bin/env bash

#MISE description = "Initialize KeePassXC credentials and DMS desktop setup"
#MISE skip_if = "[ \"$(uname -s)\" != 'Linux' ]"

set -euo pipefail

CRED_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/credstore.encrypted"
mkdir -p "$CRED_DIR"

if [[ ! -s "$CRED_DIR/keepassxc-pw" ]]; then
  systemd-ask-password -n "KeePassXC database password:" | \
    systemd-creds --user --name=keepassxc-pw encrypt - "$CRED_DIR/keepassxc-pw"
fi

if [[ ! -s "$CRED_DIR/oo7.keyring-encryption-password" ]]; then
  systemd-ask-password -n "oo7 keyring encryption password:" | \
    systemd-creds --user --name=oo7.keyring-encryption-password encrypt - "$CRED_DIR/oo7.keyring-encryption-password"
fi

# Deploy Niri/Kitty DMS fragments & bind dms.service to niri.service without prompts
if [[ ! -d ~/.config/dms ]]; then
  dms setup headless --compositor niri --terminal kitty --skip-existing
fi

if [[ ! -d /etc/greetd/niri ]]; then
  dms-greeter install --yes
fi
