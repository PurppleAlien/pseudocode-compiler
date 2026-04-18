%{
	#include <ctype.h>
	#include <stdio.h>
	#include <math.h>
	#include <stdlib.h>
	#include <string.h>
	#include "TS.h"

	int yylex();
	int yyerror(const char *s);
%}

%union {
	char caracter;
	int entero;
	float flotante;
	char *cad;
}

%error-verbose

%start program

%token NOMBRE PROGRAMA IDENTIFICADOR PUNTOYCOMA COMA PUNTO
%token PAR_A PAR_C
%token T_ENTERO T_FLOTANTE T_CARACTER
%token VARIABLES INICIO FIN ENTERO
%token MOSTRAR LEER ITERAR VECES
%token SI ENTONCES SINO DDPUNTO 
%token CADENA NUMERO
%token ASIGNACION
%token IGUALDAD DIFERENCIA 
%token MENORQ MAYORQ
%token MAS MENOS
%token POR DIV MOD

%% 

program:
    NOMBRE PROGRAMA IDENTIFICADOR PUNTOYCOMA      {  printf("\nCabecera del programa bien escrita"); }
    bloque_variables									
    INICIO
    bloque_instrucciones                                                          
    FIN PUNTO
    ;

bloque_variables:
     | VARIABLES 
	declaraciones_variables                                  { printf("\nVariables bien declaradas");  imprimir_tabla(ts);  }
     ;
     
declaraciones_variables:
	declaracion_variable
	| declaracion_variable declaraciones_variables
	;
     
declaracion_variable:
	lista_variables DDPUNTO tipo_dato PUNTOYCOMA
	;
	
tipo_dato:
	T_ENTERO | T_FLOTANTE | T_CARACTER
	;

lista_variables:
	   IDENTIFICADOR                                   {  				
											if(esta_en_tabla(ts, $<cad>1))
											yyerror("Variable duplicada");
											else
											ts = inserta_simbolo(ts, $<cad>1);  
											  }
	|   IDENTIFICADOR COMA lista_variables           { 
											if(esta_en_tabla(ts, $<cad>1))

										yyerror("Variable duplicada");
										else
										ts = inserta_simbolo(ts, $<cad>1); 
										}
;

bloque_instrucciones: lista_instrucciones ;
lista_instrucciones: instruccion PUNTOYCOMA | instruccion PUNTOYCOMA lista_instrucciones ;
instruccion: MOSTRAR expresion | LEER lista_variables | iteracion | asignacion ;
iteracion: ITERAR NUMERO VECES ENTONCES lista_instrucciones 
;
asignacion: IDENTIFICADOR ASIGNACION expresion ;

expresion: TERMINAL| VARIABLE ;
TERMINAL: NUMERO | CADENA;
VARIABLE: IDENTIFICADOR ;
%%

int main(){
    printf("\n\n------Analizador Sintáctico------\n");
    yyparse();
    return 0;
}

int yyerror(const char *s){
    printf("\nError: %s", s);
    return 0;
}

