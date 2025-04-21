.model small
.stack 100h

.data
    strings db 1000h dup(0)
    pointers dw 20 dup(0)
    prompt db 'Enter something: $'
    output db 'Your input:', 0Dh, 0Ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax

    lea si, strings
    mov di, 0

input_loop:
    cmp di, 20
    jge done_input

    mov ah, 09h
    lea dx, prompt
    int 21h

    mov bx, di
    shl bx, 1
    mov pointers[bx], si

read_char:
    mov ah, 01h
    int 21h
    cmp al, 0Dh
    je check_empty
    mov [si], al
    inc si
    jmp read_char

check_empty:
    cmp si, pointers[bx]
    je done_input

    mov ah, 01h
    int 21h
    mov byte ptr [si], '$'
    inc si

    inc di
    jmp input_loop

done_input:
    mov ah, 09h
    lea dx, output
    int 21h

    dec di

print_loop:
    cmp di, -1
    jl exit_program

    mov bx, di
    shl bx, 1
    mov dx, pointers[bx]

    mov ah, 09h
    int 21h

    mov ah, 02h
    mov dl, 0Dh
    int 21h
    mov dl, 0Ah
    int 21h

    dec di
    jmp print_loop

exit_program:
    mov ah, 4Ch
    int 21h
main endp
end main
