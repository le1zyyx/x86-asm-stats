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
    push ax
    push bx
    mov ax, [bp+6]
    mov bx, [bp+4]
    imul bx
    cmp ax, 0
    jge done
    neg ax
done:
    mov [bp+6], ax
    pop bx
    pop ax
    pop bp
    ret 2
multiply endp
end main

;Додав збереження стану регістрів AX і BX у функції multiply. Перед виконанням функції їх значення зберігаються в стек, а після завершення — відновлюються. 
;Це гарантує, що викликаючий код не втратить своїх даних. Наприклад, для AX = -5 і BX = 4 результат буде 20, а стан регістрів залишиться незмінним.