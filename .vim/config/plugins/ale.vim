" LSPの二重起動を防止
let g:ale_disable_lsp = 1

" 自動補完はgoda-cmpに任せる
let g:ale_completion_enabled = 0

" 指定したリンターだけを使用
let g:ale_linters_explicit = 1

" 使用するリンター
let g:ale_linters = {
    \ 'python': ['ruff'],
    \ 'go': ['govet'],
    \ }

" 診断表示
let g:ale_set_signs = 1
let g:ale_virtualtext_cursor = 1
let g:ale_lint_on_text_changed = 'always'
let g:ale_lint_delay = 500
