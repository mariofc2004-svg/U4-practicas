; U4 Practica 2: programacion hibrida C y ensamblador
.386
.model flat, stdcall
option casemap:none

.code
; suma dos numeros y deja el resultado en EAX (asi lo recibe el C)
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov  eax, primero
    add  eax, segundo
    ret
Sumar ENDP
END