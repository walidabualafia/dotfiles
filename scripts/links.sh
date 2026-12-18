# Sourced by install.sh and relink.sh: the one list of managed symlinks.
# Keep it bash 3.2 compatible (macOS /bin/bash).

# for_each_link FN: calls `FN <path in repo> <link location> <group>` per link.
# Group "shell" is only installed with `install.sh --shell`.
for_each_link() {
  local fn=$1 config=${XDG_CONFIG_HOME:-$HOME/.config}
  "$fn" nvim                    "$config/nvim"                   core
  "$fn" ghostty                 "$config/ghostty"                core
  "$fn" vim/active.vimrc        "$HOME/.vimrc"                   core
  "$fn" vim/autoload/plug.vim   "$HOME/.vim/autoload/plug.vim"   core
  "$fn" tmux/vendor/tmux.conf   "$HOME/.tmux.conf"               core
  "$fn" tmux/tmux.conf.local    "$HOME/.tmux.conf.local"         core
  "$fn" shell/zshrc             "$HOME/.zshrc"                   shell
  "$fn" shell/zprofile          "$HOME/.zprofile"                shell
}

# link_root LINK REL: if LINK is a symlink to <some dir>/REL, print <some dir>.
link_root() {
  local dest
  [[ -L $1 ]] || return 1
  dest=$(readlink "$1")
  [[ $dest == /*/"$2" ]] || return 1
  printf '%s\n' "${dest%/"$2"}"
}

# is_old_checkout DIR: DIR is gone (the checkout was moved) or is a copy of this repo.
is_old_checkout() {
  [[ ! -e $1 || -f $1/scripts/install.sh ]]
}
