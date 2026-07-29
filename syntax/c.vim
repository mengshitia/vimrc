" Vim syntax file
" Language: C

" match all functions
syntax match    cFunction   "\<[a-zA-Z_][a-zA-Z_0-9]*\>[^()]*)("me=e-2
syntax match    cFunction   "\<[a-zA-Z_][a-zA-Z_0-9]*\>\s*("me=e-1
highlight link cFunction Function

" member access operator
syntax match    cMemberAccessOperator   "->"
highlight link cMemberAccessOperator Operator

" 个人习惯，定义的常量用全大写表示
syntax match    myCConstant  "\<[A-Z_][A-Z_0-9]*\>"
highlight link myCConstant Bold
