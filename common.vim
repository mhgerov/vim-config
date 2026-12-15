set number relativenumber

" Indentation: spaces, 4 wide; tabstop is the single knob
set expandtab       " Tab key inserts spaces
set tabstop=4       " display width of a literal tab
set shiftwidth=0    " 0 = follow tabstop for >>, <<, autoindent
set softtabstop=-1  " -1 = follow shiftwidth for Tab/Backspace
set smartindent

" Tabs required/conventional for these filetypes
autocmd FileType make,go setlocal noexpandtab
