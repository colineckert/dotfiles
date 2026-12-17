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
	--color=fg:#c0caf5,bg:#16161e,hl:#2ac3de
	--color=fg+:#c0caf5,bg+:#283457,hl+:#2ac3de
	--color=border:#27a1b9,header:#ff9e64,gutter:#16161e
	--color=spinner:#ff007c,info:#545c7e,separator:#ff9e64
	--color=pointer:#ff007c,marker:#ff007c,prompt:#2ac3de
	--color=query:#c0caf5:regular,scrollbar:#27a1b9"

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
