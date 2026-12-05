#!/usr/bin/env bash
# Bootstrap a Mac from this repo. Safe to rerun: each step skips what already exists.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

# Packages linked as whole directories because their apps rewrite or own every file inside.
FOLDED=(nvim karabiner)

if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DOTFILES/Brewfile"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
OMZ_PLUGINS="$HOME/.oh-my-zsh/custom/plugins"
[ -d "$OMZ_PLUGINS/zsh-autosuggestions" ] || git clone https://github.com/zsh-users/zsh-autosuggestions "$OMZ_PLUGINS/zsh-autosuggestions"
[ -d "$OMZ_PLUGINS/zsh-syntax-highlighting" ] || git clone https://github.com/zsh-users/zsh-syntax-highlighting "$OMZ_PLUGINS/zsh-syntax-highlighting"

[ -d "$HOME/.tmux/plugins/tpm" ] || git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# Move aside any real file that would block a link, so stow never aborts on a fresh machine.
backup_conflicts() {
  local pkg=$1 rel target
  while IFS= read -r -d '' rel; do
    rel=${rel#"$DOTFILES/$pkg/"}
    target="$HOME/$rel"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      mv "$target" "$BACKUP/$rel"
      echo "backed up $target -> $BACKUP/$rel"
    fi
  done < <(
    if [[ " ${FOLDED[*]} " == *" $pkg "* ]]; then
      find "$DOTFILES/$pkg" -mindepth 2 -maxdepth 2 -print0
    else
      find "$DOTFILES/$pkg" -type f -print0
    fi
  )
}

for dir in "$DOTFILES"/*/; do
  pkg=$(basename "$dir")
  backup_conflicts "$pkg"
  if [[ " ${FOLDED[*]} " == *" $pkg "* ]]; then
    stow --dir="$DOTFILES" --target="$HOME" --restow "$pkg"
  else
    stow --dir="$DOTFILES" --target="$HOME" --restow --no-folding "$pkg"
  fi
done

bat cache --build >/dev/null
mise install

[ -f "$HOME/.config/git/config.local" ] || echo "Tip: put this machine's git identity in ~/.config/git/config.local"
echo "Done. Open a new shell, then press prefix + I in tmux to install plugins."
