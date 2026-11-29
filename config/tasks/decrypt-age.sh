#!/usr/bin/env bash

#MISE extends = "ui"
#MISE description = "Decrypt age key file"
#MISE skip_if = "[ -s age.txt ]"
#MISE dir = "{{ mise_config_dir }}"

set -euo pipefail

if [[ -s age.txt ]]; then
  gum style --foreground 3 "↷ Skipping age.txt (already exists)"
  exit 0
fi

gum style --foreground 4 ":: Decrypting age key file..."
age -d -o age.txt age
chmod 600 age.txt
gum style --foreground 2 "✓ age.txt decrypted"
