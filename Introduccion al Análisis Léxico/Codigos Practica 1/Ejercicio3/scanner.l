%{
#include <stdio.h>
#include <string.h>

void print_token(const char* token_type, const char* token_text) {
    printf("%s: %s\n", token_type, token_text);
}
%}

%option noyywrap

%%
"function"       { print_token("Palabra reservada", yytext); }
"if"             { print_token("Palabra reservada", yytext); }
"return"         { print_token("Palabra reservada", yytext); }

[_a-zA-Z][_a-zA-Z0-9]*   { print_token("Identificador", yytext); }
[0-9]+                   { print_token("Identificador", yytext); }

"("             { print_token("Operador", yytext); }
")"             { print_token("Operador", yytext); }
"{"             { print_token("Operador", yytext); }
"}"             { print_token("Operador", yytext); }
"=="            { print_token("Operador", yytext); }
";"             { print_token("Operador", yytext); }
"="             { print_token("Operador", yytext); }
"+"             { print_token("Operador", yytext); }
"*"             { print_token("Operador", yytext); }

\"(\\.|[^\"])*\"     { print_token("Cadena de texto", yytext); }

[ \t\n]+        ;  // Ignorar espacios en blanco
.               ;  // Ignorar cualquier otro carácter

%%

int main(int argc, char** argv) {
    if (argc > 1) {
        FILE* file = fopen(argv[1], "r");
        if (!file) {
            perror("Error al abrir el archivo");
            return 1;
        }
        yyin = file;
        yylex();
        fclose(file);
    } else {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
    }
    return 0;
}

