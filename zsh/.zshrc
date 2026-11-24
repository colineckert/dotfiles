alias be='bundle exec'
alias ber='bundle exec rails'
alias bi='bundle install'
alias br='bin/rails'
alias ni='npm install'
alias cz='code ~/.zshrc'
alias k='kubectl'
alias dps='docker ps'
alias nv='nvim .'
alias tmux-sessionizer='~/.local/bin/tmux-sessionizer'
alias ts='tmux source ~/.config/tmux/tmux.conf'
alias ta='tmux attach'
alias td='tmux detach'
alias tks='tmux kill-server'
alias ohmyzsh="code ~/.oh-my-zsh"

export EDITOR="code -w"

export ZSH="$HOME/.oh-my-zsh"
eval "$(starship init zsh)"
plugins=(git vscode zsh-autosuggestions zsh-syntax-highlighting web-search vi-mode)
source $ZSH/oh-my-zsh.sh

export FZF_DEFAULT_OPTS="
	--color=fg:#908caa,bg:#0D0C10,hl:#ea9a97
	--color=fg+:#e0def4,bg+:#393552,hl+:#ea9a97
	--color=border:#44415a,header:#3e8fb0,gutter:#0D0C10
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"

[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

bindkey -v
bindkey -s "^f" "tmux-sessionizer\n"

# Machine-specific settings and secrets; never committed.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

export PATH="$PATH:$HOME/.cargo/bin"

# Keep last so mise-managed versions win over Homebrew's.
command -v mise >/dev/null && eval "$(mise activate zsh)"

export PATH="$PATH:$HOME/go/bin"
