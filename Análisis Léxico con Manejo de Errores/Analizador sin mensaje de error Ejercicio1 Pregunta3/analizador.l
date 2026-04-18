%{
#include <stdio.h>
%}
%%
[a-zA-Z]+ { 
    if (yytext[0] == 'a' || yytext[0] == 'e' || yytext[0] == 'i' || 
        yytext[0] == 'o' || yytext[0] == 'u' || yytext[0] == 'A' || 
        yytext[0] == 'E' || yytext[0] == 'I' || yytext[0] == 'O' || 
        yytext[0] == 'U') {
        printf("La palabra %s comienza con una vocal\n", yytext);
    } else {
        printf("La palabra %s comienza con una consonante\n", yytext);
    }
}
[ \t\n]+ {/* Ignorar los espacios en blanco, tabuladores y saltos de línea */}
. { printf("Caracter no reconocido: %s\n", yytext); }
%%
int main() {
    yylex();
    return 0;
}

