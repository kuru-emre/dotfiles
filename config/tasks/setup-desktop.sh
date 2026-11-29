#!/usr/bin/env bash

#MISE extends = "ui"
#MISE description = "Initialize Systemd Creds credentials and DMS desktop setup"
#MISE skip_if = "[ \"$(uname -s)\" != 'Linux' ]"

set -euo pipefail

CRED_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/credstore.encrypted"
mkdir -p "$CRED_DIR"

if [[ ! -s "$CRED_DIR/keepassxc-pw" ]]; then
  gum style --foreground 4 ":: Encrypting keepassxc-pw..."
  systemd-ask-password -n "KeePassXC database password:" | \
    systemd-creds --user --name=keepassxc-pw encrypt - "$CRED_DIR/keepassxc-pw"
  gum style --foreground 2 "✓ keepassxc-pw created"
else
  gum style --foreground 3 "↷ Skipping keepassxc-pw (already exists)"
fi

if [[ ! -s "$CRED_DIR/oo7.keyring-encryption-password" ]]; then
  gum style --foreground 4 ":: Encrypting oo7.keyring-encryption-password..."
  systemd-ask-password -n "oo7 keyring encryption password:" | \
    systemd-creds --user --name=oo7.keyring-encryption-password encrypt - "$CRED_DIR/oo7.keyring-encryption-password"
  gum style --foreground 2 "✓ oo7.keyring-encryption-password created"
else
  gum style --foreground 3 "↷ Skipping oo7.keyring-encryption-password (already exists)"
fi

if [[ ! -d ~/.config/dms ]]; then
  gum spin --title "Running DMS headless setup..." -- \
    dms setup headless --compositor niri --terminal kitty --skip-existing
  gum style --foreground 2 "✓ DMS setup complete"
else
  gum style --foreground 3 "↷ Skipping DMS setup (~/.config/dms already exists)"
fi

if [[ ! -d /etc/greetd/niri ]]; then
  gum spin --title "Installing dms-greeter..." -- \
    dms-greeter install --yes
  gum style --foreground 2 "✓ dms-greeter installed"
else
  gum style --foreground 3 "↷ Skipping dms-greeter install (/etc/greetd/niri already exists)"
fi

if [[ "$(fc-match -f '%{family} %{style}' monospace)" != "NotoSansM Nerd Font Regular" ]]; then
  gum spin --title "Updating font cache..." -- \
    fc-cache -fv
  gum style --foreground 2 "✓ Font cache updated"
else
  gum style --foreground 3 "↷ Skipping font cache (monospace already NotoSansM Nerd Font)"
fi
