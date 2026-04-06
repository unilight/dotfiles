set nocompatible              " be iMproved, required
filetype plugin indent on     " required

" ========================================
" Plugins (vim-plug)
" ========================================
call plug#begin('~/.vim/plugged')
" Theme
Plug 'tomasr/molokai'
call plug#end()

" ========================================
" General Settings
" ========================================
let mapleader = " "

" Clipboard mapping for smooth OS interactions (works well over SSH)
set clipboard=unnamedplus,unnamed

set backspace=indent,eol,start " allow backspacing over everything in insert mode
set autoindent                 " always set autoindenting on
set showmatch
set nu                         " line numbers
set hlsearch                   " highlight search terms
set incsearch                  " show search matches as you type
set cursorline
set mouse=a                    " enable mouse support

" Indentation settings
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab                  " use spaces instead of tabs

" Clear search highlighting with <Space>
nnoremap <silent> <Space> :nohlsearch<Bar>:echo<CR>

" Visuals and Colors
syntax on
set t_Co=256
set laststatus=2               " always show status bar
set showtabline=2              " always show tab bar

" Set colorscheme (fails gracefully if plugin isn't installed yet)
try
    colorscheme molokai
catch
    colorscheme desert
endtry

" Encoding
set encoding=utf-8
set fileencodings=ucs-bom,utf-8,sjis,big5,gbk

" ========================================
" Tab Key Bindings
" ========================================
map  <C-c> :tabnew<CR>
imap <C-c> <ESC>:tabnew<CR>
map  <C-k> :tabclose<CR>
map  <C-p> :tabprev<CR>
imap <C-p> <ESC>:tabprev<CR>
map  <C-n> :tabnext<CR>

map <F4> :set invcursorline<CR>

" Switch to specific tabs
map g1 :tabn 1<CR>
map g2 :tabn 2<CR>
map g3 :tabn 3<CR>
map g4 :tabn 4<CR>
map g5 :tabn 5<CR>
map g6 :tabn 6<CR>
map g7 :tabn 7<CR>
map g8 :tabn 8<CR>
map g9 :tabn 9<CR>
map g0 :tabn 10<CR>
map gc :tabnew<CR>
map gn :tabn<CR>
map gp :tabp<CR>

" Tabline styling
highlight TabLineSel term=bold,underline cterm=bold,underline ctermfg=7 ctermbg=0
highlight TabLine    term=bold cterm=bold
highlight clear TabLineFill

" ========================================
" Copy/Paste fixes (if unnamedplus isn't enough)
" ========================================
" CTRL-C and CTRL-Insert are Copy
vnoremap <C-C> "+y
vnoremap <C-Insert> "+y

" Crontabs must be edited in place
au BufRead /tmp/crontab* :set backupcopy=yes