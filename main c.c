U4 Practica 2: programacion hibrida C y ensamblador */
#include <stdio.h>

/* aqui le digo al C que Sumar esta hecha en ensamblador (Suma.asm) */
int _stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 30;
    int segundo = 20;

    int resultado = Sumar(primero, segundo);

    printf("Resultado: %d\n", resultado);
    return 0;
}