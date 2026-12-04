#!/bin/sh
# Cria links em ~/.config. O que já existir é renomeado para .bak-<data>.
set -eu
repo=$(cd "$(dirname "$0")" && pwd)
config="${XDG_CONFIG_HOME:-$HOME/.config}"
stamp=$(date +%Y%m%d-%H%M%S)
mkdir -p "$config"
for name in nvim ghostty tmux; do
  target="$config/$name"
  if [ -e "$target" ] || [ -L "$target" ]; then
    mv "$target" "$target.bak-$stamp"
    echo "backup: $target.bak-$stamp"
  fi
  ln -s "$repo/$name" "$target"
  echo "link: $target"
done
