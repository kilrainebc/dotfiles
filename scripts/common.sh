#!/usr/bin/env bash
# Common setup: oh-my-zsh, symlinks, profile config

# --- Helpers ---

link_file() {
  local src="$1"
  local dst="$2"

  if [[ -L "$dst" ]]; then
    rm "$dst"
  elif [[ -f "$dst" ]]; then
    info "Backing up $dst -> ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi

  ln -sf "$src" "$dst"
  info "Linked $dst -> $src"
}

# --- Oh My Zsh ---

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  info "Installing Oh My Zsh..."
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Install custom plugins
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  info "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
  info "Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# --- Symlink Dotfiles ---

info "Symlinking dotfiles..."

link_file "$DOTFILES_DIR/zsh/.zshrc"                    "$HOME/.zshrc"
link_file "$DOTFILES_DIR/git/.gitconfig"                "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/git/.gitignore_global"         "$HOME/.gitignore_global"
link_file "$DOTFILES_DIR/vim/.vimrc"                    "$HOME/.vimrc"
link_file "$DOTFILES_DIR/tmux/.tmux.conf"               "$HOME/.tmux.conf"

mkdir -p "$HOME/.config/fastfetch"
link_file "$DOTFILES_DIR/config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"

mkdir -p "$HOME/.config"
link_file "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"

# --- Profile-specific files ---

PROFILE_DIR="$DOTFILES_DIR/profiles/$PROFILE"

if [[ -f "$PROFILE_DIR/gitconfig.local" ]]; then
  link_file "$PROFILE_DIR/gitconfig.local" "$HOME/.gitconfig.local"
fi

if [[ -f "$PROFILE_DIR/zshrc.local" ]]; then
  link_file "$PROFILE_DIR/zshrc.local" "$HOME/.zshrc.local"
fi

info "Dotfiles linked successfully."
