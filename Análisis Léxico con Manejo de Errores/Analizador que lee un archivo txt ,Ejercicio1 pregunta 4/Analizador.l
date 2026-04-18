%{
#include <stdio.h>
#include <string.h>

// Variables globales para contar palabras
int vocales = 0;
int consonantes = 0;
int otros = 0;

// Función para procesar el archivo
void contar_palabras(char *archivo);
%}

%option noyywrap

%%
[aAeEiIoOuU][a-zA-Z]*  { vocales++; }
[b-df-hj-np-tv-zB-DF-HJ-NP-TV-Z][a-zA-Z]* { consonantes++; }
[^a-zA-Z \t\n]+ { otros++; }
[ \t\n]+ { /* Ignorar espacios, tabuladores y saltos de línea */ }
. { /* Ignorar cualquier otro carácter */ }
%%

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Uso: %s <archivo>\n", argv[0]);
        return 1;
    }
    contar_palabras(argv[1]);
    printf("%d palabras comienzan con vocal\n", vocales);
    printf("%d palabras comienzan con consonante\n", consonantes);
    printf("%d palabras no comienzan ni con vocal ni con consonante\n", otros);
    return 0;
}

void contar_palabras(char *archivo) {
    FILE *f = fopen(archivo, "r");
    if (!f) {
        perror("Error al abrir el archivo");
        return;
    }
    yyin = f;
    yylex();
    fclose(f);
}

