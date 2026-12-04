.model small
.stack 100h
.data

.code
main proc

    MOV AX, @data
    MOV DS, AX

 
    MOV AX, 200
    MOV DX, 100

  
    MOV BX, AX      
    MOV AX, DX     
    MOV DX, BX      


    MOV AH, 4Ch 
    INT 21h        
main endp
end main
