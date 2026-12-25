# ==========================================
# Minimal Zsh configuration for Linux
# ==========================================

# ---- Environment ----
export EDITOR="nvim"
export VISUAL="$EDITOR"
export PAGER="less"
export LESS="-FRX"

# User binaries first; only directories that exist; keep entries unique.
typeset -U path PATH
path=(~/.local/bin(N-/) ~/bin(N-/) $path)
path+=("$HOME/go/bin")
# ---- History ----
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

# SHARE_HISTORY already implies incremental appending.
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

# ---- Navigation and shell behavior ----
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt EXTENDED_GLOB
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP

# ---- Colors ----
# Fills LS_COLORS (used by ls and by completion below).
if (( $+commands[dircolors] )); then
  eval "$(dircolors -b)"
fi

# ---- Completion ----
autoload -Uz compinit

# Keep the completion cache in XDG's cache directory.
ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
[[ -d "$ZSH_CACHE_DIR" ]] || command mkdir -p "$ZSH_CACHE_DIR"

compinit -d "$ZSH_CACHE_DIR/zcompdump"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$ZSH_CACHE_DIR/zcompcache"

if [[ -n "${LS_COLORS:-}" ]]; then
  zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

# ---- Vi key bindings ----
bindkey -v
export KEYTIMEOUT=1

# Backspace can delete text typed before entering insert mode.
# In kitty: Backspace sends ^?, Ctrl+Backspace sends ^H.
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-kill-word

# Vi mode binds no Delete/Home/End. Unbound, Delete (ESC [ 3 ~) switches to
# normal mode and "~" flips the letter case. Bind both escape-sequence forms.
for keymap in viins vicmd; do
  bindkey -M $keymap '^[[3~'    delete-char        # Delete
  bindkey -M $keymap '^[[3;5~'  kill-word          # Ctrl+Delete
  bindkey -M $keymap '^[[H'     beginning-of-line  # Home
  bindkey -M $keymap '^[OH'     beginning-of-line
  bindkey -M $keymap '^[[1~'    beginning-of-line
  bindkey -M $keymap '^[[F'     end-of-line        # End
  bindkey -M $keymap '^[OF'     end-of-line
  bindkey -M $keymap '^[[4~'    end-of-line
  bindkey -M $keymap '^[[1;5D'  backward-word      # Ctrl+Left
  bindkey -M $keymap '^[[1;5C'  forward-word       # Ctrl+Right
done
unset keymap

# Press v in normal mode to edit the current command in $EDITOR.
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd 'v' edit-command-line

# Block cursor in normal mode, beam cursor in insert mode.
autoload -Uz add-zle-hook-widget
function _vi_cursor_shape() {
  if [[ $KEYMAP == vicmd ]]; then
    print -n '\e[2 q'
  else
    print -n '\e[6 q'
  fi
}
add-zle-hook-widget keymap-select _vi_cursor_shape
add-zle-hook-widget line-init _vi_cursor_shape

# ---- Useful aliases ----
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias grep='grep --color=auto'
alias c='clear'
alias reload='source "${ZDOTDIR:-$HOME}/.zshrc"'
alias hist='fc -il 1'

# ---- Git shortcuts ----
alias gs='git status --short --branch'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -15'
alias gd='git diff'

# ---- Minimal Git-aware prompt ----
autoload -Uz add-zsh-hook

function _minimal_prompt() {
  local git_info=""
  local git_status=""
  local branch=""
  local dirty=""

  # One Git status invocation for branch and working-tree state.
  git_status=$(command git status --porcelain=v1 --branch \
    --untracked-files=normal 2>/dev/null)

  if [[ $? -eq 0 && -n "$git_status" ]]; then
    # The first line starts with "## " and describes the branch.
    branch="${git_status%%$'\n'*}"
    branch="${branch#\#\# }"
    branch="${branch#No commits yet on }"

    if [[ "$branch" == "HEAD (no branch)" ]]; then
      branch="detached"
    else
      # Hide upstream/tracking details in the prompt.
      branch="${branch%%...*}"
    fi

    # Escape % so the branch name is not read as a prompt sequence.
    branch="${branch//\%/%%}"

    # Any status line after the branch header means changes exist.
    if [[ "$git_status" == *$'\n'* ]]; then
      dirty="*"
    fi

    git_info=" %F{yellow}(${branch}${dirty})%f"
  fi

  PROMPT='%F{green}%n%f:%F{blue}%~%f'"${git_info}"$'\n''%F{cyan}❯%f '
}

add-zsh-hook precmd _minimal_prompt

# ---- fzf fuzzy search ----
# Ctrl+R: history search
# Ctrl+T: file selection
# Alt+C: directory navigation
#
# Prefer fzf's built-in Zsh integration (fzf >= 0.48).
if (( $+commands[fzf] )); then
  if fzf_init="$(command fzf --zsh 2>/dev/null)"; then
    eval "$fzf_init"
  else
    for fzf_bindings in \
      /usr/share/fzf/shell/key-bindings.zsh \
      /usr/share/doc/fzf/examples/key-bindings.zsh \
      /usr/share/fzf/key-bindings.zsh
    do
      if [[ -r "$fzf_bindings" ]]; then
        source "$fzf_bindings"
        break
      fi
    done

    # Some packages install completion separately.
    for fzf_completion in \
      /usr/share/fzf/shell/completion.zsh \
      /usr/share/doc/fzf/examples/completion.zsh \
      /usr/share/fzf/completion.zsh
    do
      if [[ -r "$fzf_completion" ]]; then
        source "$fzf_completion"
        break
      fi
    done
  fi
  unset fzf_init fzf_bindings fzf_completion
fi

# ---- Local, private settings (not for a public repo) ----
[[ -r "${ZDOTDIR:-$HOME}/.zshrc.local" ]] && source "${ZDOTDIR:-$HOME}/.zshrc.local"

# ---- Autosuggestions ----
# Set the style BEFORE loading the plugin.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

for plugin in \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
  "$HOME/.local/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
do
  if [[ -r "$plugin" ]]; then
    source "$plugin"
    break
  fi
done

# ---- Syntax highlighting ----
# Keep this LAST: it wraps Zsh's line editor widgets.
for plugin in \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  "$HOME/.local/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
do
  if [[ -r "$plugin" ]]; then
    source "$plugin"
    break
  fi
done
unset plugin

fastfetch

# ==========================================
# End of configuration
# ==========================================

wyd() { echo "$(date +%F),$1,$2" >> ~/wydatki.csv; }
wydsum() {
  awk -F, -v m="$(date +%Y-%m)" '$1 ~ m {s[$3]+=$2} END {for (k in s) print s[k], k}' ~/wydatki.csv | sort -rn
}
