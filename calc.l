%{
#include "calc.tab.h" 
#include <stdlib.h>
%}
%%
[ \t\n]+              { /* skip whitespace */ }

#[^\n]*               {/* single-line comments */}

[0-9]+\.[0-9]+        { 
			/* floating-point numbers */
			yylval.fval = atof(yytext); return FNUM; }

[0-9]+                { yylval.ival = atoi(yytext); return NUM; }
"+"                   { return PLUS; }
"-"                   { return MINUS; }
"*"                   { return TIMES; }
"/"                   { return DIVIDE; }
"("                   { return LPAREN; }
")"                   { return RPAREN; }
.                     { fprintf(stderr, "Unknown character: %s\n", yytext); }
%%
int yywrap(void) { return 1; }
