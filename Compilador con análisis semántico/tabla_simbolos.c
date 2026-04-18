#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct simbolo{
    char *nombre; // Nombre del identificador
    struct simbolo *siguiente;
};

// funciones exclusivamente de lista ligada de símbolos
struct simbolo *crea_simbolo(char *nombre,  struct simbolo *siguiente);
int esta_vacia(struct simbolo *primer_simbolo);
struct simbolo *inserta_inicio(struct simbolo *primer_simbolo, char *nombre);
struct simbolo *inserta_final(struct simbolo *primer_simbolo, char *nombre);
struct simbolo *inserta_en_orden(struct simbolo *primer_simbolo, char *nombre);
void imprimir_tabla(struct simbolo *primer_simbolo);

// funciones que son usadas en las acciones semánticas
struct simbolo *inserta_simbolo(struct simbolo *primer_simbolo, char *nombre);
int esta_en_tabla(struct simbolo *primer_simbolo, char *nombre);

int main(){
    typedef struct simbolo simbolo;
    simbolo *ts = NULL;
    
    ts = inserta_simbolo(ts, "higo");
    ts = inserta_simbolo(ts, "trigo");
    ts = inserta_simbolo(ts, "auto");
    
    imprimir_tabla(ts);
    
    printf("\nEstá o no está: %d", esta_en_tabla(ts, "miau"));
}

struct simbolo *crea_simbolo(char *nombre,  struct simbolo *siguiente){
    struct simbolo *nuevo_simbolo = (struct simbolo*) malloc(sizeof(struct simbolo));
    if(nuevo_simbolo == NULL){
        printf("\nProblema al crear el nuevo nodo");
        exit(0);
    }

    nuevo_simbolo->nombre = (char *) malloc(strlen(nombre) + 1);
    if(nuevo_simbolo->nombre == NULL){
        printf("\nNo se pudo asignar memoria para el nombre");
        free(nuevo_simbolo);
        return NULL;
    }
    strcpy(nuevo_simbolo->nombre, nombre);
    nuevo_simbolo->siguiente = siguiente;
    
    return nuevo_simbolo;
}

int esta_vacia(struct simbolo *primer_simbolo){
    return primer_simbolo == NULL;
}

struct simbolo *inserta_inicio(struct simbolo *primer_simbolo, char *nombre){
    struct simbolo *nuevo_simbolo = crea_simbolo(nombre, primer_simbolo);
    primer_simbolo = nuevo_simbolo;
    return primer_simbolo;
}

struct simbolo *inserta_final(struct simbolo *primer_simbolo, char *nombre){
    if(esta_vacia(primer_simbolo))
        return inserta_inicio(primer_simbolo, nombre);
    
    struct simbolo *nuevo_simbolo = crea_simbolo(nombre, NULL);
    struct simbolo *aux = primer_simbolo;
    
    while(aux->siguiente != NULL){
        aux = aux->siguiente;
    }
    
    aux->siguiente = nuevo_simbolo;
    return primer_simbolo;
}

struct simbolo *inserta_en_orden(struct simbolo *primer_simbolo, char *nombre){
    if(esta_vacia(primer_simbolo) || strcmp(nombre, primer_simbolo->nombre) < 0)
        return inserta_inicio(primer_simbolo, nombre);
    
    struct simbolo *nuevo_nodo = crea_simbolo(nombre, NULL);
    struct simbolo *aux = primer_simbolo;
    
    while(aux->siguiente != NULL && strcmp(nombre, aux->siguiente->nombre) > 0){
        aux = aux->siguiente;
    }
    
    nuevo_nodo->siguiente = aux->siguiente;
    aux->siguiente = nuevo_nodo;
    
    return primer_simbolo;
}

void imprimir_tabla(struct simbolo *primer_simbolo){
    if(esta_vacia(primer_simbolo)){
        printf("\nLa tabla no tiene símbolos");
        return;
    }
    
    struct simbolo *aux = primer_simbolo;
    
    printf("\nTabla de símbolos\n");
    while(aux != NULL){
        printf("\n%s", aux->nombre);
        aux = aux->siguiente;
    }
    printf("\n");
}

struct simbolo *inserta_simbolo(struct simbolo *primer_simbolo, char *nombre){
    return inserta_en_orden(primer_simbolo, nombre);  // Se debe retornar la tabla de símbolos modificada
}

int esta_en_tabla(struct simbolo *primer_simbolo, char *nombre){
    if(esta_vacia(primer_simbolo))
        return 0;  // Si está vacía la tabla el símbolo no está
    
    struct simbolo *aux = primer_simbolo;
    
    while(aux != NULL){
        if(strcmp(aux->nombre, nombre) == 0)
           return 1;
        aux = aux->siguiente;
    }
    
    return 0;
}

