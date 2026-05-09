export ZSH="$HOME/.oh-my-zsh"

# Starship handles the prompt
ZSH_THEME=""

plugins=(
  git
  fzf
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# --- History ---
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE

# --- Shell options ---
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS

# --- Environment ---
export PATH="$HOME/.local/bin:$PATH"
export EDITOR="vim"

# fzf: use fd for file/directory search when available
if command -v fd &>/dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# --- Aliases ---
alias cat="bat --paging=never"
alias ls="eza"
alias ll="eza -la --git"
alias la="eza -a"
alias tree="eza --tree"
alias lg="lazygit"

# tmux: `tm` attaches to "main" (or creates it). `tm <name>` for a named session.
tm() {
  local name="${1:-main}"
  tmux attach -t "$name" 2>/dev/null || tmux new -s "$name"
}

# --- Tool init ---
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

# --- Startup ---
fastfetch

# --- Profile-specific overrides (personal/work) ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
