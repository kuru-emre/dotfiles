#!/usr/bin/env bash

#MISE description = "Prompt for machine environment set on first run and re-apply bootstrap"
#MISE env = { LOCAL_RC = "{{ mise_config_dir }}/miserc.local.toml" }
#MISE skip_if = "[ -s $LOCAL_RC ]"

case "$(uname -s)" in
  Linux)  OS="linux" ;;
  Darwin) OS="macos" ;;
  *)
    echo "Unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac

echo "No miserc.local.toml found. Select machine profile:"

select profile in "base" "desktop" "work-desktop"; do
  case "$profile" in
    base)
      SELECTED_ENV="${OS}-base"
      break
      ;;
    desktop)
      SELECTED_ENV="${OS}-desktop"
      break
      ;;
    work-desktop)
      SELECTED_ENV="work-${OS}-desktop"
      break
      ;;
    *)
      echo "Invalid choice, try again."
      ;;
  esac
done

printf 'env = ["%s"]\n' "$SELECTED_ENV" > "$LOCAL_RC"

# Re-apply bootstrap with the newly saved environment
mise bootstrap
