.model small
.stack 100h
.code
main proc
    mov ax, -5   
    mov bx, 4   
    call multiply 
    mov ax, 4C00h
    int 21h

multiply proc
    imul bx 
    cmp ax, 0   
    jge done     
    neg ax    
done:
    ret
multiply endp
end main

;Створив функцію multiply, яка множить AX на BX. Якщо результат виходить від'ємним, вона бере його модуль за допомогою neg. 
;Наприклад, для AX = -5 і BX = 4 результат буде 20. Функція завжди повертає додатнє значення в AX.