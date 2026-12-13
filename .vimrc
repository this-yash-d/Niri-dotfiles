set nocompatible
syntax on
filetype on
filetype plugin on
filetype indent on

set number
set showcmd
set showmatch
set wildmenu

set incsearch
set ignorecase
set smartcase
set hlsearch

set tabstop=4
set shiftwidth=4
set expandtab

" compile and run current c file"
map <F5> :w <CR> :!gcc % -o %< && ./%< <CR>
