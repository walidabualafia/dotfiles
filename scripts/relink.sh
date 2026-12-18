#!/usr/bin/env bash
# Repoint installed symlinks at this checkout after the repo has been moved.
# Only links that already point into a dotfiles checkout are touched, so it
# installs nothing new (e.g. shell links stay absent unless installed before)
# and never replaces real files. Use install.sh for a first-time setup.
set -euo pipefail
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$repo/scripts/links.sh"

usage() {
  cat >&2 <<EOF
Usage: $0 [--dry-run] [--from OLD_DIR]
  --dry-run       Show what would change without changing anything.
  --from OLD_DIR  Only repoint links into OLD_DIR (the checkout's old location).
                  Needed if that old location still holds another checkout.
EOF
  exit 2
}

dry_run=false
from=
while (($#)); do
  case $1 in
    -n|--dry-run) dry_run=true ;;
    --from) [[ $# -ge 2 ]] || usage; from=${2%/}; shift ;;
    -h|--help) usage ;;
    *) usage ;;
  esac
  shift
done

changed=0 skipped=0
relink() {
  local rel=$1 target=$2 source="$repo/$1" root
  if [[ -L $target && "$(readlink "$target")" == "$source" ]]; then
    printf 'ok       %s\n' "$target"
    return
  fi
  if ! root=$(link_root "$target" "$rel"); then
    if [[ -e $target || -L $target ]]; then
      printf 'skip     %s (not a link into a dotfiles checkout)\n' "$target"
      skipped=$((skipped + 1))
    fi
    return  # not installed: leave it to install.sh
  fi
  local ours=true
  if [[ -n $from ]]; then
    [[ $root == "$from" ]] || ours=false
  else
    is_old_checkout "$root" || ours=false
  fi
  if ! $ours; then
    printf 'skip     %s -> %s (pass --from %s to repoint)\n' "$target" "$(readlink "$target")" "$root"
    skipped=$((skipped + 1))
    return
  fi
  printf 'relink   %s: %s -> %s\n' "$target" "$root" "$repo"
  changed=$((changed + 1))
  if ! $dry_run; then
    rm "$target"  # the symlink itself, never what it points to
    ln -s "$source" "$target"
  fi
}
for_each_link relink

if $dry_run; then
  printf '\nDry run: %d link(s) would be repointed, %d skipped.\n' "$changed" "$skipped"
else
  printf '\n%d link(s) repointed, %d skipped.\n' "$changed" "$skipped"
fi
