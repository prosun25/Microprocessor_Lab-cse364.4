

;Factorial(multi-digit)
;7!
;output factorial=5040
;buffer,str, number
;dw= define word = 2 bytes = 16 bit
;masm
;nasm

.model small 
.stack 100h 
.data 

n dw 8  
str db "Output factorial:$"
buffer db 8 dup(?) ; ? = uninitialized

.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
     lea dx, str
     mov ah, 9h 
     int 21h
     
     mov ax, n
     mov cx, n
     dec cx   ;n!= n*9n-1)
     
     fact_loop: ;count factorial loop
     dec n   ;7*6*(6-1)!
     mul n
     dec cx
     cmp cx, 0
     jne fact_loop
     
     mov cx, 0
     lea si, buffer+5 ;mulitidigit store
      ; si, di, dx, bx
     
     store_factorial:
     xor dx,dx
     mov bx,10
     div bx
     add dl, 30h ; ascii con 
     ;dec si
     mov [si],dl ;memory stack digit push    
     dec si 
     inc cx
     cmp ax,0
     jne store_factorial      
         
     print_factorial:
     inc si 
     mov dl,[si]
     mov ah,2
     int 21h 
     ;dec si
     loop print_factorial
       
         
     
    exit: 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 
