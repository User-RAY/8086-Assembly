
.model small
.stack 100h
.data 
m db 'Loop concept $'
.code
main proc
    ; 1-> single key input
    ; 2-> single character output
    ; 9-> character string output
    
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,m
    int 21h
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h  
    
    
    mov cx,2
    
    level1:
    mov ah,1
    int 21h
    mov bh,al
    
    mov ah,2 
    mov dl,bh
    int 21h
    inc dl
    loop level1
    
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main