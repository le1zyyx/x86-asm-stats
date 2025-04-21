.model small
.stack 100h
.data
    a dw 0FFFFh
    b dw 8000h
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ax, a
    mov bx, b
    and ax, bx
    cmp ax, bx
    je  set_a_to_1

    mov ax, 0
    jmp done

set_a_to_1:
    mov ax, 1

done:
    mov a, ax

    mov ah, 4Ch
    int 21h
main endp
end main
