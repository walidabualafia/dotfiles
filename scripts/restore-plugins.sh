#!/usr/bin/env bash
# Requires the configs to have been installed first. Downloads pinned plugins.
set -euo pipefail
for tool in git vim nvim; do
  command -v "$tool" >/dev/null || { echo "Missing required tool: $tool" >&2; exit 1; }
done
vim -Nu "$HOME/.vimrc" -n -es +'PlugInstall --sync' +qa
nvim --headless '+Lazy! restore' +qa
nvim --headless +'lua require("base46").load_all_highlights()' +qa
