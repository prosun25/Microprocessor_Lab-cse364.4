.model small
.stack 100h
.data
 msg db "Input Number: $"
 e db 13,10, "even 2026$"
 o db 13,10, "odd 2027$" 
 n db 13,10, "$"
 
.code
main proc
mov ax,@data
mov ds,ax 

lea dx,msg
mov ah,9h
int 21h 

mov ah,1h
int 21h



 mov bl,al



 xor ah, ah      
    mov bl, 2
    div bl          
    cmp ah, 0       
    je even

lea dx,n
mov ah,9h
int 21h

lea dx,o
mov ah,9h
int 21h

jmp exit

even:
lea dx,n
mov ah,9h
int 21h

lea dx,e
mov ah,9h
int 21h



 exit:
 mov ah, 4ch
 int 21h
 main endp
 end main