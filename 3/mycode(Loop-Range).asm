.model small
.stack 100h
.data 

msg db 'Alphabet Print $' 

.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,1
    int 21h
    mov bh,al
    int 21h
    mov bl,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
           
    sub bl,bh
    add bl,1
    mov ch,0       
    mov cl,bl
    mov ah,2
    
    level1:
    mov dl,bh  ; n1-n2 print
    int 21h    
    inc bh
 
    
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    
    loop level1
    
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main
    
    
    