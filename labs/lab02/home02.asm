.model small
.stack 100h

.data
    msg db "123$"

.code
main proc
    mov ax, @data
    mov ds, ax

    mov si, offset msg
    xor ax, ax
    xor bx, bx
    mov cx, 10

convert_loop:
    lodsb
    cmp al, '$'
    je convert_done
    sub al, '0'
    xchg ax, bx
    mul cx
    add ax, bx
    xchg ax, bx
    jmp convert_loop

convert_done:
    mov cx, bx

print_loop:
    mov ax, cx
    call print_number
    dec cx
    cmp cx, 0
    jge print_loop

    mov ax, 4C00h
    int 21h

main endp

print_number proc
    push ax
    push bx
    push cx
    push dx

    mov bx, 10
    xor cx, cx

convert_to_ascii:
    xor dx, dx
    div bx
    add dl, '0'
    push dx
    inc cx
    cmp ax, 0
    jne convert_to_ascii

print_digits:
    pop dx
    mov ah, 02h
    int 21h
    loop print_digits

    mov dl, ' '
    mov ah, 02h
    int 21h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_number endp

end main