        .model small
.stack 100h
.data
msg db 5
msg1 db ?
.code
main proc
    mov ax,@data
    mov ds,ax
              
    mov ah,1
    int 21h
    mov msg1,al          
    mov ah,2 
    mov dl,10
    int 21h
    mov dl,13
    int 21h  
    
    mov bh,msg
    add bh,msg1
    
    mov ah,2 
    add msg,48
    mov dl,msg
    int 21h
    mov dl,43
    int 21h
    mov dl,msg1
    int 21h
    mov dl,61
    int 21h
    mov dl,bh
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main      




