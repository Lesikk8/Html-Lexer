#include <cstdio>
extern "C" int yylex();
extern FILE* yyin;

int main() {
    yyin = fopen("test.html", "r");
    if (!yyin) return 1;
    yylex();
    return 0;
}
