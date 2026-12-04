.model small
.stack 100h
.code
main proc
    mov ax, -5
    mov bx, 4
    push ax
    push bx
    call multiply
    pop ax
    mov ax, 4C00h
    int 21h

multiply proc
    push bp
    mov bp, sp
    mov ax, [bp+6]
    mov bx, [bp+4]
    imul bx
    cmp ax, 0
    jge done
    neg ax
done:
    mov [bp+6], ax
    pop bp
    ret 2
multiply endp
end main

;Передаємо значення AX і BX у функцію multiply через стек. Функція бере ці значення, множить їх і повертає результат (модуль числа) також через стек. 
;Наприклад, для AX = -5 і BX = 4 результат буде 20. Все працює через стек — параметри передаються і повертаються без використання регістрів. 