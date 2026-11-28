#!/usr/bin/env bash

#MISE description = "Headless DMS + Niri + dms-greeter setup"
#MISE skip_if = "[ -d ~/.config/dms ] && [ -d /etc/greetd/niri ]"

# Deploy Niri/Kitty DMS fragments & bind dms.service to niri.service without prompts
dms setup headless --compositor niri --terminal kitty --skip-existing
dms-greeter install --yes