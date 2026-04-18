#include <stdio.h>
#include <stdlib.h>

// Definición del nodo
struct Nodo {
    int dato;
    struct Nodo *siguiente;
};

// Función para crear un nuevo nodo
struct Nodo* creaNodo(int dato) {
    struct Nodo *nuevoNodo = (struct Nodo*)malloc(sizeof(struct Nodo));
    nuevoNodo->dato = dato;
    nuevoNodo->siguiente = NULL;
    return nuevoNodo;
}

// Función para insertar un nodo al final de la lista
struct Nodo* insertarFinal(struct Nodo *primerNodo, int dato) {
    struct Nodo *nuevoNodo = creaNodo(dato);
    if (primerNodo == NULL) {
        return nuevoNodo;
    }
    struct Nodo *temp = primerNodo;
    while (temp->siguiente != NULL) {
        temp = temp->siguiente;
    }
    temp->siguiente = nuevoNodo;
    return primerNodo;
}

// Función para determinar si la lista tiene un número par o impar de nodos
void determinarParidad(struct Nodo *primerNodo) {
    int esPar = 1; // Inicialmente asumimos que es par
    struct Nodo *temp = primerNodo;
    while (temp != NULL) {
        esPar = !esPar; // Alternar entre par e impar
        temp = temp->siguiente;
    }
    if (esPar) {
        printf("La lista es Par\n");
    } else {
        printf("La lista es Impar\n");
    }
}

// Función principal para pruebas
int main() {
    struct Nodo *lista = NULL;

    // Caso 1: Lista con 1 nodo (impar)
    lista = insertarFinal(lista, 1);
    determinarParidad(lista);  // Esperado: La lista es Impar

    // Caso 2: Lista con 2 nodos (par)
    lista = insertarFinal(lista, 2);
    determinarParidad(lista);  // Esperado: La lista es Par

    // Caso 3: Lista con 3 nodos (impar)
    lista = insertarFinal(lista, 3);
    determinarParidad(lista);  // Esperado: La lista es Impar

    return 0;
}
