# Analizador sintáctico (Parser)

## Descripción

Analizador sintáctico completo para un lenguaje imperativo de pseudocódigo en español, implementado con **Flex** y **Bison**.

---

## Lenguaje reconocido

El compilador acepta programas con la siguiente estructura:

```
NOMBRE PROGRAMA <identificador>
VARIABLES
  <declaraciones de variables>
INICIO
  <instrucciones>
FIN
```

### Tipos de datos

| Tipo     | Palabra clave |
|----------|---------------|
| Entero   | `ENTERO`      |
| Real     | `REAL`        |
| Carácter | `CARACTER`    |

### Instrucciones soportadas

- `MOSTRAR` — impresión en pantalla
- `LEER` — lectura de teclado
- `ITERAR` — bucle for
- `SI` / `ENTONCES` / `SINO` — condicional if-else

### Operadores

- Aritméticos: `+`, `-`, `*`, `/`, `%`
- Comparación: `<`, `>`, `=`, `!=`

---

## Archivos

| Archivo             | Descripción                            |
|---------------------|----------------------------------------|
| `compilador.l`      | Especificación léxica (Flex)           |
| `compilador.y`      | Gramática y acciones semánticas (Bison)|
| `compilador.tab.c`  | Parser C generado por Bison            |
| `compilador.tab.h`  | Cabecera generada por Bison            |
| `lex.yy.c`          | Lexer C generado por Flex              |
| `Makefile`          | Automatización de compilación          |
| `fuente.txt`        | Código fuente de prueba                |

---

## Compilación y uso

```bash
make
./compilador < fuente.txt
```

O manualmente:

```bash
bison -d compilador.y
flex compilador.l
gcc compilador.tab.c lex.yy.c -o compilador -lfl
./compilador < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
