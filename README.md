# dotfiles

Personal Vim, Neovim, and tmux configuration.

## Layout

```text
.config/vim/
.config/nvim/
.config/tmux/
install.sh
```

## Install

```bash
git clone git@github.com:lghosth/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer creates symlinks into `~/.config` and backs up existing paths to
`~/.local/state/dotfiles/` before replacing them.

## Notes

- tmux plugin checkouts are not committed.
- Reinstall tmux plugins through TPM after installation.
- Vim compatibility links `~/.vim` and `~/.vimrc` are created by `install.sh`.
