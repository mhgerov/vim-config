# vim-config
Vim files for various IDEs

## Vim Setup

Clone Vundle repo to `vimfiles` directory IAW directions

Create `.vimrc` file and add these lines:
```vim
source ~/vim-config/.vimrc
source ~/vim-config/common.vim
```

The `~/` is necessary so that gVim can be opened from any directory. 

Run `:PluginInstall` to get all plugins installed.

### Windows gVim

[Vundle for Windows Setup](https://github.com/VundleVim/Vundle.vim/wiki/Vundle-for-Windows)

Windows gVim might have scaling issues. Try following the thread on [Reddit](https://www.reddit.com/r/vim/comments/fdr7bf/vim_is_too_small_on_windows/). Use `:set guifont=*` to interactively decide on font and size, then update the local *.vimrc*:

```vim
set guifont=Consolas:h12
```

## NeoVim

Neovim does not read `~/.vimrc`. It loads `init.lua` (or `init.vim`) from `~/.config/nvim/`, so the Vundle-based `.vimrc` is not used here.

Source only the shared settings by adding this line to `~/.config/nvim/init.lua`:

```lua
vim.cmd.source(vim.fn.expand('~/vim-config/common.vim'))
```

If your config uses `init.vim` instead:

```vim
source ~/vim-config/common.vim
```
