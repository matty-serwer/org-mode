#!/usr/bin/env bash

set -eu
CONFIG=/workspaces/emacs-config
[ -d "$CONFIG/.git" ] || git clone https://github.com/matty-serwer/emacs-config "$CONFIG"
mkdir -p ~/.config
ln -sfn "$CONFIG" ~/.config/doom
ln -sfn /workspaces/org-mode ~/org
~/.config/emacs/bin/doom install --force

grep -q '# doom-codespace' ~/.bashrc || cat >>~/.bashrc <<'EOF'
# doom-codespace
export PATH="$HOME/.config/emacs/bin:$PATH"
alias e='emacsclient -t -a ""'
orgsync() {
  for r in /workspaces/org-mode /workspaces/emacs-config; do
    git -C "$r" add -A && git -C "$r" commit -qm "sync $(date '+%F %R')"
    git -C "$r" pull --rebase -q && git -C "$r" push -q
  done
}
EOF
