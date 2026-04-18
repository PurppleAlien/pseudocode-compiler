# Calculadora-Parser

## Descripción

Parser para expresiones aritméticas implementado con **Flex** y **Bison**. Sirve como introducción al análisis sintáctico antes de implementar un lenguaje completo.

---

## Funcionalidad

Reconoce y valida expresiones aritméticas con:

- Operadores: `+`, `-`, `*`, `/`
- Paréntesis para agrupación
- Números enteros y reales

---

## Archivos

| Archivo               | Descripción                       |
|-----------------------|-----------------------------------|
| `calculadora.l`       | Especificación léxica (Flex)      |
| `calculadora.y`       | Gramática de expresiones (Bison)  |
| `calculadora.tab.c`   | Parser C generado por Bison       |
| `calculadora.tab.h`   | Cabecera generada por Bison       |
| `lex.yy.c`            | Lexer C generado por Flex         |
| `a.out`               | Ejecutable compilado              |

---

## Compilación y uso

```bash
cd CALCULADORA
bison -d calculadora.y
flex calculadora.l
gcc calculadora.tab.c lex.yy.c -o calculadora -lfl
./calculadora
```

Ingresa una expresión aritmética y presiona Enter.

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
