# dotfiles

My configs for kitty, Neovim and zsh, managed with GNU Stow.
Used on Arch Linux (laptop + PC) and Termux on Android.

## Contents
- `kitty/` – terminal config with auto light/dark theme
- `nvim/` – Neovim (lazy.nvim): LSP, completion, Treesitter, Telescope, LaTeX, Go
- `zsh/` – .zshrc

## Requirements
- GNU Stow, git
- Neovim ≥ 0.10
- optional: fastfetch, Go, a LaTeX distribution

## Install
​```sh
git clone https://github.com/Walencjusz14/dotfiles ~/dotfiles
cd ~/dotfiles
stow kitty nvim zsh   # or just the packages you want
​```
If a file already exists (e.g. `~/.zshrc`), move it away first.
