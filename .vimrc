" Codificacion UTF-8 (no partir multibyte al editar en sesiones ssh con locale
" no-UTF-8)
set encoding=utf-8
set fileencodings=utf-8,latin1

filetype plugin indent on
syntax on

set ttyfast
set showmode
set showcmd
set title
set number
set hidden

" This is what files look like
set ffs=unix,dos,mac

" Update find path to search subdirectories
set path=$PWD/**

" Set history/undo
set undolevels=1000


" Files to ignore
" Temp files
set wildignore+=*.swp,~*
" Archives
set wildignore+=*.zip,*.tar

set t_Co=256
colorscheme slate

" Tab sanity
set expandtab
set tabstop=4
set shiftwidth=4

" Show hidden characters, tabs, trailing whitespace
set list
set listchars=tab:>\ ,trail:.,nbsp:_

" Remap escape
inoremap jk <Esc>
