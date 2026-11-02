#!/usr/bin/env bash
# macOS setup. Sourced by install.sh.
if ! command -v brew >/dev/null; then
  log "Install Homebrew first: see README step 2"; exit 1
fi
log "Installing shared packages"
brew bundle --file="$DOTFILES_DIR/brew/Brewfile.base"
if [[ -f "$DOTFILES_DIR/brew/Brewfile.$PROFILE" ]]; then
  log "Installing $PROFILE packages"
  brew bundle --file="$DOTFILES_DIR/brew/Brewfile.$PROFILE"
fi
if [[ -f ~/Brewfile.local ]]; then
  log "Installing local packages"
  brew bundle --file="$HOME/Brewfile.local"
fi

[[ -d ~/.oh-my-zsh ]] || log "oh-my-zsh missing: see README step 4"
[[ -f ~/.vim/autoload/plug.vim ]] || curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
