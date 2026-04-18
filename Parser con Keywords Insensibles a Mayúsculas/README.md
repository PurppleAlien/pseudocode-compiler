# Parser con Keywords Insensibles a Mayúsculas

## Descripción

Parser para el lenguaje imperativo en español con soporte para palabras clave **insensibles a mayúsculas/minúsculas**, implementado con Flex y Bison.

---

## Característica principal

Las palabras clave se reconocen sin importar si están escritas en mayúsculas, minúsculas o combinación de ambas. Por ejemplo, `NOMBRE`, `nombre` y `Nombre` son equivalentes.

El lexer logra esto con patrones carácter por carácter:

```
[Nn][Oo][Mm][Bb][Rr][Ee]   → token NOMBRE
[Pp][Rr][Oo][Gg][Rr][Aa][Mm][Aa]  → token PROGRAMA
```

El valor semántico de identificadores y números se captura en `yylval`.

---

## Archivos

| Archivo            | Descripción                          |
|--------------------|--------------------------------------|
| `compilador.l`     | Lexer insensible a mayúsculas (Flex) |
| `compilador.y`     | Gramática del lenguaje (Bison)       |
| `compilador.tab.c` | Parser C generado                    |
| `compilador.tab.h` | Cabecera generada                    |
| `lex.yy.c`         | Lexer C generado                     |
| `Makefile`         | Automatización de compilación        |
| `fuente.txt`       | Código fuente de prueba              |
| `a.out`            | Ejecutable compilado                 |

---

## Compilación y uso

```bash
make
./a.out < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramientas: Flex, Bison (LALR(1))
