.model small
.stack 100h
.data
msg db 'Invaid Input $' 
.code
main proc
    
    mov ax,@data
    mov ds,ax
    
    mov ah,1
    int 21h
    mov bl,al
    
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    cmp bl,'0'
    jge l1
   
    jmp l5
    
    
    l1:
    
    cmp bl,'9'
    jle l2
    
    
    cmp bl,'A'
    jge l3
    
    jmp l5
    
    l2:
    
    mov ah,2
    mov dl,bl
    int 21h
    jmp exit
    
    l3:
    
    cmp bl,'F'
    jle l4
    jmp l5
    
    l4:
    
    sub bl,17
    
    mov ah,2
    mov dl,49
    int 21h
    
    mov ah,2
    mov dl,bl
    int 21h
    
    jmp exit
    
    l5:
    
    mov ah,9
    lea dx,msg
    int 21h
    
    jmp exit
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main

