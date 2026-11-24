[ -d "$HOME/.docker/bin" ] && export PATH="$PATH:$HOME/.docker/bin"

# Homebrew (Apple Silicon) first so native tools in /opt/homebrew win over /usr/local.
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null && eval "$(pyenv init --path)"

[ -d /Library/Frameworks/Python.framework/Versions/3.13/bin ] &&
  PATH="/Library/Frameworks/Python.framework/Versions/3.13/bin:$PATH"
export PATH
