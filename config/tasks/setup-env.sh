#!/usr/bin/env bash

#MISE extends = "ui"
#MISE description = "Prompt for optional desktop environment and ensure paru on Arch"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml" }
#MISE skip_if = "[ -s $LOCAL_RC ]"

set -euo pipefail

printf "${BLUE}::${RESET} No miserc.local.toml found.\n"
read -rp "Enable desktop environment? [y/N] " REPLY

case "$REPLY" in
  [yY]|[yY][eE][sS])
    printf 'env = ["desktop"]\n' > "$LOCAL_RC"
    printf "${GREEN}✓ Done:${RESET} Enabled desktop environment in miserc.local.toml\n"
    ;;
  *)
    printf 'env = []\n' > "$LOCAL_RC"
    printf "${GREEN}✓ Done:${RESET} Created miserc.local.toml with default environments\n"
    ;;
esac

if ! command -v pacman >/dev/null 2>&1; then
  printf "${YELLOW}↷ Skipping:${RESET} paru install ${DIM}(not an Arch-based system)${RESET}\n"
elif command -v paru >/dev/null 2>&1; then
  printf "${YELLOW}↷ Skipping:${RESET} paru install ${DIM}(paru is already installed)${RESET}\n"
else
  printf "${BLUE}::${RESET} Installing paru via pacman...\n"
  sudo pacman -S --needed --noconfirm paru
  printf "${GREEN}✓ Done:${RESET} paru installed\n"
fi
