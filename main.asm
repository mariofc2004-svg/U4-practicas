; U4 Practica 1: posicionamiento del cursor y colores en consola
INCLUDE Irvine32.inc

.data
titulo BYTE "Practica 1: cursor y colores",0
texto  BYTE "Color numero ",0
fin    BYTE "Presiona una tecla para salir",0
color  DWORD ?

.code
main PROC
    call Clrscr

    ; el titulo va arriba, en amarillo sobre azul
    mov  eax, yellow + (blue*16)
    call SetTextColor
    mov  dh, 1               ; fila
    mov  dl, 15              ; columna
    call Gotoxy
    mov  edx, OFFSET titulo
    call WriteString

    ; imprimo los colores del 1 al 15, uno por renglon
    mov  color, 1
Ciclo:
    mov  eax, color
    call SetTextColor
    mov  dh, 3
    add  dh, BYTE PTR color  ; cada color baja un renglon
    mov  dl, 10
    call Gotoxy
    mov  edx, OFFSET texto
    call WriteString
    mov  eax, color
    call WriteDec
    inc  color
    cmp  color, 15
    jbe  Ciclo

    ; mensaje final en blanco sobre rojo
    mov  eax, white + (red*16)
    call SetTextColor
    mov  dh, 21
    mov  dl, 10
    call Gotoxy
    mov  edx, OFFSET fin
    call WriteString
    call ReadChar

    ; dejo la consola como estaba
    mov  eax, lightGray + (black*16)
    call SetTextColor
    call Clrscr
    exit
main ENDP
END main