#!/usr/bin/env bash
# Link configs; preserve every replaced path alongside its original location.
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
with_shell=false
case "${1:-}" in
  '') ;;
  --shell) with_shell=true ;;
  *) echo "Usage: $0 [--shell]" >&2; exit 2 ;;
esac
stamp=$(date +%Y%m%d-%H%M%S)-$$
link() {
  local source=$1 target=$2
  mkdir -p "$(dirname "$target")"
  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    return
  fi
  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$target.backup-$stamp"
    printf 'Backed up %s\n' "$target"
  fi
  ln -s "$source" "$target"
  printf 'Linked %s\n' "$target"
}
config=${XDG_CONFIG_HOME:-$HOME/.config}
link "$repo/nvim" "$config/nvim"
link "$repo/ghostty" "$config/ghostty"
link "$repo/vim/active.vimrc" "$HOME/.vimrc"
link "$repo/vim/autoload/plug.vim" "$HOME/.vim/autoload/plug.vim"
mkdir -p "$HOME/.vimswp" "$HOME/.vimbackups"
link "$repo/tmux/vendor/tmux.conf" "$HOME/.tmux.conf"
link "$repo/tmux/tmux.conf.local" "$HOME/.tmux.conf.local"
if $with_shell; then
  link "$repo/shell/zshrc" "$HOME/.zshrc"
  link "$repo/shell/zprofile" "$HOME/.zprofile"
fi
printf '\nConfigs installed. Run scripts/restore-plugins.sh to install editor plugins.\n'
