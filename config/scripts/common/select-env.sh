#!/usr/bin/env bash
set -euo pipefail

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

select profile in "base" "desktop" "work-desktop" "custom"; do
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
    custom)
      read -rp "Enter comma-separated environments/sets: " RAW_ENV
      # Convert "a, b" into TOML array elements: "a", "b"
      SELECTED_ENV=$(echo "$RAW_ENV" | awk -F',' '{
        for (i=1; i<=NF; i++) {
          gsub(/^[ \t]+|[ \t]+$/, "", $i)
          if ($i != "") printf "%s\"%s\"", (count++ ? ", " : ""), $i
        }
      }')
      break
      ;;
    *)
      echo "Invalid choice, try again."
      ;;
  esac
done

mkdir -p "$(dirname "$LOCAL_RC")"

if [[ "$profile" == "custom" ]]; then
  printf 'env = [%s]\n' "$SELECTED_ENV" > "$LOCAL_RC"
else
  printf 'env = ["%s"]\n' "$SELECTED_ENV" > "$LOCAL_RC"
fi

echo "Saved $(cat "$LOCAL_RC") to $LOCAL_RC"

# Re-apply bootstrap with the newly saved environment
mise bootstrap
