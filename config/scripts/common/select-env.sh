#!/usr/bin/env bash

#MISE description = "Prompt for machine environment set on first run and re-apply bootstrap"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml"}
#MISE skip_if = "[ -s $LOCAL_RC ]"

echo "No miserc.local.toml found. Select machine profile (from [env_sets] in miserc.toml):"

select profile in "desktop" "work-desktop" "server"; do
  case "$profile" in
    custom)
      read -rp "Enter comma-separated environments/sets: " SELECTED_ENV
      break
      ;;
    "")
      echo "Invalid choice, try again."
      ;;
    *)
      SELECTED_ENV="$profile"
      break
      ;;
  esac
done

echo "Saving '$SELECTED_ENV' to $LOCAL_RC and applying profile..."
mise bootstrap -E "$SELECTED_ENV" --save-env
