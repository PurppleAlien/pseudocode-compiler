# Analisis Semantico - Tabla de Símbolos

## Descripción

Extiende el compilador de la Práctica 4 con **análisis semántico** mediante una tabla de símbolos. El compilador ahora detecta declaraciones duplicadas de variables y mantiene un registro ordenado de todos los identificadores declarados.

---

## Funcionalidad añadida

- **Tabla de símbolos** basada en lista enlazada
- Inserción ordenada alfabéticamente
- Detección de variables duplicadas en tiempo de compilación
- Impresión de la tabla al finalizar la fase de declaraciones

### Operaciones de la tabla (`tabla_simbolos.c`)

| Función           | Descripción                                      |
|-------------------|--------------------------------------------------|
| `inserta_simbolo` | Inserta un identificador; reporta error si existe |
| `esta_en_tabla`   | Busca un identificador en la tabla               |
| `imprimir_tabla`  | Muestra todos los símbolos registrados           |

---

## Archivos

| Archivo              | Descripción                              |
|----------------------|------------------------------------------|
| `compilador.l`       | Especificación léxica (Flex)             |
| `compilador.y`       | Gramática con acciones semánticas (Bison)|
| `TS.h`               | Declaraciones de la tabla de símbolos    |
| `tabla_simbolos.c`   | Implementación de la tabla de símbolos   |
| `Makefile`           | Automatización de compilación            |
| `fuente.txt`         | Código fuente de prueba                  |
| `Reporte Practica 5.pdf` | Documentación del reporte            |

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
gcc compilador.tab.c lex.yy.c tabla_simbolos.c -o compilador -lfl
./compilador < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
- Estructura de datos: Lista enlazada para la tabla de símbolos
