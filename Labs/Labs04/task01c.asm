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
    mov si, 0
    mov bx, 0
outer_loop:
    mov dx, cols
    mov di, 0
inner_loop:
    mov ax, di
    add ax, 3
    imul bx
    shl ax, 1
    mov array[si], ax
    add si, 2
    inc di
    dec dx
    jnz inner_loop
    inc bx
    loop outer_loop
    mov ax, 4C00h
    int 21h
main endp
end main

;Створив двовимірний масив 7 на 8. Кожен елемент — це слово (2 байти). Двома циклами (по рядках і стовпцях) ми заповнюємо масив значеннями за формулою 2 * X * (Y + 3), де X — це стовпець, а Y — рядок.
;Спочатку додаємо 3 до X, потім множимо на Y, а потім на 2. Результат записуємо в масив. Після заповнення програма завершується.