#!/usr/bin/env bash

#MISE description = "Initialize oo7 Keyring"
#MISE skip_if = "[ -s oo7.keyring-encryption-password ]"
#MISE dir = "{{ env.CRED_DIR }}"

systemd-ask-password -n | systemd-creds --user --name=oo7.keyring-encryption-password encrypt - oo7.keyring-encryption-password
