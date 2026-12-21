;Factorial(multi-digit)
;Input fact digit: 5 (work for 0 to 8)
;output factorial: 120
;Fact digit count: 3
;buffer,str, number
;dw= define word = 2 bytes = 16 bit
;masm ;nasm

.model small
.stack 100h
.data
    digit db "Input fact digit:$"
    str db 13,10, "Output factorial:$"
    count db 13,10, "Fact digit count:$"
    newline db 13, 10, '$'
    buffer db 9 dup(?) ; ? = uninitialized
.code
main proc
    mov ax, @data
    mov ds, ax
    lea dx, digit
    mov ah, 9h
    int 21h
    mov ah, 1h
    int 21h
    sub al, 30h
    xor ah,ah
    mov di,ax
    lea dx, str
    mov ah, 9h
    int 21h

    mov ax, 1               
    cmp di, 1               
    jbe start_convert       

    mov ax,di
    mov cx, di
    dec cx ;n!= n*9n-1)
fact_loop: ;count factorial loop
    dec di ;7*6*(6-1)!
    xor dx, dx
    mul di
    dec cx
    cmp cx, 0
    jne fact_loop

start_convert:              
    mov cx, 0
    lea si, buffer+8        
store_factorial:
    xor dx,dx
    mov bx,10
    div bx
    add dl, 30h ; ascii con
    mov [si],dl ;memory stack digit push
    dec si
    inc cx
    cmp ax,0
    jne store_factorial
    mov bx, cx
print_factorial:
    inc si
    mov dl,[si]
    mov ah,2
    int 21h
    loop print_factorial
    lea dx, count
    mov ah, 9h
    int 21h
    mov dx, bx
    add dl, 30h
    mov ah, 2h
    int 21h 
    
    lea dx, newline
    mov ah, 9
    int 21h   
    
    lea dx, newline
    mov ah, 9
    int 21h

    
    jmp exit
exit :
    mov ah, 4ch
    int 21h
main endp
end main
