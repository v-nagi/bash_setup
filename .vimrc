set nocompatible
syntax on
filetype plugin indent on
set autochdir
set wildmenu
set wildmode=longest:full,full
set number
set relativenumber
set nowrap
set mouse=a
set nohlsearch
set autoindent
set smartindent
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
let mapleader = " "
nnoremap <leader>wq :wq<CR>
nnoremap <leader>q  :q<CR>
inoremap jj <Esc>

augroup python_settings
    autocmd!
    autocmd FileType python setlocal tabstop=4 shiftwidth=4 softtabstop=4 expandtab
augroup END

augroup web_settings
    autocmd!
    autocmd FileType html,css,javascript setlocal tabstop=2 shiftwidth=2 softtabstop=2 expandtab
augroup END

augroup json_settings
    autocmd!
    autocmd FileType json setlocal tabstop=2 shiftwidth=2 softtabstop=2 expandtab
augroup END

function! ClipboardAvailable()
    return executable('wl-copy') && executable('wl-paste')
endfunction

function! ClipboardCopy(reg, type, lines)
    let cmd = 'wl-copy'

    if a:reg == '*'
        let cmd .= ' -p'
    endif

    silent call system(cmd, a:lines)
endfunction

function! ClipboardPaste(reg)
    let cmd = 'wl-paste --no-newline'

    if a:reg == '*'
        let cmd .= ' -p'
    endif

    return ['', systemlist(cmd)]
endfunction

let v:clipproviders['wl_clipboard'] = {
    \ 'available': function('ClipboardAvailable'),
    \ 'copy': {
    \     '+': function('ClipboardCopy'),
    \     '*': function('ClipboardCopy')
    \ },
    \ 'paste': {
    \     '+': function('ClipboardPaste'),
    \     '*': function('ClipboardPaste')
    \ }
    \ }

set clipmethod=wl_clipboard
set clipboard=unnamedplus
