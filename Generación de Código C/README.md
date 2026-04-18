# Generación de Código

## Descripción

Extiende el compilador con una fase de **generación de código**: tras analizar léxica y sintácticamente el programa fuente, emite código C equivalente con formato e indentación correctos.

---

## Funcionalidad

El compilador toma un programa en el lenguaje imperativo en español y genera código C válido:

- Declaraciones de variables → tipos C (`int`, `float`, `char`)
- `MOSTRAR` → `printf`
- `LEER` → `scanf`
- `ITERAR` → bucle `for`
- `SI` / `ENTONCES` / `SINO` → `if` / `else`

La indentación del código generado se controla mediante un contador interno.

---

## Archivos

| Archivo                 | Descripción                              |
|-------------------------|------------------------------------------|
| `compilador.l`          | Especificación léxica (Flex)             |
| `compilador.y`          | Gramática con acciones de generación de código (Bison) |
| `TS.h`                  | Cabecera de la tabla de símbolos         |
| `compilador.tab.c`      | Parser C generado por Bison              |
| `compilador.tab.h`      | Cabecera generada por Bison              |
| `Makefile`              | Automatización de compilación            |
| `fuente.txt`            | Código fuente de prueba                  |
| `Reporte Practica 6.pdf`| Documentación del reporte               |

---

## Compilación y uso

```bash
make
./compilador < fuente.txt
```

La salida es código C impreso en `stdout`. Para guardarlo en un archivo:

```bash
./compilador < fuente.txt > salida.c
gcc salida.c -o programa
./programa
```

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
- Código objetivo generado: C
