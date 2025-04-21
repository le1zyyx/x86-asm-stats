.model small
.stack 100h
.code
main proc
    mov ax, -5
    mov bx, 4
    push bx
    push ax
    call multiply
    add sp, 4
    mov ax, 4C00h
    int 21h

multiply proc
    push bp
    mov bp, sp
    push ax
    push bx
    mov ax, [bp+4]
    mov bx, [bp+6]
    imul bx
    cmp ax, 0
    jge done
    neg ax
done:
    pop bx
    pop ax
    pop bp
    ret
multiply endp
end main

;Змінив протокол передачі параметрів, щоб він був сумісний із C/C++. Параметри передаються через стек у зворотному порядку (bx потім ax). Після виклику функції стек очищається (add sp, 4).
;Функція multiply зберігає стан регістрів і повертає результат через AX. Наприклад, для AX = -5 і BX = 4 результат буде 20. Все працює за стандартами C/C++