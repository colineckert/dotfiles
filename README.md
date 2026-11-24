# dotfiles

macOS configs for zsh, git, tmux, Neovim, Zed, VS Code, Ghostty, Karabiner, and CLI tools, managed with [GNU Stow](https://www.gnu.org/software/stow/).

Each top-level directory is a Stow package laid out as it sits under `$HOME`. The files in `$HOME` are symlinks into this repo, so editing a config edits the repo.

## Set up a new Mac

```sh
git clone https://github.com/colineckert/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` installs Homebrew and the `Brewfile`, oh-my-zsh and its plugins, and TPM, then links every package. It moves any existing file that would block a link to `~/.dotfiles-backup/<timestamp>/`. It is safe to rerun.

## Machine-specific settings

These files are sourced if present and are never committed:

| File | Use |
|---|---|
| `~/.config/git/config.local` | Git identity for this machine, such as a work email |
| `~/.zshrc.local` | Secrets, tokens, and machine-only `PATH` entries |

Example `~/.config/git/config.local` on a work machine:

```ini
[user]
	email = me@work.example
```

## Add a config

```sh
mkdir -p ~/dotfiles/<pkg>/.config/<app>
mv ~/.config/<app>/<file> ~/dotfiles/<pkg>/.config/<app>/
cd ~/dotfiles && stow --no-folding -t ~ <pkg>
```

`nvim` and `karabiner` are linked as whole directories (no `--no-folding`), because Karabiner replaces a symlinked `karabiner.json` with a regular file when it saves.

## Update the Brewfile

```sh
brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode
```
