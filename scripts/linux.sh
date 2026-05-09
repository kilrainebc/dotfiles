#!/usr/bin/env bash
# Linux-specific setup

# Detect distro
if [[ -f /etc/os-release ]]; then
  source /etc/os-release
  DISTRO="$ID"
else
  DISTRO="unknown"
fi

info "Detected distro: $DISTRO"

case "$DISTRO" in
  ubuntu|debian)
    sudo apt update
    sudo apt install -y git curl wget vim zsh fzf ripgrep bat jq fd-find btop
    # Debian/Ubuntu name these differently
    [[ ! -L /usr/local/bin/fd ]] && sudo ln -sf "$(which fdfind)" /usr/local/bin/fd
    [[ ! -L /usr/local/bin/bat ]] && sudo ln -sf "$(which batcat)" /usr/local/bin/bat
    ;;
  fedora)
    sudo dnf install -y git curl wget vim zsh fzf ripgrep bat jq fd-find btop
    ;;
  arch)
    sudo pacman -Syu --noconfirm git curl wget vim zsh fzf ripgrep bat jq fd btop
    ;;
  *)
    warn "Unknown distro '$DISTRO' - install packages manually"
    ;;
esac

# --- Starship ---
if ! command -v starship &>/dev/null; then
  info "Installing Starship..."
  curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

# --- zoxide ---
if ! command -v zoxide &>/dev/null; then
  info "Installing zoxide..."
  curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
fi

# --- eza ---
if ! command -v eza &>/dev/null; then
  info "Installing eza..."
  cargo install eza 2>/dev/null || warn "Install Rust/cargo to get eza, or install eza via your package manager"
fi

# --- lazygit ---
if ! command -v lazygit &>/dev/null; then
  info "Installing lazygit..."
  case "$DISTRO" in
    arch) sudo pacman -S --noconfirm lazygit ;;
    *)
      LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
      curl -Lo /tmp/lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
      sudo tar xf /tmp/lazygit.tar.gz -C /usr/local/bin lazygit
      rm /tmp/lazygit.tar.gz
      ;;
  esac
fi

# --- delta ---
if ! command -v delta &>/dev/null; then
  info "Installing delta..."
  case "$DISTRO" in
    arch) sudo pacman -S --noconfirm git-delta ;;
    ubuntu|debian)
      DELTA_VERSION=$(curl -s "https://api.github.com/repos/dandavison/delta/releases/latest" | grep -Po '"tag_name": "\K[^"]*')
      curl -Lo /tmp/delta.deb "https://github.com/dandavison/delta/releases/latest/download/git-delta_${DELTA_VERSION}_amd64.deb"
      sudo dpkg -i /tmp/delta.deb
      rm /tmp/delta.deb
      ;;
    fedora)
      sudo dnf install -y git-delta
      ;;
  esac
fi

# --- tldr ---
if ! command -v tldr &>/dev/null; then
  info "Installing tldr..."
  npm install -g tldr 2>/dev/null || pip install tldr 2>/dev/null || warn "Install tldr manually"
fi

# --- uv (Python) ---
if ! command -v uv &>/dev/null; then
  info "Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

if command -v uv &>/dev/null; then
  info "Installing Python via uv..."
  uv python install 3.13 3.12
fi

# --- Node.js & Claude Code ---
if ! command -v node &>/dev/null; then
  info "Installing Node.js via nvm..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  nvm install --lts
fi

if ! command -v claude &>/dev/null; then
  info "Installing Claude Code..."
  npm install -g @anthropic-ai/claude-code
fi

# --- Nerd Font ---
FONT_DIR="$HOME/.local/share/fonts"
if [[ ! -f "$FONT_DIR/JetBrainsMonoNerdFont-Regular.ttf" ]]; then
  info "Installing JetBrains Mono Nerd Font..."
  mkdir -p "$FONT_DIR"
  curl -Lo /tmp/JetBrainsMono.tar.xz "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz"
  tar xf /tmp/JetBrainsMono.tar.xz -C "$FONT_DIR"
  rm /tmp/JetBrainsMono.tar.xz
  fc-cache -fv
fi

# --- Default shell ---
if [[ "$SHELL" != */zsh ]]; then
  info "Changing default shell to zsh..."
  chsh -s "$(which zsh)"
fi
