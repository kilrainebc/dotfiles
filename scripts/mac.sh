#!/usr/bin/env bash
# macOS-specific setup

# --- Xcode CLI Tools ---
if ! xcode-select -p &>/dev/null; then
  info "Installing Xcode Command Line Tools..."
  xcode-select --install
  echo "Press any key after Xcode CLI tools finish installing..."
  read -rn 1
fi

# --- Homebrew ---
if ! command -v brew &>/dev/null; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add brew to PATH for the rest of this script
  if [[ -f /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -f /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

# --- Brew Packages ---
info "Installing shared brew packages..."
brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock

if [[ -f "$DOTFILES_DIR/profiles/$PROFILE/Brewfile" ]]; then
  info "Installing $PROFILE brew packages..."
  brew bundle --file="$DOTFILES_DIR/profiles/$PROFILE/Brewfile" --no-lock
fi

# --- uv (Python) ---
if command -v uv &>/dev/null; then
  info "Installing Python via uv..."
  uv python install 3.13 3.12
fi

# --- Claude Code ---
if ! command -v claude &>/dev/null; then
  info "Installing Claude Code..."
  npm install -g @anthropic-ai/claude-code
fi

# --- macOS Defaults ---
info "Setting macOS defaults..."
source "$DOTFILES_DIR/scripts/macos-defaults.sh"
