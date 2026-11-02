#!/usr/bin/env bash
# Linux (Debian/Ubuntu) setup. Sourced by install.sh.
sudo apt-get install -y git curl ripgrep neovim vim tmux fzf bat zsh

curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

mkdir -p ~/.config/nvim
cat > ~/.config/nvim/init.vim <<'EON'
set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath = &runtimepath
source ~/.vimrc
EON
