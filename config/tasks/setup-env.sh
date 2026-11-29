#!/usr/bin/env bash

#MISE extends = "ui"
#MISE description = "Prompt for optional desktop environment and ensure paru on Arch"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml" }
#MISE skip_if = "[ -s $LOCAL_RC ]"

set -euo pipefail

gum style --foreground 4 ":: No miserc.local.toml found."

if gum confirm --default=false "Enable desktop environment?"; then
  printf 'env = ["desktop"]\n' > "$LOCAL_RC"
  gum style --foreground 2 "✓ Enabled desktop environment in miserc.local.toml"
else
  printf 'env = []\n' > "$LOCAL_RC"
  gum style --foreground 2 "✓ Created miserc.local.toml with default environments"
fi

if ! command -v pacman >/dev/null 2>&1; then
  gum style --foreground 3 "↷ Skipping paru install (not an Arch-based system)"
elif command -v paru >/dev/null 2>&1; then
  gum style --foreground 3 "↷ Skipping paru install (already installed)"
else
  gum spin --title "Installing paru via pacman..." -- sudo pacman -S --needed --noconfirm paru
  gum style --foreground 2 "✓ paru installed"
fi
