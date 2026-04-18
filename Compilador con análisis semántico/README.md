# Compilada del compilador con análisis semántico  — Tabla de Símbolos (versión compilada)

## Descripción

Versión finalizada y compilada del compilador con análisis semántico mediante tabla de símbolos. Equivalente funcional a la Práctica 5 con soporte para palabras clave **insensibles a mayúsculas/minúsculas** en el lexer.

---

## Diferencias respecto a Práctica 5

- El lexer usa patrones regex insensibles a mayúsculas (ej. `[Nn][Oo][Mm][Bb][Rr][Ee]`)
- El repositorio incluye objetos compilados (`.o`) y ejecutables listos para ejecutar
- El campo `yylval.cad` captura el valor semántico de identificadores y números

---

## Archivos

| Archivo               | Descripción                              |
|-----------------------|------------------------------------------|
| `compilador.l`        | Lexer insensible a mayúsculas (Flex)     |
| `compilador.y`        | Gramática con tabla de símbolos (Bison)  |
| `TS.h`                | Cabecera de la tabla de símbolos         |
| `tabla_simbolos.c`    | Implementación de la tabla de símbolos   |
| `compilador.tab.c/h`  | Parser C generado                        |
| `lex.yy.c`            | Lexer C generado                         |
| `compilador`          | Ejecutable listo para usar               |
| `Makefile`            | Automatización de compilación            |
| `Practica 5 (1).odt`  | Documentación del reporte                |

---

## Compilación y uso

```bash
make
./compilador < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
- Estructura de datos: Lista enlazada para la tabla de símbolos
