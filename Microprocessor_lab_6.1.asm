
;Enter 1st Ticket Price: 25
;Enter 2nd Ticket Price: 34
;Total Ticket Price: 59
;HW
; total digit: 2
; After swapping : 95


.model small 
.stack 100h 
.data 

t1 db "Enter 1st Ticket Price: $" 
t2 db 13,10, "Enter 2nd Ticket Price: $" 
total db 13,10, "Total Ticket Price: $" 
newline db 13,10,"$"

buffer db 6 dup(?) ; ? = uninitialized
.code   
   
   

main proc
     mov ax, @data
     mov ds, ax   
     
     lea dx,t1
     mov ah, 9h
     int 21h
     
     ;mov di, 0 
     xor di,di ;di =0
     
     ticket_1: ; 1st ticket price input
     mov ah, 1h
     int 21h
     ;enter = 13, new line, 2
     cmp al, 13
     je second_price 
     
     ;else
     ;25 = 2 * 10^1 + 5*10^0 = 20 + 5 = 25
     sub al, 30h ;'0',48
     mov bl, al  
     mov bh,0
     mov ax,di
     mov cx,10
     mul cx; multiplier
     add ax,bx  ; one's place + ten's place
     mov di,ax ;multi digit store
     jmp ticket_1
      
     second_price:
     
     lea dx,t2
     mov ah,9h
     int 21h
     
     ;mov si =0
     xor si,si ;si =0
     
     ticket_2: ; 2nd ticket price input
     mov ah, 1h
     int 21h
     ;enter = 13, new line, 2
     cmp al, 13
     je total_price 
     
     ;else
     ;34 = 3 * 10^1 + 4*10^0 = 30 + 4 = 34
     sub al, 30h ;'0',48 
     mov bl, al  
     mov bh,0
     mov ax,si
     mov cx,10
     mul cx; multiplier
     add ax,bx  ; one's place + ten's place
     mov si,ax ;multi digit store
     jmp ticket_2
     
     total_price:
     add di,si ; di
     mov ax,di  
     
     lea bx, buffer+5 ;buffer load
     mov cx, 0 ;digit counter  
     
      
     
     
     store_total: ;total price store 
     xor dx, dx ;memory reset
     mov si, 10 
     div si     ;divisor 
     add dl, 48
    ;mov [bx], dl  ;address 
     dec bx 
     push dx
     inc cx
     cmp ax, 0
     jne store_total 
      
     ;
     ;;mov bp, cx ; bp = cx =2 , digit convert save  
     ;;mov di, ax ; digit swap
     ;xchg = exchange =swap
     ; 
     
     lea dx,total
     mov ah, 9h
     int 21h
     
     print_total: 
     pop dx
     mov ah, 2
     int 21h   
     inc bx
     loop print_total  ; cx==0 loop break
     
     lea dx, newline
     mov ah, 9h
     int 21h 
     
      jmp exit
     
      
     
     
     
    exit : 
    mov ah, 4ch
    int 21h
    
    
    main endp 
end main 