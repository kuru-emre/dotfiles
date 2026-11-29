#!/usr/bin/env bash

#MISE description = "Decrypt age key file"
#MISE skip_if = "[ -s age.txt ]"
#MISE dir = "{{ mise_config_dir }}"

age -d -o age.txt age