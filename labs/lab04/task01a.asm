.model small
.stack 100h
.data
    array dw 20 dup(?)
    count dw 20
    step  dw 3
    start dw 1
.code
main proc
    mov ax, @data
    mov ds, ax
    mov cx, count
    mov si, 0
    mov ax, start
fill_array:
    mov array[si], ax
    add ax, step
    add si, 2
    loop fill_array
    mov ax, 4C00h
    int 21h
main endp
end main

;Створив масив на 20 елементів. Починаючи з 1, ми заповнюємо його числами, додаючи кожного разу 3 (1, 4, 7, ..., 58). Використовуємо цикл, щоб пройтися по масиву і записати значення
;Після завершення програма просто закривається. Результат — масив із числами, які збільшуються на 3.