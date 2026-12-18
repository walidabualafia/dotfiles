# dotfiles

My terminal setup — Neovim (NvChad) and tmux (oh-my-tmux) — tuned for working
over SSH on HPC clusters, inside tmux, with copy/paste reaching my local
clipboard. Plus cool dotfiles I've found and collected over the years (not
all of them are my own, but most are).

## What's in here

**Active setup:** what I use day to day, installed by symlink:

| Path | What it is | Installed to |
|---|---|---|
| `nvim/` | NvChad config (starter + my customizations) | `~/.config/nvim` |
| `ghostty/config` | Active Ghostty config | `~/.config/ghostty/config` |
| `vim/active.vimrc` | Active Vim config, pinned vim-plug plugins | `~/.vimrc` |
| `shell/` | Optional portable Zsh setup | `~/.zshrc`, `~/.zprofile` |
| `tmux/vendor/tmux.conf` | Pinned oh-my-tmux base | `~/.tmux.conf` |
| `tmux/tmux.conf.local` | My oh-my-tmux customizations | `~/.tmux.conf.local` |
| `claude/skills/dev-env-setup/` | Claude Code skill that sets all of this up on a new machine | `~/.claude/skills/dev-env-setup` |

Because these are symlinked from the repo, editing them in place edits the
repo: commit and push here, then `git pull` on other machines.

**Collection:** older and alternative configs, kept for reference and
copied by hand when needed. They're [described below](#the-collection).

## Quick setup

On the other machine, clone (or pull) this repository, then run:

```sh
git clone git@github.com:walidabualafia/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/install.sh
./scripts/restore-plugins.sh
```

On macOS, `install.sh` first installs the packages in `homebrew/Brewfile` with
`brew bundle` (Homebrew must already be installed; without it this step is
skipped with a note). Pass `--no-brew` to skip it. Elsewhere it is skipped.

Use `./scripts/install.sh --shell` to also install the portable Zsh prompt,
colors, aliases and Grizzlies banner. Existing files/directories are renamed
in place with a `.backup-<timestamp>-<pid>` suffix before linking. Re-running
is safe. Installed configs are symlinks into the checkout, so they break if
you move it. After a move, repoint them from the new location:

```sh
./scripts/relink.sh --dry-run   # preview
./scripts/relink.sh
```

This only repoints links that already go into a dotfiles checkout. It never
replaces real files and installs nothing new. If the old location still holds
another checkout, pass `--from <old-dir>`. The managed links are listed in
`scripts/links.sh`, which both scripts read.

After future `git pull` operations, run the plugin restore script again.

Private database aliases and the local certificate path are deliberately
excluded. Put machine-specific settings in `~/.zshrc.local` or
`~/.zprofile.local`; these files are not installed or overwritten. If opting
into the shell setup on this Mac, transfer the needed private settings from
the backed-up `.zshrc` into `.zshrc.local`.

The installer honors `XDG_CONFIG_HOME` for Neovim and Ghostty. On macOS,
Ghostty can also read `~/Library/Application Support/com.mitchellh.ghostty/`;
check that directory for conflicting settings on the target machine (the
local `config.ghostty` was empty).

For Linux, install Neovim ≥ 0.11, Vim, tmux ≥ 3.2, Git, curl, ripgrep,
a C compiler, Node.js and StyLua with your package manager first. Install
Ghostty and JetBrainsMono Nerd Font on the graphical machine. The captured
Ghostty config includes macOS settings and Command-key bindings; adapt those
on non-macOS hosts. Its shell command expects `/bin/zsh`.

### Reproducibility

- Neovim uses the existing `nvim/lazy-lock.json`; restore instead of updating.
- Vim's active config pins all 14 plugins to their locally installed commits.
  The installed vim-plug loader is included in `vim/autoload/plug.vim`.
- oh-my-tmux is vendored at the locally installed commit, with its licenses,
  so setup does not silently fetch a different version.
- Ghostty's active config is copied verbatim, including Srcery, 28pt
  JetBrainsMono Nerd Font, opacity and tmux shortcuts.
- Application binaries are not pinned by Homebrew. The source Mac reported
  Neovim 0.12.5, tmux 3.7c and Ghostty 1.4.0. Identical settings do not guarantee
  identical rendering across operating systems or application versions.

Language servers and external formatters are separate dependencies. The
Neovim config enables HTML/CSS servers and StyLua; install HTML/CSS servers
with `:Mason` as needed. Vim's filetype formatting requires the corresponding
formatters (for example `autopep8`, `clang-format` and `gofmt`) on PATH.

The existing Claude setup skill remains available in
`claude/skills/dev-env-setup/` for additional HPC/Linux setup guidance.

## Customizations

### Neovim (`nvim/`)

NvChad v2.5 with default keybinds, so the NvChad docs apply as-is.

- `github_dark` theme (toggle to `github_light`), italic comments, dashboard on start
- blink.cmp for completion
- Truecolor forced on, since tmux hides it from Neovim's auto-detection
- **Over SSH**, yanks go to your *local* clipboard via OSC 52. Pasting with `p`
  uses Neovim's own registers; to paste from your local clipboard, use your
  terminal's paste shortcut. Locally (e.g. macOS) Neovim uses the system
  clipboard as normal.

### tmux (`tmux/tmux.conf.local`)

The stock oh-my-tmux template plus:

- `set -s set-clipboard on`, so programs inside tmux (like Neovim) can reach
  your local clipboard
- A weather widget in the status bar (`Memphis: ☀️ +77°F`, from
  [wttr.in](https://wttr.in), refreshed every 15 minutes). To change the city,
  edit the `wttr.in/Memphis` line in the file.

## The collection

To use one of these, copy it into place (e.g. `cp vim/main.vimrc ~/.vimrc`)
and install whatever plugin manager it uses.

### `vim/`

Vim configs unless noted, by plugin manager and completion engine:

| File | Plugin manager | Completion | Notes |
|---|---|---|---|
| `main.vimrc` | Vundle | YouCompleteMe | My main Vim config (v1.0, 2023): srcery theme, auto-format on save (`F3` to format), Go/Racket/LaTeX/emmet support |
| `vimproved.vimrc` | vim-plug | YouCompleteMe | Like `main.vimrc` on vim-plug, with vim-airline |
| `coc.vimrc` | vim-plug | coc.nvim | `vimproved.vimrc` with YCM swapped for CoC, plus CoC's standard keymaps |
| `coc.cluster.code.vimrc` | vim-plug | coc.nvim | **Neovim** variant of `coc.vimrc` for the cluster (v1.1, 2024) |
| `turing.vimrc` | vim-plug | — | Lightweight config for the "turing" machine (v1.1, 2025): gruvbox, custom statusline, cursorline flash on search |
| `plugged.vimrc` | vim-plug | — | **Neovim** config (`~/.config/nvim/plugged`) with vim-airline and srcery |
| `vundle.vimrc` | Vundle | YouCompleteMe | Plugin-heavy: fugitive, commentary, surround, syntastic, airline, rainbow brackets |
| `cool.vimrc` | Vundle | YouCompleteMe | gruvbox + truecolor ([iTerm/tmux/Vim truecolor guide](https://tomlankhorst.nl/iterm-tmux-vim-true-color/)) |
| `minor.vimrc` | Vundle | YouCompleteMe | Like `cool.vimrc` with the srcery theme |
| `ubuntu.vimrc` | Vundle | YouCompleteMe | Like `cool.vimrc`, used on Ubuntu |

### `tmux/`

| File | Notes |
|---|---|
| `oh-my.tmux.conf` | An older customized [oh-my-tmux](https://github.com/gpakosz/.tmux) local config: Powerline separators and a wttr.in weather widget that calls the API on every status refresh (replaced by `tmux.conf.local`) |
| `tpm.tmux.conf` | Small config using [TPM](https://github.com/tmux-plugins/tpm): `C-a` prefix, vim-style `hjkl` pane movement, tmux-themepack Powerline theme |
| `hardcore.tmux.conf` | No plugins: a dump of tmux's default options plus vi copy mode, `C-a` prefix, `Alt`+arrows to switch panes, `prefix r` to reload |

### `bash/`

| File | Platform | Notes |
|---|---|---|
| `clean-shared.bashrc` | Linux cluster | Standard RHEL-style `.bashrc`: colored prompt, history settings, `ls`/`grep` colors, `sq` = `squeue` (Slurm) |
| `lotus.bashrc` | Linux cluster | Identical to `clean-shared.bashrc` |
| `godspeed.bashrc` | Linux cluster | Lmod, spack and Neovim from `~/.local/apps`, `vim` = `nvim`, `tmux -u` |
| `colorful-debian.bashrc` | Linux / macOS | Tiny Debian-style `[user@host: cwd]$` colored prompt, with a macOS section |
| `personal.bashrc` | macOS | Colored prompt, Java, Google Cloud SDK, Anaconda |
| `modular.bash_profile` | macOS | Prompt switcher aliases (`linux`, `beautify` = oh-my-bash, `powerline`, `sexy`), plus Go, Racket, Ruby (chruby), Homebrew completion, iTerm2 integration |

### `misc/`

| File | Notes |
|---|---|
| `synth-shell-greeter.config` | Config for the [synth-shell](https://github.com/andresgongora/synth-shell) login greeter: custom logo, system info and resource bars. It shows your local *and public* IP at login |
| `themes/robbyrussell.theme.sh` | [oh-my-bash](https://github.com/ohmybash/oh-my-bash) port of oh-my-zsh's [robbyrussell](https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/robbyrussell.zsh-theme) theme, with the hostname added |

## Tips

- **Clipboard over SSH** needs a local terminal that supports OSC 52: iTerm2
  (enable *Settings → General → Selection → Applications in terminal may
  access clipboard*), Ghostty, WezTerm, kitty or Windows Terminal.
- **Symbols missing from the tmux status bar?** Your locale isn't UTF-8 (on
  clusters, `LC_ALL=C` is common). Start tmux with `tmux -u`.
- **Upgraded tmux but nothing changed?** Run `tmux kill-server` once; a new
  client can't talk to an old server.
