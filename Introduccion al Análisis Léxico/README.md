# Introduccion al Análisis Léxico

## Descripción

Conjunto de tres ejercicios introductorios a los analizadores léxicos usando **Flex** y **C**.

---

## Ejercicios

### Ejercicio 1 — Reconocimiento de formatos numéricos

Programa en C puro que lee un archivo (`fuente.txt`) y clasifica cada token según su formato:

- Hexadecimal: `0xHH`
- Binario: `0bBB`
- Otro (cadena sin formato especial)

Implementado sin Flex; usa funciones auxiliares para validar el formato de los tokens.

### Ejercicio 2 — Analizador léxico básico

Scanner con Flex que reconoce y clasifica:

- Palabras reservadas: `function`, `if`, `return`
- Identificadores
- Operadores
- Cadenas y números

### Ejercicio 3 — Clasificación por letra inicial

Scanner con Flex que clasifica palabras según su letra inicial:

- Palabras que comienzan con vocal
- Palabras que comienzan con consonante

La detección es insensible a mayúsculas/minúsculas.

---

## Compilación y uso

```bash
# Ejercicio 1
cd "Codigos Practica 1/Ejercicio 1"
gcc Ejercicio1.c -o Ejercicio1
./Ejercicio1

# Ejercicio 2 y 3
flex scanner.l
gcc lex.yy.c -o scanner -lfl
./scanner < fuente.txt
```

---

## Tecnologías

- Lenguaje: C
- Herramienta: Flex (Fast Lexical Analyzer)
