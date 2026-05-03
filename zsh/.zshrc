# Zsh configuration
export ZSH_THEME="robbyrussell"
export HISTFILE=~/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000

# Better history search
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

# Vi mode
bindkey -e  # emacs mode (remove if you want vi mode)

# Aliases
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline -10'

# Docker aliases
alias d='docker'
alias dc='docker compose'
alias ds='docker stats'

# Development
alias vim='nvim'
alias v='nvim'

# Functions
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Starship prompt (if installed)
if command -v starship &> /dev/null; then
  eval "$(starship init zsh)"
fi

# Direnv (if installed)
if command -v direnv &> /dev/null; then
  eval "$(direnv hook zsh)"
fi

# Source fzf if available
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Custom PATH additions
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"
