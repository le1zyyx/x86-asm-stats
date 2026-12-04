.model small
.stack 100h
.data
    a dw 40
    b dw 400
    c dw 120

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ax, a
    cmp ax, b
    jge else_part        

    mov ax, b
    cmp ax, c
    je else_part         

    mov ax, a
    cmp ax, c
    jg skip_then_op       

    mov ax, c
    add ax, b
    mov c, ax

skip_then_op:
    jmp exit_part

else_part:
    mov ax, 0
    mov a, ax

    mov ax, c
    mov b, ax

exit_part:
    mov ah, 4Ch
    int 21h
main endp
end main
