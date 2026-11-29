#!/usr/bin/env bash

#MISE description = "Prompt for machine environment set on first run and re-apply bootstrap"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml", CONF_DIR = "{{ mise_config_dir }}/conf.d" }
#MISE skip_if = "[ -s $LOCAL_RC ]"

profiles=()
for file in "$CONF_DIR"/*.toml; do
  [ -e "$file" ] || continue
  name="${file##*/}"
  name="${name%.toml}"
  name="${name%.linux}"
  name="${name%.macos}"
  [[ " ${profiles[*]} " == *" $name "* ]] || profiles+=("$name")
done

echo "No miserc.local.toml found. Select machine profile:"

select profile in "${profiles[@]}"; do
  if [ -n "$profile" ]; then
    SELECTED_ENV="$profile"
    break
  else
    echo "Invalid choice, try again."
  fi
done

printf 'env = ["%s"]\n' "$SELECTED_ENV" > "$LOCAL_RC"
