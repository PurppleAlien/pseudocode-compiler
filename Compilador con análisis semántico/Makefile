# Variables
CC = gcc
YACC = bison
FLEX = flex
LEX_FILE = compilador.l
YACC_FILE = compilador.y
SOURCE = compilador.tab.c lex.yy.c
OBJ = $(SOURCE:.c=.o)
EXEC = compilador

# Regla para compilar el ejecutable
$(EXEC): $(OBJ)
	$(CC) -o $(EXEC) $(OBJ) -ly -lfl -lm

# Regla para compilar los archivos .c generados por Bison y Flex
compilador.tab.c compilador.tab.h: $(YACC_FILE)
	$(YACC) -d $(YACC_FILE)

lex.yy.c: $(LEX_FILE)
	$(FLEX) $(LEX_FILE)

# Regla para eliminar los archivos intermedios
clean:
	rm -f $(OBJ) $(EXEC) lex.yy.c compilador.tab.c compilador.tab.h

.PHONY: clean

