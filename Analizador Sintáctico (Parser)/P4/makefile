# Variables
FLEX_FILE = compilador.l
BISON_FILE = compilador.y
OUTPUT = a.out
SOURCE = fuente.txt

# Reglas
all: clean compile run

compile:
	bison -d $(BISON_FILE)
	flex $(FLEX_FILE)
	cc -o $(OUTPUT) compilador.tab.c lex.yy.c -lfl

run:
	./$(OUTPUT) $(SOURCE)

clean:
	rm -f lex.yy.c compilador.tab.c compilador.tab.h $(OUTPUT)

