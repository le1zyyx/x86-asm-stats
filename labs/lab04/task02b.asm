.model small
.stack 100h
.data
    array dw 7*8 dup(?)
    rows  dw 7
    cols  dw 8
.code
main proc
    mov ax, @data
    mov ds, ax
    mov cx, rows
    mov bx, 0
outer_loop:
    mov dx, cols
    mov di, 0
inner_loop:
    push bx
    push di
    call calculate_value 
    pop di
    pop bx
    call write_to_array 
    inc di
    dec dx
    jnz inner_loop
    inc bx
    loop outer_loop
    mov ax, 4C00h
    int 21h

calculate_value proc
    mov ax, di
    add ax, 3
    imul bx
    shl ax, 1
    ret
calculate_value endp

write_to_array proc
    mov si, bx
    imul si, cols
    add si, di
    shl si, 1
    mov array[si], ax
    ret
write_to_array endp
end main

;Розділив код на дві частини: функцію calculate_value, яка обчислює значення за формулою 2 * X * (Y + 3), і процедуру write_to_array, яка записує це значення в масив на позицію X:Y.
;Цикли заповнюють масив, використовуючи ці функції. Наприклад, для X = 2, Y = 1 значення буде 16. Після заповнення масиву програма завершується.