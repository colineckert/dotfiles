# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/colineckert/.docker/bin"
# End of Docker Desktop section.

# Homebrew (Apple Silicon). Must come first so native tools in /opt/homebrew
# win over the old Intel ones in /usr/local. No-op until Homebrew is installed.
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null && eval "$(pyenv init --path)"
# Setting PATH for Python 3.13
# The original version is saved in .zprofile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.13/bin:${PATH}"
export PATH
