%{
#include "valid_var.tab.h"
#include <stdio.h>
%}

%%

[a-zA-Z_][a-zA-Z0-9_]*     { return ID; }
[0-9]+                     { return NUM; }
[ \t\n]                    { /* Ignore whitespace */ }
.                           { return yytext[0]; }

%%

int yywrap()
{
    return 1;
}