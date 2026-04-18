%{
	#include <ctype.h>
	#include <stdio.h>
	#include <math.h>
	#include <stdlib.h>
	#include <string.h>
	

	int yylex();
	int yyerror(const char *s);
%}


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
	 declaraciones_variables                                  { printf("\nVariables bien declaradas");   }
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
	    IDENTIFICADOR
	|   IDENTIFICADOR COMA lista_variables
	;


bloque_instrucciones:
	instruccion PUNTOYCOMA
	| instruccion PUNTOYCOMA bloque_instrucciones
	;

instruccion:
		MOSTRAR PAR_A lista_elementos PAR_C 
	|     LEER PAR_A IDENTIFICADOR PAR_C
	|	ciclo_for
	|	condicional
	|	asignar
	;
	  

lista_elementos:
    elemento
    | lista_elementos COMA elemento
    ;	  
    
    
elemento:
		CADENA | IDENTIFICADOR
	;
	  
ciclo_for:
     ITERAR ENTERO VECES
     INICIO
		bloque_instrucciones
     FIN
     ;
     

condicional:    
			SI exp_booleana ENTONCES
			INICIO
				bloque_instrucciones
			FIN
	|   		SI exp_booleana ENTONCES
			INICIO
				bloque_instrucciones
			FIN
			SINO
			INICIO
				bloque_instrucciones
			FIN
     ;

    
asignar: 
		IDENTIFICADOR ASIGNACION ENTERO
	|    IDENTIFICADOR ASIGNACION IDENTIFICADOR
	;
    
exp_booleana: 
	 IDENTIFICADOR MENORQ IDENTIFICADOR
    |  IDENTIFICADOR MAYORQ IDENTIFICADOR
    |   IDENTIFICADOR DIFERENCIA IDENTIFICADOR
    |  IDENTIFICADOR IGUALDAD IDENTIFICADOR
    ;

	  
%%

#include "lex.yy.c"

int main(int argc, char **argv) {
	++argv, --argc;
	if(argc > 0)
		yyin = fopen(argv[0], "r");
	else
		yyin = stdin;	
	yyparse();
	return 0;
}

int yyerror(const char *s){
	fprintf(stderr, "\nError, linea: %d, %s\n", yylineno-1, s);
}




















































































