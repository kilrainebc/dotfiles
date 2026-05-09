#!/usr/bin/env bash
set -euo pipefail

DOTFILES_REPO="https://github.com/kilrainebc/dotfiles.git"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/.dotfiles}"

# --- Helpers ---

info()  { printf "\033[1;34m==> %s\033[0m\n" "$1"; }
warn()  { printf "\033[1;33m==> %s\033[0m\n" "$1"; }
error() { printf "\033[1;31m==> %s\033[0m\n" "$1"; exit 1; }

detect_os() {
  case "$(uname -s)" in
    Darwin) echo "mac" ;;
    Linux)  echo "linux" ;;
    *)      error "Unsupported OS: $(uname -s)" ;;
  esac
}

select_profile() {
  if [[ -n "${1:-}" ]]; then
    echo "$1"
    return
  fi
  echo ""
  echo "Select a profile:"
  echo "  1) personal"
  echo "  2) work"
  echo ""
  read -rp "Choice [1]: " choice
  case "${choice:-1}" in
    1|personal) echo "personal" ;;
    2|work)     echo "work" ;;
    *)          error "Invalid profile: $choice" ;;
  esac
}

# --- Main ---

main() {
  local profile
  profile=$(select_profile "${1:-}")
  local os
  os=$(detect_os)

  info "OS: $os | Profile: $profile"

  # Determine where the dotfiles live
  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]:-/dev/null}")" 2>/dev/null && pwd)"

  if [[ -f "${BASH_SOURCE[0]:-}" && -d "$script_dir/scripts" ]]; then
    # Running directly from a clone (e.g. ./setup.sh or ~/git/dotfiles/setup.sh)
    DOTFILES_DIR="$script_dir"
    info "Using dotfiles at $DOTFILES_DIR"
  else
    # Running from curl pipe or outside the repo - clone it
    if [[ ! -d "$DOTFILES_DIR" ]]; then
      info "Cloning dotfiles to $DOTFILES_DIR"
      git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
    else
      info "Dotfiles already cloned at $DOTFILES_DIR"
      git -C "$DOTFILES_DIR" pull --rebase
    fi
  fi

  export DOTFILES_DIR
  export PROFILE="$profile"

  # Run platform-specific setup
  info "Running $os setup..."
  source "$DOTFILES_DIR/scripts/$os.sh"

  # Run common setup (symlinks, shell config)
  info "Running common setup..."
  source "$DOTFILES_DIR/scripts/common.sh"

  echo ""
  info "Done! Restart your terminal to pick up changes."
}

main "$@"
