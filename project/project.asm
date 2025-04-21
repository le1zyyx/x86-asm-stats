.model small
.stack 100h
.data

fname db "test.in", 0
binOut db 16 dup('0'), '$'
fHandle dw ?
valueBuf dd 0
signFlag db 0
inputBuf db 7 dup(0)
nl db 0Dh,0Ah, "$"

.code
start proc
    mov ax, @data
    mov ds, ax

    xor ax, ax
    mov byte ptr [signFlag], al

    call openFile
    call readData
    call to_bin
    call showResult
    call finish
start endp

convert proc
    push bx
    push cx
    push dx
    push si
    
    mov word ptr [valueBuf], 0
    mov word ptr [valueBuf+2], 0
    
    xor si, si
    
digit_loop:
    mov bx, si
    mov cl, [di+bx]

    test cl, cl
    jz convert_done
    
    cmp cl, '0'
    jb convert_done
    cmp cl, '9'
    ja convert_done
    
    push cx
    
    mov ax, word ptr [valueBuf]
    mov dx, word ptr [valueBuf+2]
    
    mov cx, 10
    
    push dx
    mul cx
    mov bx, dx
    pop dx
    
    push ax
    mov ax, dx
    mul cx
    add ax, bx
    mov dx, ax
    pop ax
    
    mov word ptr [valueBuf], ax
    mov word ptr [valueBuf+2], dx
    
    pop cx
    
    sub cl, '0'
    xor ch, ch

    
    add word ptr [valueBuf], cx
    adc word ptr [valueBuf+2], 0
    
    inc si
    jmp digit_loop
    
convert_done:
    pop si
    pop dx
    pop cx
    pop bx
    ret
convert endp

finish proc
    mov ah, 4Ch
    int 21h
    ret
finish endp

showResult proc
    push ax
    push dx
    
    lea dx, binOut
    mov ah, 09h
    int 21h
    
    lea dx, nl
    mov ah, 09h
    int 21h
    
    pop dx
    pop ax
    ret
showResult endp

check_limits proc
    cmp byte ptr [signFlag], 1
    je neg_limit
    
    cmp dx, 0
    jne cap_pos
    cmp ax, 32767
    jbe no_change
    
cap_pos:
    mov ax, 32767
    jmp no_change
    
neg_limit:
    cmp dx, 0
    jne cap_neg
    cmp ax, 8000h
    jbe no_change
    
cap_neg:
    mov ax, 8000h
    
no_change:
    ret
check_limits endp

openFile proc
    push ax
    push dx
    
    mov ah, 3Dh
    xor al, al
    lea dx, fname
    int 21h
    mov [fHandle], ax
    
    pop dx
    pop ax
    ret
openFile endp

readData proc
    push ax
    push bx
    push cx
    push dx
    
    mov ah, 3Fh
    mov bx, [fHandle]
    mov cx, 7
    lea dx, inputBuf
    int 21h

    mov ah, 3Eh
    mov bx, [fHandle]
    int 21h
    
    lea di, inputBuf
    cmp byte ptr [di], '-'
    jne pos_num
    
    inc di
    mov byte ptr [signFlag], 1
    
pos_num:
    call convert
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
readData endp

to_bin proc
    push ax
    push bx
    push cx
    push dx
    
    mov ax, word ptr [valueBuf]
    mov dx, word ptr [valueBuf+2]
    
    call check_limits
    
    cmp byte ptr [signFlag], 0
    je make_binary
    
    cmp ax, 8000h
    je max_neg_case
    neg ax
    
make_binary:
    lea di, binOut
    mov cx, 16
    
clear_bin:
    mov byte ptr [di], '0'
    inc di
    loop clear_bin
    
    lea di, binOut
    add di, 15
    mov cx, 16
    mov bx, ax
    
bin_convert:
    test bx, 1
    jz bit_zero
    mov byte ptr [di], '1'
    jmp next_iter
    
bit_zero:
    mov byte ptr [di], '0'
    
next_iter:
    shr bx, 1
    dec di
    loop bin_convert
    
    jmp bin_done
    
max_neg_case:
    lea di, binOut
    mov byte ptr [di], '1'
    inc di
    
    mov cx, 15
write_zeros:
    mov byte ptr [di], '0'
    inc di
    loop write_zeros
    
bin_done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
to_bin endp

END start