" Ensure that we are in modern vim mode, not backwards-compatible vi mode
set nocompatible
set backspace=indent,eol,start

" Helpful information: cursor position in bottom right, line numbers on
" left
set ruler
set number

set tabstop=4
set softtabstop=0 expandtab
set shiftwidth=4
"Enable filetype detection and syntax hilighting
syntax on
filetype on
filetype indent on
filetype plugin on

" Nix use 2 tab
autocmd FileType nix set tabstop=2
autocmd FileType nix set shiftwidth=2

" Indent as intelligently as vim knows how
set smartindent

" Show multicharacter commands as they are being typed
set showcmd

" --- P4 change description editing -------------------------------------------
" Detect P4 change forms by their first-line header.
" Tab inserts a literal tab in column 1 and spaces elsewhere.
" Enter preserves the leading tab. Other buffers keep their normal settings.
function! s:P4ChangeIndent() abort
  if getline(1) !=# '# A Perforce Change Specification.'
    return
  endif
  setlocal expandtab autoindent copyindent nosmartindent nocindent indentexpr= softtabstop=0
  inoremap <buffer><expr> <Tab> col('.') == 1 ? "\<C-V>\<Tab>" : "\<Tab>"
endfunction

augroup p4_change_indent
  autocmd!
  autocmd BufReadPost * call <SID>P4ChangeIndent()
augroup END
" --- End P4 change description editing ---------------------------------------
