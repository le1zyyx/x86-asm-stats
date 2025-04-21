.model small
.stack 100h
.code
main proc
    xor dx, dx  ; DX = 0

    mov ah, 4Ch
    int 21h
main endp
end main

;XOR dx, dx — це команда, яка робить DX = 0. Вона працює тому, що операція XOR (виключне АБО) порівнює біти.
;Якщо біти однакові, результат буде 0. Тому коли ми робимо XOR регістра з самим собою, всі біти стають 0. 
