# Lista Enlazada con Detección de Paridad

## Descripción

Implementación de una **lista enlazada simple** en C con una función para determinar si la lista contiene un número par o impar de nodos.

---

## Funcionalidad

### Estructura del nodo

```c
struct Nodo {
    int dato;
    struct Nodo *siguiente;
};
```

### Operaciones implementadas

| Función             | Descripción                                          |
|---------------------|------------------------------------------------------|
| `creaNodo(dato)`    | Crea un nuevo nodo con el valor entero dado          |
| `insertarFinal(lista, nodo)` | Inserta un nodo al final de la lista    |
| `determinarParidad(lista)`   | Retorna si la lista tiene nodos pares o impares |

### Detección de paridad

`determinarParidad` recorre la lista alternando un valor booleano en cada nodo. Al terminar, el estado del booleano indica si la cantidad de nodos es par o impar.

### Casos de prueba

| Lista       | Nodos | Resultado |
|-------------|-------|-----------|
| `[10]`      | 1     | Impar     |
| `[10, 20]`  | 2     | Par       |
| `[10, 20, 30]` | 3  | Impar     |

---

## Compilación y uso

```bash
gcc lista.c -o lista
./lista
```

---

## Tecnologías

- Lenguaje: C (biblioteca estándar)
