#!/usr/bin/env bash
set -eu
sudo apt-get update
sudo apt-get install -y emacs-nox ripgrep fd-find
[ -d ~/.config/emacs ] || git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
