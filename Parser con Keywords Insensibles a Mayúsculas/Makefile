# Variable para el nombre del archivo Flex
FLEX_FILE = compilador.l
BISON_FILE = compilador.y
OUTPUT = a.out
SOURCE = fuente.txt

# Regla principal compilar y ejecutar
all: clean compile run

# Regla para compilar el archivo de Flex
compile:
	bison -b compilador -d $(BISON_FILE)
	flex $(FLEX_FILE)
	cc compilador.tab.c -ll -lm

# Regla para ejecutar el programa con el archivo fuente
run:
	./$(OUTPUT) $(SOURCE)


# Limpiar archivos generados
clean:
	rm -f lex.yy.c $(OUTPUT)  compilador.tab.h  compilador.tab.c
	


