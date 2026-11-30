if exists('b:current_syntax')
  finish
endif

runtime! syntax/python.vim

" Include Python's top-level groups, not its string and f-string internals.
syntax cluster pymakoPython contains=pythonAsync,pythonAttribute,pythonBoolean,pythonBuiltin,pythonBytes,pythonClassVar,pythonComment,pythonConditional,pythonConstant,pythonDecoratorName,pythonEllipsis,pythonException,pythonExceptions,pythonFString,pythonInclude,pythonNumber,pythonOperator,pythonRawBytes,pythonRawFString,pythonRawString,pythonRepeat,pythonStatement,pythonString

syntax match pymakoComment '^\s*##.*$'
syntax region pymakoComment start='<%doc>' end='</%doc>'

syntax region pymakoControl matchgroup=pymakoDelimiter start='^\s*%\ze%\@!' end='$' oneline contains=@pymakoPython,pymakoEnd
syntax keyword pymakoEnd endif endfor endwhile endtry endwith contained

syntax region pymakoBlock matchgroup=pymakoDelimiter start='<%!\?\ze\a\@!' end='%>' contains=@pymakoPython
syntax region pymakoExpr matchgroup=pymakoDelimiter start='\${' end='}' contains=@pymakoPython,pymakoBrace containedin=pythonString,pythonRawString,pythonFString,pythonRawFString
syntax region pymakoBrace transparent start='{' end='}' contained contains=@pymakoPython,pymakoBrace
syntax region pymakoTag matchgroup=pymakoDelimiter start='<%\%(def\|block\|call\|page\|include\|namespace\|inherit\|text\|filter\)\>' end='/\?>' contains=@pymakoPython,pymakoExpr
syntax match pymakoDelimiter '</%\h\w*>'

highlight default link pymakoComment Comment
highlight default link pymakoDelimiter PreProc
highlight default link pymakoEnd Statement

let b:current_syntax = 'pymako'
