" An easy way to reload a plugin
" Author: 梦石 <mengshitia@gmail.com>
" License: Vim License
" Last Change: 2026-07-31
" =============================
" Usage: :ReloadPlugin plugin/xxx.vim

" load once
if exists("g:loaded_reloadplugin")
    finish
endif
let g:loaded_reloadplugin = 1

function s:ReloadPlugin(file_path)
    let l:name = substitute(a:file_path, 'plugin\/\(\w\+\)\.vim', '\1', '')
    try
        execute $"unlet g:loaded_{l:name} | runtime! plugin/{l:name}.vim"
        echomsg $"{a:file_path} has been reloaded"
    catch
        echoerr $"Fail to reload {a:file_path}"
    endtry
endfunction

" add user command
if !exists(":ReloadPlugin")
    command -nargs=1 -complete=runtime ReloadPlugin call s:ReloadPlugin(<f-args>)
endif
