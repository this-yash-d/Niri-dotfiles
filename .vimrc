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

"============= plugins ============"
call plug#begin()

" List your plugins here
   " Plug 'preservim/nerdtree'

call plug#end()

"============= coc  ============"
packadd coc.nvim
" Add to ~/.vimrc or ~/.config/nvim/init.vim
let g:coc_global_extensions = ['coc-pyright', 'coc-clangd']

set nobackup
set nowritebackup
set updatetime=300
set signcolumn=yes
set laststatus=2

" Show coc.nvim status, including extension installation progress
set statusline^=%{coc#status()}

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1] =~# '\s'
endfunction

" Trigger completion with Tab and navigate the completion menu
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" Diagnostics and code navigation
nmap <silent> [c <Plug>(coc-diagnostic-prev)
nmap <silent> ]c <Plug>(coc-diagnostic-next)
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nmap <leader>rn <Plug>(coc-rename)
