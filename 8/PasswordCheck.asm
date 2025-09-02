.model small
.stack 100h
.data

a db 'Enter Your Password: $'
correct db 10,13,'Correct Passaword$'
wrong db 10,13,'Wrong Password$'
pass db 'assembly$'
pass1 dw 8
.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov cx, pass1
    mov bx, offset pass
    
    mov ah,9
    lea dx,a
    int 21h
    
    l1:
    mov ah,8
    int 21h
    
    cmp al,[bx]
    jne l2
    inc bx
    loop l1
    
    mov ah,9
    lea dx, correct
    int 21h
    jmp exit
    
    l2:
    mov ah,9
    lea dx, wrong
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main