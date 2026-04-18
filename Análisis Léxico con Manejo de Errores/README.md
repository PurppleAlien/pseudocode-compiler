# Análisis Léxico con Manejo de Errores

## Descripción

Variantes de analizadores léxicos con Flex que exploran distintas estrategias de manejo de errores y clasificación de tokens.

---

## Ejercicios

### Ejercicio 1 — Clasificación de palabras por letra inicial

#### Pregunta 1 — Analizador básico con errores

Clasifica palabras que inician con vocal o consonante. Reporta un error para caracteres no reconocidos.

#### Pregunta 3 — Analizador sin mensajes de error

Misma funcionalidad que la Pregunta 1 pero suprime los mensajes de error; produce una salida más limpia.

#### Pregunta 4 — Analizador que lee desde archivo

Igual a las variantes anteriores pero lee la entrada desde `fuente.txt` en lugar de `stdin`.

### Ejercicio 2 — Microsintaxis

Analizador léxico más completo que reconoce:

- Palabras reservadas: `if`, `else`, `while`, `function`, etc.
- Identificadores
- Operadores y símbolos
- Literales numéricos

Cada token se clasifica en una categoría léxica detallada.

---

## Compilación y uso

```bash
# Cualquier ejercicio
flex analizador.l        # o scanner.l según el ejercicio
gcc lex.yy.c -o analizador -lfl
./analizador < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramienta: Flex (Fast Lexical Analyzer)
