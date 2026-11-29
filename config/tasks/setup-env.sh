#!/usr/bin/env bash

#MISE description = "Prompt for optional desktop environment on first run"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml" }
#MISE skip_if = "[ -s $LOCAL_RC ]"

echo "No miserc.local.toml found."
read -rp "Enable desktop environment? [y/N] " REPLY

case "$REPLY" in
  [yY]|[yY][eE][sS])
    printf 'env = ["desktop"]\n' > "$LOCAL_RC"
    ;;
  *)
    printf 'env = []\n' > "$LOCAL_RC"
    ;;
esac

if command -v pacman >/dev/null 2>&1 && ! command -v paru >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm paru
fi
