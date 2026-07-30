" Vim syntax file
" Language: C

" highlight all functions
syntax match    cFunction   "\<\h\w*\>[^()]*)("me=e-2
syntax match    cFunction   "\<\h\w*\>\s*("me=e-1
highlight link cFunction Function

" highlight some macros
syntax keyword  cMacro  assert assert_perror
highlight link cMacro Macro

" member access operator
syntax match    cMemberAccessOperator   "->"
highlight link cMemberAccessOperator Operator

" 个人习惯，定义的常量用全大写表示
syntax match    myCConstant  "\<[A-Z_][A-Z_0-9]*\>"
highlight link myCConstant Bold
