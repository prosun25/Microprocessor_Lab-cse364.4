;cx=5(dec)
;*****
;****
;***
;**
;*


.model small 
.stack 100h 
.data 

enter db 13, 10, "Enter three number: $"
print db 13, 10, "Smallest Number: $"



.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
    mov cx,9 ;globalcomdition  
    
    outer_loop:  ;line create
    mov bx,cx
    
    inner_loop: ;char create
    mov dx,'$'   ;char load
    mov ah,2h    ;char print
    int 21h
    loop inner_loop   ;cx!= 0  loop continue
    
    mov ah,2   ;new line
   ; mov dl, 13 ;carraige return
    int 21h
    mov dl, 10 ;Line Feed
    int 21h
    mov cx,bx
    
    loop outer_loop   ;cx!= 0  loop continue
     jmp exit
          
   
     
    exit: 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 