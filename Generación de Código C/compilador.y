%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>

// Definir YYSTYPE como una unión
typedef union {
    int entero;
    char *identificador;
} YYSTYPE;

#define YYSTYPE_IS_DECLARED 1

extern int yylex();
extern int yyerror(const char *s);
extern FILE *yyin; // Declarar yyin externamente

int ci = 1; // Contador para variables de control en ciclos for
int num_espacios = 0; // Nivel de indentación en el código generado
FILE *output_file; // Archivo para guardar el código generado

void print_indent();
%}

%union {
    int entero;
    char *identificador;
}

%token <entero> ENTERO
%token <identificador> IDENTIFICADOR
%token ITERAR VECES INICIO FIN

%%

programa:
    instrucciones { fprintf(output_file, "\n"); }
;

instrucciones:
    instrucciones instruccion
    | instruccion
;

instruccion:
    ciclo_for
;

ciclo_for:
    ITERAR ENTERO VECES {
        print_indent();
        fprintf(output_file, "int _i%d;\n", ci);
        print_indent();
        fprintf(output_file, "for(_i%d = 1; _i%d <= %d; _i%d++) {\n", ci, ci, $2, ci);
        ci++;
        num_espacios++;
    }
    INICIO
        bloque_instrucciones
    FIN {
        num_espacios--;
        print_indent();
        fprintf(output_file, "}\n");
    }
;

bloque_instrucciones:
    instrucciones
    | /* Puede contener más reglas */
;

%%

void print_indent() {
    for (int i = 0; i < num_espacios; i++) {
        fprintf(output_file, "    ");
    }
}

int main(int argc, char *argv[]) {
    if (argc < 3) {
        fprintf(stderr, "Uso: %s <archivo_fuente> <archivo_salida>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        fprintf(stderr, "Error al abrir el archivo fuente %s\n", argv[1]);
        return 1;
    }

    output_file = fopen(argv[2], "w");
    if (!output_file) {
        fprintf(stderr, "Error al crear el archivo de salida %s\n", argv[2]);
        fclose(yyin);
        return 1;
    }

    yyparse();

    fclose(yyin);
    fclose(output_file);
    return 0;
}

int yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}
