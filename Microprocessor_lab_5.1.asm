

;Factorial(multi-digit)
;7!
;output factorial=5040


.model small 
.stack 100h 
.data 

.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
    
   
     
    exit: 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 