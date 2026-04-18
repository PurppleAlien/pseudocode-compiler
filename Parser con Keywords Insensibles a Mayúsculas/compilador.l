%{
    #include "compilador.tab.h"
    int yylineno;
%}

%%

[Nn][Oo][Mm][Bb][Rr][Ee]              { return NOMBRE; }
[Pp][Rr][Oo][Gg][Rr][Aa][Mm][Aa]      { return PROGRAMA; }
[Vv][Aa][Rr][Ii][Aa][Bb][Ll][Ee][Ss]  { return VARIABLES; }
[Ii][Nn][Ii][Cc][Ii][Oo]              { return INICIO; }
[Ff][Ii][Nn]                          { return FIN; }
[Mm][Oo][Ss][Tt][Rr][Aa][Rr]          { return MOSTRAR; }
[Ll][Ee][Ee][Rr]                      { return LEER; }
[Ii][Tt][Ee][Rr][Aa][Rr]              { return ITERAR; }
[Vv][Ee][Cc][Ee][Ss]                  { return VECES; }
[Ss][Ii]                              { return SI; }
[Ee][Nn][Tt][Oo][Nn][Cc][Ee][Ss]      { return ENTONCES; }

::                                    { return DDPUNTO; }
;                                     { return PUNTOYCOMA; }
,                                     { return COMA; }
\.                                    { return PUNTO; }
\(                                    { return PAR_A; }
\)                                    { return PAR_C; }
\"[^\"]*\"                            { yylval.string = strdup(yytext); return CADENA; }
[A-Za-z_][A-Za-z0-9_]*                { yylval.string = strdup(yytext); return IDENTIFICADOR; }
[0-9]+                                { yylval.val = atoi(yytext); return NUMERO; }
"=="                                  { return IGUALDAD; }
"!="                                  { return DIFERENCIA; }
"<"                                   { return MENORQ; }
">"                                   { return MAYORQ; }
"+"                                   { return MAS; }
"-"                                   { return MENOS; }
"*"                                   { return POR; }
"/"                                   { return DIV; }
"%"                                   { return MOD; }
"="                                   { return ASIGNACION; }

[ \t\n]+                              { /* Ignorar espacios, tabulaciones y saltos de línea */ }

.                                     { printf("Error inesperado: %s en la línea %d\n", yytext, yylineno); return 0; }

%%

int yywrap() {
    return 1;
}
