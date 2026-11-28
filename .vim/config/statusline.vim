set laststatus=2
set noshowmode

function! StatusMode() abort
    let l:modes = {
        \ 'n': 'NORMAL',
        \ 'i': 'INSERT',
        \ 'v': 'VISUAL',
        \ 'V': 'V-LINE',
        \ "\<C-v>": 'V-BLOCK',
        \ 'R': 'REPLACE',
        \ 'c': 'COMMAND',
        \ 't': 'TERMINAL'
        \ }

    return get(l:modes, mode(), mode())
endfunction

set statusline=
set statusline+=%#StatusMode#
set statusline+=\ %{StatusMode()}\ 
set statusline+=%#StatusLine#
set statusline+=\ %t
set statusline+=\ %m%r
set statusline+=%=
set statusline+=\ %y
set statusline+=\ %{&fileencoding==''?&encoding:&fileencoding}
set statusline+=\ %{&fileformat}
set statusline+=\ %l:%c
set statusline+=\ %p%%\ 

highlight StatusMode guifg=#2E3440 guibg=#88C0D0 gui=bold
highlight StatusLine guifg=#D8DEE9 guibg=#3B4252 gui=NONE
highlight StatusLineNC guifg=#616E88 guibg=#3B4252 gui=NONE
