set autoindent
set backspace=indent,eol,start  " allow backspacing over indent, eol and start
set cursorcolumn                " highlight current column
set cursorline                  " highlight current line
set delcombine                  " delete combining characters like Unicode
set encoding=utf-8
set expandtab                   " insert space instead of tab
set fileformats=unix,dos,mac    " <EOL> formats
set hlsearch                    " highlight search mode
set ignorecase                  " ignore case
set incsearch                   " increasing search mode
set laststatus=2                " always show the status line
set nocompatible                " no Vi-compatible
set number                      " show line number
set ruler                       " show line and column number of the cursor
set scrolloff=3                 " keep lines visible before the cursor
set shiftwidth=4                " tab displays as 4 spaces
set smartcase                   " override 'ignorecase'
set smartindent                 " smart auto indent on new lines
set softtabstop=4               " move the cursor only
set visualbell t_vb=            " no beep or flash
set wildmenu                    " command-line completion menu

filetype plugin indent on       " plugin, indent and type detection

syntax enable                   " keep most of the current color settings

packadd comment                 " load comment plugin, see :h comment.txt

colorscheme habamax

" map Shift+Ctrl+V as middle click in Insert mode
if has("clipboard")
    imap <S-C-V> <MiddleMouse>
endif

function RemoveTrailingSpace()
    let save_cursor = getcurpos()   " save cursor position
    %substitute/\s*$//              " remove all trailing spaces
    let @/ = ""                     " clear search pattern
    call setpos('.', save_cursor)   " restore cursor position
endfunction

" remove trailing space before write to files
autocmd BufWritePre *.c,*.cpp,*.h,*.py call RemoveTrailingSpace()

" fcitx5
let fcitx5_state = system('fcitx5-remote')
" inactivate input method
autocmd InsertLeave * :silent let fcitx5_state=system('fcitx5-remote')[0] | silent call system('fcitx5-remote -c')
" restore input method
autocmd InsertEnter * :silent if fcitx5_state == 2 | call system('fcitx5-remote -o') | endif

" special options for gui feature
if has("gui_running")
    set guifont=Monospace\ 16     " set font for gui
    set guioptions-=T             " no toolbar
    set mousemodel=popup          " popup menu with right click

    colorscheme catppuccin
endif
