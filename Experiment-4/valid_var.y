%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
int yyerror(const char *s);
%}

%token ID NUM

%%

stmt
    : variable
      {
          printf("Valid Variable\n");
      }
    ;

variable
    : ID
    ;

%%

int main()
{
    printf("Enter a variable:\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    printf("Invalid Variable\n");
    return 0;
}