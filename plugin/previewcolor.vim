" Vim global plugin for viewing color code
" Author: 梦石 <mengshitia@gmail.com>
" License: Vim License
" Last Change: 2026-07-30

" conditional loading:
if exists("g:loaded_previewcolor")
    finish
endif
let g:loaded_previewcolor = 1

" XXX 问题：重复性地设置、清除高亮组
"           没有高亮数量上限
"           只匹配 #rrggbb 模式
"           前景色如果太接近背景色会看不清
" 先这么用着吧
let w:match_ids = []
let w:hl_groups = []

function s:PreviewColor()
    echomsg 'PreviewColor: on'
    let s:matches = matchbufline('%', '#\x\{6}', 1, '$')
    " match item: { lnum, byteidx, text }
    for item in s:matches
        let s:pattern = item.text
        let s:group_name = 'pc' .. item.text[1:]
        execute 'highlight' s:group_name 'guifg=' .. s:pattern
        let s:match_id = matchadd(s:group_name, s:pattern)
        call add(w:match_ids, s:match_id)
        call add(w:hl_groups, s:group_name)
    endfor
endfunction

function s:NoPreviewColor()
    echomsg 'PreviewColor: off'
    for id in w:match_ids
        try
            call matchdelete(id)
        catch
            /E803:/
            " match id not found, ignore
        endtry
    endfor
    let w:match_ids = []
    for group in w:hl_groups
        execute 'highlight clear' group
    endfor
    let w:hl_groups = []
endfunction

" add user commands to toggle preview
if !exists(":PreviewColor")
    command PreviewColor call s:PreviewColor()
endif

if !exists(":NoPreviewColor")
    command NoPreviewColor call s:NoPreviewColor()
endif
