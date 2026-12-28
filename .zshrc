### --- Zinit Installer --- ###

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d "$ZINIT_HOME" ] && mkdir -p "$(dirname "$ZINIT_HOME")"
[ ! -d "$ZINIT_HOME/.git" ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

### --- Core Config & History  --- ###

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt INC_APPEND_HISTORY # Write to history file immediately, not at exit
setopt SHARE_HISTORY      # Share history between multiple tabs
setopt HIST_IGNORE_DUPS   # Don't save the same command twice in a row
setopt HIST_IGNORE_SPACE  # Don't save commands starting with space (good for passwords)

### --- Aliases --- ###

alias sudo='sudo '
alias ff='fastfetch'
alias fw='firewall-cmd'
alias ll='ls -lh --color=auto'

### --- Environment & Paths --- ###

export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

eval "$(mise activate zsh)"
eval "$(fzf --zsh)"

### --- Plugins --- ###

# Base completion engine for Zsh, Improves tab completion behavior
zinit ice wait'0a' lucid
zinit snippet OMZ::lib/completion.zsh

# Adds definitions for thousands of tools.
zinit ice wait'0a' lucid blockf
zinit light zsh-users/zsh-completions

# Replaces default tab completion UI with fuzzy selection menu
zinit ice wait'0b' lucid
zinit light Aloxaf/fzf-tab

# Suggests commands from history as you type (ghost text style)
zinit ice wait'0c' lucid atload'_zsh_autosuggest_start'
zinit light zsh-users/zsh-autosuggestions

# Colors commands while typting, Shows errors instantly before execution
zinit ice wait'0c' lucid atinit"zpcompinit; zpcdreplay"
zinit light zdharma-continuum/fast-syntax-highlighting

# Enables Vim-Style keybindings in terminal
zinit ice depth=1
zinit light jeffreytse/zsh-vi-mode

function zvm_after_init() {
  source /usr/share/fzf/key-bindings.zsh
}

### ---Configuration & Styles --- ###

source "$HOME/.config/fzf/themes/noctalia.sh"
zstyle ':fzf-tab:*' use-fzf-default-opts yes

# Image Preview in fzf-tab
zstyle ':fzf-tab:complete:*' fzf-preview \
  'mime=$(file --mime-type -b "$realpath"); \
  if [[ $mime == image/* ]]; then \
    chafa --size="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}" "$realpath"; \
  elif [[ -d $realpath ]]; then \
    ls --color=always "$realpath"; \
  else \
    bat --style=numbers --color=always --line-range :500 "$realpath" 2>/dev/null; \
  fi'

### --- Prompt --- ###

eval "$(starship init zsh)"

if [[ -o interactive ]]; then
  clear
  echo
  fastfetch
fi
