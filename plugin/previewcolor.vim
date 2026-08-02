" Vim global plugin for viewing color code
" Author: 梦石 <mengshitia@gmail.com>
" License: Vim License
" Last Change: 2026-08-02
" =============================
" Usage: :PreviewColor / :NoPreviewColor

" load once
if exists("g:loaded_previewcolor")
    finish
endif
let g:loaded_previewcolor = 1

" XXX 问题：只匹配 #rrggbb 模式
"           前景色如果太接近背景色会看不清

" highlight group name prefix
let s:group_prefix = 'PreviewColorGroup_'

" create/modify highlight group
function s:AddToHiGroups(color_text)
    let l:safe_name = substitute(a:color_text, '\X', '', '')
    let l:group_name = $"{s:group_prefix}{l:safe_name}"
    if !exists("w:hi_groups")
        " tracking highlight groups
        let w:hi_groups = {}
    endif
    if !has_key(w:hi_groups, l:group_name)
        let l:err = hlset([{'name': l:group_name, 'guifg': a:color_text}])
        if l:err == 0
            let w:hi_groups[l:group_name] = 1
        else
            echoerr $"Fail to create highlight group: {l:group_name}"
        endif
    endif
endfunction

" clear highlight groups
function s:ClearHiGroups()
    if empty(w:hi_groups)
        return
    endif
    for group_name in keys(w:hi_groups)
        let l:err = hlset([{'name': l:group_name, 'cleared': v:true}])
        if l:err == 0
            call remove(w:hi_groups, l:group_name)
        else
            echoerr $"Fail to clear highlight group: {l:group_name}"
        endif
    endfor
endfunction

" use matchadd() to set highlight for current buffer
function s:AddMatch(color_text)
    let l:safe_name = substitute(a:color_text, '\X', '', '')
    let l:group_name = $"{s:group_prefix}{l:safe_name}"
    if !exists("b:matches")
        " per-buffer matches
        let b:matches = {}
    endif
    if !has_key(b:matches, l:group_name)
        let l:match_id = matchadd(l:group_name, a:color_text)
        let b:matches[l:group_name] = l:match_id
    endif
endfunction

" use matchdelete() to remove highlight for current buffer
function s:ClearMatches()
    for group_name in keys(b:matches)
        call matchdelete(b:matches[l:group_name])
        call remove(b:matches, l:group_name)
    endfor
endfunction

function s:PreviewColor()
    echomsg 'PreviewColor: on'
    let l:match_items = matchbufline('%', '#\(\x\{6}\)\>', 1, '$')
    " match item: { lnum, byteidx, text }
    for match_item in l:match_items
        let l:color_text = l:match_item.text
        call s:AddToHiGroups(l:color_text)
        call s:AddMatch(l:color_text)
    endfor
endfunction

function s:NoPreviewColor()
    echomsg 'PreviewColor: off'
    call s:ClearMatches()
endfunction

" add user commands to toggle preview
if !exists(":PreviewColor")
    command PreviewColor call s:PreviewColor()
endif

if !exists(":NoPreviewColor")
    command NoPreviewColor call s:NoPreviewColor()
endif
