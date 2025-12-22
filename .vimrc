set nocompatible

" Pick the correct Vim config directory:
" - Windows: ~/vimfiles
" - Unix:    ~/.vim
if has('win32') || has('win64')
  set shellslash
  let s:vimdir = expand('~/vimfiles')
else
  let s:vimdir = expand('~/.vim')
endif

" Vundle paths
let s:vundle_dir = s:vimdir . '/bundle'
let s:vundle_rtp = s:vundle_dir . '/Vundle.vim'

filetype off
execute 'set rtp+=' . s:vundle_rtp

call vundle#begin(s:vundle_dir)

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

Plugin 'vim-airline/vim-airline'
Plugin 'morhetz/gruvbox'

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line

" required for gruvbox
autocmd vimenter * ++nested colorscheme gruvbox
set background=dark

" http://vimcasts.org/episodes/show-invisibles/
nmap <leader>l :set list!<CR>
set listchars=tab:▸\ ,eol:¬,space:.
