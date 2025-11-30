%{
#include <stdio.h>
#include "tokens.h"
%}

%option noyywrap

%%

[ \t\n\r]+              { /* пропускаємо порожні символи */ }

"<!DOCTYPE"[^>]*">"      { printf("%d %s\n", DOCTYPE_TOK, yytext); }

"<!--"                   { printf("%d %s\n", COMMENT_START_TOK, yytext); }
"-->"                    { printf("%d %s\n", COMMENT_END_TOK, yytext); }

"</"[a-zA-Z0-9]+">"      { printf("%d %s\n", CLOSE_TAG_TOK, yytext); }
"<"[a-zA-Z0-9]+">"       { printf("%d %s\n", TAG_TOK, yytext); }

\"[^"]*\"                { printf("%d %s\n", STRING_TOK, yytext); }

[a-zA-Z0-9]+             { printf("%d %s\n", WORD_TOK, yytext); }

[><=/]                   { printf("%d %s\n", SYMBOL_TOK, yytext); }

.                        { printf("%d %s\n", CHAR_TOK, yytext); }

%%

