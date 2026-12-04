.model small
.stack 100h
.code
main proc
    ; Початкові значення
    mov ax, 1234h  ; AX = 1234h
    mov dx, 5678h  ; DX = 5678h

    ; Міняємо значення AX і DX
    xor ax, dx  ; AX = AX XOR DX
    xor dx, ax  ; DX = DX XOR AX (тепер DX = старе AX)
    xor ax, dx  ; AX = AX XOR DX (тепер AX = старе DX)

    mov ah, 4Ch
    int 21h
main endp
end main
