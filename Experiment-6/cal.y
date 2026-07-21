%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%union {
    double dval;
}

%token <dval> NUM
%type <dval> E Statement

%left '+' '-'
%left '*' '/'
%right UMINUS

%%

Statement
    : E '\n' { printf("Answer = %.2f\n", $1); }
    ;

E
    : E '+' E { $$ = $1 + $3; }
    | E '-' E { $$ = $1 - $3; }
    | E '*' E { $$ = $1 * $3; }
    | E '/' E { $$ = $1 / $3; }
    | '(' E ')' { $$ = $2; }
    | '-' E %prec UMINUS { $$ = -$2; }
    | NUM { $$ = $1; }
    ;

%%

int main()
{
    printf("Enter an arithmetic expression:\n");
    yyparse();
    return 0;
}

void yyerror(const char *s)
{
    printf("Invalid Expression\n");
}