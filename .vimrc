" git commit messages only: wrap at 72, rulers at 51 and 73
" ==============
augroup gitcommit_settings
  autocmd!
  autocmd FileType gitcommit setlocal textwidth=72 colorcolumn=51,73
augroup END

" custom settings
" ===============

" Turn tabs into spaces and set them to be two spaces long
set expandtab
set tabstop=2
set softtabstop=2
set shiftwidth=2
set splitright

" allow the mouse to be used to change cursor position
set mouse=a

" Turn on syntax highlighting
syntax on

" Set the colorscheme
" See more colorschemes by entering command mode via esc then typing
" :colorscheme then pressing space and changing it via tab
colorscheme elflord
