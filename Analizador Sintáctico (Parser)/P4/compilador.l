%{
#include "compilador.tab.h"
%}

%%
"nombre"          return NOMBRE;
"programa"        return PROGRAMA;
"variables"       return VARIABLES;
"inicio"          return INICIO;
"fin"             return FIN;
"entero"          return T_ENTERO;
"flotante"        return T_FLOTANTE;
"caracter"        return T_CARACTER;
"booleano"        return T_BOOLEANO;
"mostrar"         return MOSTRAR;
"leer"            return LEER;
"iterar"          return ITERAR;
"veces"           return VECES;
"si"              return SI;
"entonces"        return ENTONCES;
"sino"            return SINO;
"mientras"        return MIENTRAS;
":"               return DDPUNTO;
";"               return PUNTOYCOMA;
","               return COMA;
"."               return PUNTO;
"("               return PAR_A;
")"               return PAR_C;
"="               return ASIGNACION;
"=="              return IGUALDAD;
"!="              return DIFERENCIA;
"<"               return MENORQ;
">"               return MAYORQ;
"+"               return MAS;
"-"               return MENOS;
"*"               return POR;
"/"               return DIV;
"%"               return MOD;
[0-9]+            return NUMERO;
\"[^\"]*\"        return CADENA;
[a-zA-Z_][a-zA-Z0-9_]*  return IDENTIFICADOR;
[ \t\n]+          /* Ignorar espacios y saltos de línea */;
.                 { printf("Caracter inesperado: %c\n", yytext[0]); }
%%
