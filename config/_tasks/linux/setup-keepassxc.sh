#!/usr/bin/env bash

#MISE description = "Initialize KeePassXC"
#MISE skip_if = "[ -s keepassxc-pw ]"
#MISE dir = "{{ env.CRED_DIR }}"

systemd-ask-password -n | systemd-creds --user --name=keepassxc-pw encrypt - keepassxc-pw
