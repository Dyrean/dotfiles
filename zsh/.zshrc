# Deduplicate PATH entries
typeset -U path

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

export BUN_INSTALL="$HOME/.bun"
path=(
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  "$HOME/go/bin"
  "$BUN_INSTALL/bin"
  "$HOME/.npm-global/bin"
  "$HOME/.blood/bin"
  $path
)

# Set Default Editor Zed
export EDITOR="zeditor --wait"
export VISUAL="$EDITOR"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname "$ZINIT_HOME")"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add completion plugins & snippets before compinit
zinit light zsh-users/zsh-completions
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# Load completions
autoload -Uz compinit && compinit
zinit cdreplay -q

# Load interactive plugins after compinit
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions

# Keybindings
bindkey -v
bindkey "^p" history-search-backward
bindkey "^n" history-search-forward

# History
HISTSIZE=1000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
command -v dircolors >/dev/null 2>&1 && eval "$(dircolors -b)"
zstyle ":completion:*" matcher-list "m:{a-z}={A-Za-z}"
zstyle ":completion:*" list-colors "${(s.:.)LS_COLORS}"
zstyle ":completion:*" menu no
zstyle ":fzf-tab:complete:cd:*" fzf-preview 'ls --color $realpath'
zstyle ":fzf-tab:complete:__zoxide_z:*" fzf-preview 'ls --color $realpath'

# Use fd instead of fzf
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"

# Aliases
alias c="clear"
alias neofetch="fastfetch"
alias oc='opencode'
alias zed='zeditor'

# Aliases: ls
alias l="eza --icons=always --group-directories-first -a"
alias ls='l'
alias la='l -l --time-style="+%Y-%m-%d %H:%M" --no-permissions --octal-permissions'
alias tree='l --tree'

# Aliases: git
alias ga='git add'
alias gap='ga --patch'
alias gb='git branch'
alias gba='gb --all'
alias gc='git commit'
alias gca='gc --amend --no-edit'
alias gce='gc --amend'
alias gco='git checkout'
alias gcl='git clone --recursive'
alias gd='git diff --output-indicator-new=" " --output-indicator-old=" "'
alias gds='gd --staged'
alias gi='git init'
alias gl='git log --graph --all --pretty=format:"%C(magenta)%h %C(white) %an  %ar%C(auto)  %D%n%s%n"'
alias gm='git merge'
alias gn='git checkout -b'  # new branch
alias gp='git push'
alias gr='git reset'
alias gs='git status --short'
alias gu='git pull'

# Aliases: docker
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dl='docker logs --tail=100'
alias dc='docker compose'

# Shell integrations
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
command -v uv >/dev/null 2>&1 && eval "$(uv generate-shell-completion zsh)"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# Vite+ bin & completions (https://viteplus.dev)
[ -s "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"

# Laravel CLI
[ -s "$HOME/.config/laravel-cli/env.sh" ] && . "$HOME/.config/laravel-cli/env.sh"

# Load syntax highlighting last so it wraps all widgets properly
zinit light zsh-users/zsh-syntax-highlighting
