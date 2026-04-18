#include <stdio.h>
#include <string.h>
#include <ctype.h>

// Función para verificar si una cadena es hexadecimal (empieza con "0x" y tiene caracteres hexadecimales)
int es_hexadecimal(const char *cadena) {
    if (strlen(cadena) < 3 || cadena[0] != '0' || cadena[1] != 'x') {
        return 0; // No tiene el formato hexadecimal
    }
    for (int i = 2; i < strlen(cadena); i++) {
        if (!isxdigit(cadena[i])) {
            return 0;
        }
    }
    return 1;
}

// Función para verificar si una cadena es binaria (empieza con "0b" y tiene solo 0s y 1s)
int es_binario(const char *cadena) {
    if (strlen(cadena) < 3 || cadena[0] != '0' || cadena[1] != 'b') {
        return 0; // No tiene el formato binario
    }
    for (int i = 2; i < strlen(cadena); i++) {
        if (cadena[i] != '0' && cadena[i] != '1') {
            return 0;
        }
    }
    return 1;
}

int main() {
    FILE *archivo = fopen("fuente.txt", "r");
    if (archivo == NULL) {
        printf("Error al abrir el archivo.\n");
        return 1;
    }

    char cadena[100];
    int hexadecimales = 0;
    int binarios = 0;
    int otras = 0;

    // Leer cada palabra del archivo
    while (fscanf(archivo, "%s", cadena) != EOF) {
        if (es_hexadecimal(cadena)) {
            hexadecimales++;
        } else if (es_binario(cadena)) {
            binarios++;
        } else {
            otras++;
        }
    }

    // Cerrar el archivo
    fclose(archivo);

    // Imprimir resultados
    printf("%d hexadecimales\n", hexadecimales);
    printf("%d binarios\n", binarios);
    printf("%d otras cadenas\n", otras);

    return 0;
}

