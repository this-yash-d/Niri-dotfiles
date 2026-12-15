"============= basic stuff ============"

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

"============= theme  ============"
set background=dark
colorscheme gruvbox

"============= shortcut for C ============"
exec "set <A-CR>=\<Esc>\<CR>"
map <A-CR> :w <CR> :!gcc % -o %< && ./%< <CR>
imap <A-CR> <Esc>

"============= shortcut for C ============"
call plug#begin()

" List your plugins here
   " Plug 'preservim/nerdtree'

call plug#end()
