#!/usr/bin/env bash
# Installs every extension listed in vscode-extensions.txt (one id per line).
# Run after `stow vscode` so settings.json/keybindings.json are already in place.
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
extensions_file="$script_dir/vscode-extensions.txt"

while IFS= read -r extension; do
  [ -z "$extension" ] && continue
  code --install-extension "$extension"
done < "$extensions_file"
