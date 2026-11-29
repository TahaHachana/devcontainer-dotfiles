#!/usr/bin/env bash
set -euo pipefail

# The installer needs xz to unpack .tar.xz; the base image may not have it
command -v xz >/dev/null || { sudo apt-get update && sudo apt-get install -y xz-utils; }

curl -fsSL https://mitos.computer/install.sh | sh
sudo ln -sfn "$HOME/.local/bin/ms" /usr/local/bin/ms   # on PATH for devcontainer exec

mkdir -p ~/.config
ln -sfn ~/dotfiles/mitos ~/.config/mitos
