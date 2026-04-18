%{
#include <stdio.h>
%}
%%
[^aeiouAEIOU][a-z]* { printf("La palabra %s comienza con una consonante\n", yytext); return 0; }
[aeiouAEIOU][a-z]* { printf("La palabra %s comienza con una vocal\n", yytext); return 0; }
[ \t\n] {/*Ignorar los espacios en blanco, tabuladores y saltos de línea*/ }
. { printf("Caracter no reconocido: %s\n", yytext); }
%%
int main() {
    yylex();
    return 0;
}


