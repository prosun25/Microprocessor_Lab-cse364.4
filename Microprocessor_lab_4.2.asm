
 
.model small 
.stack 100h 
.data 

.code   
   
   
main proc
    mov ax, @data
    mov ds, ax
    
    
    ;mov cx, 0;global condition
     mov bl, 41h
    mid:  ;outer loop. line
   ; mov bx,cx
    ; mov cx,10 
    mov cx,7
      
    final:
    ;bl = ascii input
    mov dl,bl
    mov ah, 2
    int 21h 
    inc bl
    ;  cmp bl, 255
    cmp bl, 91
    ;je final ;jump if equal !
    ;else
    ;jmp left   
    je left
    loop final
    
    mov ah,2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h
    ;mov cx,bx;line counter
    ;loop mid 
    jmp mid
    
    
    left: 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 