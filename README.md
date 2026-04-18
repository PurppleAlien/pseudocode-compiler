# pseudocode-compiler

Compilador de pseudocódigo en español que genera código C equivalente. Implementado progresivamente a lo largo del curso de **Compiladores**, cubriendo todas las fases: análisis léxico, sintáctico, semántico y generación de código.

---

## Author Juan Antonio Soria Rodriguez 

---

## Contenido del repositorio

| Proyecto | Fase | Herramientas |
|---|---|---|
| [Introduccion al Análisis Léxico](Introduccion%20al%20Análisis%20Léxico/) | Análisis léxico | Flex, C |
| [Análisis Léxico con Manejo de Errores](Análisis%20Léxico%20con%20Manejo%20de%20Errores/) | Análisis léxico | Flex, C |
| [Calculadora Parser con Flex-Bison](Calculadora%20Parser%20con%20Flex-Bison/) | Análisis sintáctico | Flex, Bison |
| [Analizador Sintáctico (Parser)](Analizador%20Sintáctico%20(Parser)/) | Análisis sintáctico | Flex, Bison |
| [Parser con Keywords Insensibles a Mayúsculas](Parser%20con%20Keywords%20Insensibles%20a%20Mayúsculas/) | Análisis sintáctico | Flex, Bison |
| [Analisis Semantico -Tabla de Símbolos](Analisis%20Semantico%20-Tabla%20de%20Símbolos/) | Análisis semántico | Flex, Bison, C |
| [Compilador con análisis semántico](Compilador%20con%20análisis%20semántico/) | Análisis semántico | Flex, Bison, C |
| [Generación de Código C](Generación%20de%20Código%20C/) | Generación de código | Flex, Bison, C |
| [Lista Enlazada con Detección de Paridad](Lista%20Enlazada%20con%20Detección%20de%20Paridad/) | Estructura de datos auxiliar | C |

---

## Progresión del compilador

```
Código fuente (pseudocódigo en español)
        │
        ▼
┌───────────────────┐
│  Análisis Léxico  │  ← Flex (.l)
│  (tokenización)   │
└────────┬──────────┘
         │ tokens
         ▼
┌───────────────────┐
│ Análisis Sintáctico│ ← Bison (.y)
│    (parsing)       │
└────────┬──────────┘
         │ árbol de derivación
         ▼
┌───────────────────┐
│ Análisis Semántico│ ← Tabla de símbolos
│ (tabla símbolos)  │
└────────┬──────────┘
         │
         ▼
┌───────────────────┐
│ Generación Código │ ← Código C equivalente
└───────────────────┘
```

---

## Lenguaje fuente

Los compiladores de este repositorio procesan un lenguaje imperativo de pseudocódigo en español con la siguiente estructura:

```
NOMBRE PROGRAMA mi_programa
VARIABLES
  x, y : ENTERO
  r    : REAL
INICIO
  LEER x
  LEER y
  SI x > y ENTONCES
    MOSTRAR x
  SINO
    MOSTRAR y
  FIN_SI
FIN
```

### Palabras clave soportadas

`NOMBRE`, `PROGRAMA`, `VARIABLES`, `INICIO`, `FIN`, `ENTERO`, `REAL`, `CARACTER`, `MOSTRAR`, `LEER`, `ITERAR`, `SI`, `ENTONCES`, `SINO`, `FIN_SI`

---

## Tecnologías

- **Flex** — generador de analizadores léxicos
- **Bison** — generador de parsers LALR(1)
- **C** — lenguaje de implementación y código objetivo

## Compilación general

La mayoría de proyectos incluyen un `Makefile`:

```bash
cd <proyecto>
make
./compilador < fuente.txt
```
