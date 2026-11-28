#!/usr/bin/env bash

#MISE description = "Initialize KeePassXC"
#MISE skip_if = "[ -s keepassxc-pw ]"
#MISE dir = "{{ xdg_config_home }}/credstore.encrypted"


systemd-ask-password -n | systemd-creds --user --name=keepassxc-pw encrypt - keepassxc-pw
