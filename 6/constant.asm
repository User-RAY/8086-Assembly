.model small
.stack 100h
.code

a equ '2'

main proc
    mov ah,1
    int 21h
    mov bl,al
    mov a,bl
             
             
    mov ah,2
    mov dl,10
    int 21h
    
    mov ah,2
    mov dl,13
    int 21h
      
    mov dl,a
    int 21h
   
    exit:
    mov ah,4ch
    int 21h
    main endp
end main

