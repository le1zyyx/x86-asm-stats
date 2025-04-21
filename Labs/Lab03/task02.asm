.model small
.stack 100h
.data
    a dw -2
    b db -2
.code
main proc
    MOV AX, @data
    MOV DS, AX

    MOV AX, a
    MOV BL, b
    CBW
    ADD AX, BX

    CMP AX, 0
    JGE SaveResult
    NOT AX
    ADD AX, 1

SaveResult:
    MOV a, AX

    MOV AH, 4Ch
    INT 21h
main endp
end main
