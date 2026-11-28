" LSP・自動補完を無効化
let g:ale_disable_lsp = 1
let g:ale_completion_enabled = 0

" 使用するリンターを限定
let g:ale_linters_explicit = 1
let g:ale_linters = {
    \ 'python': ['ruff'],
    \ 'go': ['govet'],
    \ }

" 診断の表示設定
let g:ale_set_signs = 1
let g:ale_set_highlights = 1
let g:ale_virtualtext_cursor = 1

" リアルタイム診断
let g:ale_lint_on_text_changed = 'always'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_on_save = 1
let g:ale_lint_delay = 500

" 診断箇所への移動
nmap [d <Plug>(ale_previous_wrap)
nmap ]d <Plug>(ale_next_wrap)
