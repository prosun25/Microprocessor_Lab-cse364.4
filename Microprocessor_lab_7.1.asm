  
 ;Enter Status Code: 255
 ;Converted Hex: FF
 ;Status Count: 2

.model small 
.stack 100h 
.data 
 
 deci db "Enter Status Code:$"
 hex db 13,10, "Converted Hex:$"
 status db 13,10, "Status Count:$"
 newline db 13,10,"$"
 buffer db 6 dup(?)
 
.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
     lea dx, deci 
     mov ah, 9h
     int 21h 
     
     ;si,di,bx
     mov si,0 ; si= multi digit holder  
     
     read_digit: ;dicimal input
     mov ah, 1
     int 21h
     ;al
     cmp al, 13    ;enter=13
     je convert_hex
      
     ;else
     sub al, 30h ; decimal convert 
     mov bl, al 
     mov ax, si   ;ax= multiplicand
     mov cx, 10
     mul cx       ;cx= multiplier
     add ax,bx
     mov si, ax   ;multidigit holder
     jmp read_digit
     
     convert_hex:
     mov ax, si ; ax=255
     mov bx, 16
     mov cx, 0
     
     div_hex:
     xor dx, dx 
     div bx ; ax = dividend, bx = divisor  
     push dx ;
     inc cx
     cmp ax, 0
     jne div_hex  ;
     
     mov bp, cx ;cx= 2
     ; mov buffer, cx
     
     lea dx, hex 
     mov ah, 9h
     int 21h 
     
     mov cx, bp
     ;mow cx, buffer
     
     print_hex:
     pop dx ;0-9,A-F
     cmp dl, 9
     jbe hex_show
     
     ;else
     add dl,7
     
     hex_show:
     add dl,48
     mov ah,2
     int 21h
     loop print_hex
     
     lea dx, status
     mov ah, 9h
     int 21h
     
     mov dx, bp          ; load saved count
     add dl, 48          ; convert ASCII
     mov ah, 2
     int 21h 
     
     lea dx, newline
     mov ah, 9h
     int 21h   
     lea dx, newline
     mov ah, 9h
     int 21h

     
     jmp exit 
     
    exit : 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 