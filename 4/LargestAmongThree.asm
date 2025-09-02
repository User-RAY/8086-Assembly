 .model small
.stack 100h
.data
msg db 10,13,'Largest number is:  $'
msg1 db 10,13,'Enter the first number: $'
msg2 db 10,13,'Enter the second number: $'
msg3 db 10,13,'Enter the third number: $'
.code

main proc
    mov ax,@data
    mov ds,ax
            
    mov ah,9
    lea dx,msg1
    int 21h
            
    mov ah,1
    int 21h
    mov bl,al
    
    mov ah,9
    lea dx,msg2
    int 21h
    
    mov ah,1
    int 21h
    mov cl,al
    
    mov ah,9
    lea dx,msg3
    int 21h
    
    mov ah,1
    int 21h
    mov bh,al
    
    cmp bl,cl
    jg  level1
    jmp level3
    
    level1:
    
    cmp bl,bh
    jg  level2
    
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,2
    mov dl,bh
    int 21h
    
    jmp end
    
    level2:
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,2
    mov dl,bl
    int 21h
    jmp end
    
    level3:
    cmp cl,bh
    jg  level4
    
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,2
    mov dl,bh
    int 21h
    jmp end
    
    
    level4:
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,2
    mov dl,cl
    int 21h
    
    end:
    mov ah,4ch
    int 21h
    main endp
end main