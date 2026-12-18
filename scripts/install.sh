#!/usr/bin/env bash
# Link configs; preserve every replaced path alongside its original location.
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo/scripts/links.sh"
with_shell=false with_brew=true
for arg in "$@"; do
  case $arg in
    --shell) with_shell=true ;;
    --no-brew) with_brew=false ;;
    *) echo "Usage: $0 [--shell] [--no-brew]" >&2; exit 2 ;;
  esac
done
# On macOS, install the packages in homebrew/Brewfile first.
if $with_brew && [[ $(uname) == Darwin ]]; then
  if command -v brew >/dev/null 2>&1; then
    brew bundle --file="$repo/homebrew/Brewfile"
  else
    printf 'Homebrew not found: skipping homebrew/Brewfile (see https://brew.sh).\n' >&2
  fi
fi
stamp=$(date +%Y%m%d-%H%M%S)-$$
link() {
  local rel=$1 target=$2 group=$3 source="$repo/$1" root
  [[ $group != shell ]] || $with_shell || return 0
  mkdir -p "$(dirname "$target")"
  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    return
  fi
  if root=$(link_root "$target" "$rel") && is_old_checkout "$root"; then
    rm "$target"  # stale link from a moved checkout: nothing to back up
  elif [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$target.backup-$stamp"
    printf 'Backed up %s\n' "$target"
  fi
  ln -s "$source" "$target"
  printf 'Linked %s\n' "$target"
}
for_each_link link
mkdir -p "$HOME/.vimswp" "$HOME/.vimbackups"
printf '\nConfigs installed. Run scripts/restore-plugins.sh to install editor plugins.\n'
