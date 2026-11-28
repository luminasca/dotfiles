call plug#begin('~/.vim/plugged')

" Appearance
Plug 'nordtheme/vim', { 'as': 'nord' }
Plug 'Yggdroot/indentLine'

" Editor
Plug 'cohama/lexima.vim'

" goda
Plug 'Shougo/goda.vim'
Plug 'Shougo/goda-cmp.vim'
Plug 'Shougo/goda-cmp-ui-native.vim'
Plug 'Shougo/goda-cmp-ui-pum.vim'
Plug 'Shougo/pum.vim'

" 診断
Plug 'dense-analysis/ale'

" Debugger
Plug 'puremourning/vimspector'

" Statusline
Plug 'itchyny/lightline.vim'

call plug#end()
