#!/usr/bin/env bash

#MISE description = "Initialize Systemd Creds credentials and DMS desktop setup"
#MISE skip_if = "[ \"$(uname -s)\" != 'Linux' ]"

set -euo pipefail

if [[ -t 1 ]]; then
  YELLOW='\033[0;33m'
  GREEN='\033[0;32m'
  BLUE='\033[0;34m'
  DIM='\033[2m'
  RESET='\033[0m'
else
  YELLOW='' GREEN='' BLUE='' DIM='' RESET=''
fi

info() { printf "${BLUE}::${RESET} %s\n" "$1"; }
skip() { printf "${YELLOW}↷ Skipping:${RESET} %s ${DIM}(%s)${RESET}\n" "$1" "$2"; }
done_msg() { printf "${GREEN}✓ Done:${RESET} %s\n" "$1"; }

CRED_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/credstore.encrypted"
mkdir -p "$CRED_DIR"

if [[ ! -s "$CRED_DIR/keepassxc-pw" ]]; then
  info "Encrypting keepassxc-pw..."
  systemd-ask-password -n "KeePassXC database password:" | \
    systemd-creds --user --name=keepassxc-pw encrypt - "$CRED_DIR/keepassxc-pw"
  done_msg "keepassxc-pw created"
else
  skip "keepassxc-pw" "already exists"
fi

if [[ ! -s "$CRED_DIR/oo7.keyring-encryption-password" ]]; then
  info "Encrypting oo7.keyring-encryption-password..."
  systemd-ask-password -n "oo7 keyring encryption password:" | \
    systemd-creds --user --name=oo7.keyring-encryption-password encrypt - "$CRED_DIR/oo7.keyring-encryption-password"
  done_msg "oo7.keyring-encryption-password created"
else
  skip "oo7.keyring-encryption-password" "already exists"
fi

# Deploy Niri/Kitty DMS fragments & bind dms.service to niri.service without prompts
if [[ ! -d ~/.config/dms ]]; then
  info "Running DMS headless setup..."
  dms setup headless --compositor niri --terminal kitty --skip-existing
  done_msg "DMS setup complete"
else
  skip "DMS setup" "~/.config/dms already exists"
fi

if [[ ! -d /etc/greetd/niri ]]; then
  info "Installing dms-greeter..."
  dms-greeter install --yes
  done_msg "dms-greeter installed"
else
  skip "dms-greeter install" "/etc/greetd/niri already exists"
fi
