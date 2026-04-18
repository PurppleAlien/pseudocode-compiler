%{
   #include<ctype.h>
   #include<stdio.h>

   #define YYSTYPE int
	
   int yylex();
   int yyerror(const char *s);	
   
   /*
  Para compilar y ejecutar
  bison -b calculadora -d calculadora.y
  flex calculadora.l
  cc calculadora.tac.c -ly -lfl -lm
   */   
%}

%start programa

%token NUMERO
%token MAS MENOS POR DIV MOD
%token EOL 

%left MAS MENOS
%left POR DIV MOD


%%
programa:
	programa instruccion EOL
	| /*LAMBDA*/
	;
	
instruccion :
	expresion   { printf (" = %d\n", $1); }
	| /* LAMBDA */
	;
	
expresion : 
	NUMERO
	| expresion MAS expresion        { $$ = $1 + $3; }
	| expresion MENOS expresion   { $$ = $1 - $3; }
	| expresion POR expresion        { $$ = $1 * $3; }
	| expresion MOD expresion        { $$ = $1 % $3; }
	| expresion DIV expresion           { 
											if($3 == 0){
												printf("No se puede dividir entre cero\n");
												return 0;
											}else{
												$$ = $1 / $3;
											}
										}
	| '(' expresion ')'           { $$ = $2; }
	;

%%
#include "lex.yy.c"

int main()
{
	printf("Introduce una operación aritmética: ");
      yyparse();
}

int yyerror(const char *s)
{
	fprintf(stderr, "Error de sintaxis\n", s);
}
