;cx=3(dec)
;12 12 12
;12 12 12
;12 12 12



.model small 
.stack 100h 
.data 

.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
    mov cx,3 
    mov si,3
    
    outer_loop:  
    mov bx,cx
    mov cx,si
    
    inner_loop: 
       
    mov ah,2h
    
    mov dl,'1'    
    int 21h
    
    mov dl,'2'    
    int 21h
    
    mov dl,' '    
    int 21h
    
    loop inner_loop   
    
    mov ah,2   
    mov dl, 13 
    int 21h
    mov dl, 10 
    int 21h
    
    
    mov cx,bx
    
    loop outer_loop   
     jmp exit
          
   
     
    exit: 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 