.model small
.stack 100h
.data
msg db 10,13,'Even $'
msg1 db 10,13,'Odd $'
.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,1
    int 21h
    mov bl,al
    
    sub bl,48
    cmp bl,0
    je printe
    
    cmp bl,1
    je printo
    
    cmp bl,2
    je printe
    
    cmp bl,4
    je printe
    
    cmp bl,6
    je printe
    
    cmp bl,8
    je printe
    
    cmp bl,3
    je printo
    
    cmp bl,5
    je printo
    
    cmp bl,7
    je printo
    
    cmp bl,9
    je printo
    
    
    printe:
    mov ah,9
    lea dx,msg
    int 21h
    jmp end
    
    
    printo:
    mov ah,9
    lea dx,msg1
    int 21h
    
    end:
    mov ah,4ch
    int 21h
    main endp