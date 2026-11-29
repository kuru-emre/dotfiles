if [[ -t 1 ]]; then
  YELLOW='\033[0;33m' GREEN='\033[0;32m' BLUE='\033[0;34m' DIM='\033[2m' RESET='\033[0m'
else
  YELLOW='' GREEN='' BLUE='' DIM='' RESET=''
fi

info() { printf "${BLUE}::${RESET} %s\n" "$1"; }
skip() { printf "${YELLOW}↷ Skipping:${RESET} %s ${DIM}(%s)${RESET}\n" "$1" "$2"; }
done_msg() { printf "${GREEN}✓ Done:${RESET} %s\n" "$1"; }
