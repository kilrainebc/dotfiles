# dotfiles

Personal config for macOS / Linux. Symlinks shell, editor, git, and tmux configs into `$HOME` from this repo.

## Install

```sh
git clone https://github.com/kilrainebc/dotfiles.git ~/git/dev/dotfiles
cd ~/git/dev/dotfiles
./setup.sh                   # prompts for personal vs work profile
```

`setup.sh` installs Homebrew packages from `Brewfile`, sets up oh-my-zsh + plugins, and symlinks everything in `scripts/common.sh` to `$HOME`.

## Layout

```
zsh/.zshrc            shell config (oh-my-zsh + plugins, aliases, tm function)
vim/.vimrc            vim config
tmux/.tmux.conf       tmux config — Ctrl-Space prefix, vim bindings
git/                  .gitconfig, .gitignore_global
config/starship.toml  prompt config
config/fastfetch/     startup splash config
profiles/{personal,work}/  per-profile overrides (gitconfig.local, zshrc.local)
scripts/              setup.sh entrypoints (common, mac, linux, macos-defaults)
Brewfile              shared homebrew packages
```

## tmux quick reference

Prefix is **`Ctrl-Space`** (not the default `Ctrl-b`). All commands: hold Ctrl, tap Space, release, then the next key.

Start a session with the `tm` alias:

```sh
tm           # attach to "main" or create it
tm work      # attach to "work" or create it
```

| Action | Keys |
|---|---|
| split horizontally (stacked) | `Ctrl-Space s` |
| split vertically (side by side) | `Ctrl-Space v` |
| move between panes | `Ctrl-Space h` / `j` / `k` / `l` |
| resize panes | `Ctrl-Space H` / `J` / `K` / `L` (repeatable) |
| zoom pane fullscreen | `Ctrl-Space z` |
| cycle preset layouts | `Ctrl-Space Space` |
| new window | `Ctrl-Space c` |
| jump to window N | `Ctrl-Space 1` … `9` |
| next / prev window | `Ctrl-Space Tab` / `Shift-Tab` |
| rename window | `Ctrl-Space ,` |
| session picker | `Ctrl-Space S` |
| detach (leave running) | `Ctrl-Space d` |
| scroll / copy mode | `Ctrl-Space [` then `v` to select, `y` to yank |
| reload `~/.tmux.conf` | `Ctrl-Space r` |

Mouse is on — click panes/windows, drag borders to resize, scroll naturally.
