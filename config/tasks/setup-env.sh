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

echo "No miserc.local.toml found. Select machine profiles (e.g. 1 2):"

select _ in "${profiles[@]}"; do
  selected=()
  valid=true
  for num in $REPLY; do
    if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "${#profiles[@]}" ]; then
      selected+=("\"${profiles[$((num-1))]}\"")
    else
      valid=false
      break
    fi
  done

  if $valid && [ ${#selected[@]} -gt 0 ]; then
    break
  else
    echo "Invalid choice, try again."
  fi
done

IFS=", "
printf 'env = [%s]\n' "${selected[*]}" > "$LOCAL_RC"
