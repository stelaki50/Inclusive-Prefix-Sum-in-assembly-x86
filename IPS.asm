.model small
.stack 100h

.data
row1 DW 1, 2, 3, 4, 5
row2 DW 6, 7, 8, 9, 10
row3 DW 11, 12, 13, 14, 15    
   

resultrow1 DW 5 DUP(0) ;initializing the arrays with zero.  ` 
resultrow2 DW 5 DUP(0)
resultrow3 DW 5 DUP(0)  
                           
sum DW 0;declaring a sum equals 0   

messageInput db "Input =  $"
messageOutput db "Output =  $"

spaces db "          $"
                            
.code
main proc         
    
    mov ax, @data ;Define data segment 
    mov ds, ax 
    
   
    ;First Lets find the sums !!!           
                      
    ;;;;; Here we calculate the sums for every row ;;;;;;;        
    ;Finding the sum for ResultRow1
    mov bx,OFFSET row1 ; points on the start of row1
    mov si,OFFSET resultrow1 ; points on the start of resultrow1
    CALL CalcSum 
    
    ;Finding the sum for ResultRow2           
    mov bx,OFFSET row2 ; points on the start of row2
    mov si,OFFSET resultrow2 ; points on the start of resultrow2
    CALL CalcSum 
         
    ;Finding the sum for ResultRow3              
    mov bx,OFFSET row3 ; points on the start of row3
    mov si,OFFSET resultrow3 ; points on the start of resultrow3 
    CALL CalcSum 
    
    ; Display the message :" Input "
    mov ah, 09h        
    lea dx, messageInput
    int 21h 
    
    CALL NewLine
    CALL PrintSpaces 
   
                                             
    ;;;; Printing the Initial Array  ;;;;;  
     
      ;xor si,si
      mov si,OFFSET row1 ; We have to go to the start of row1
      call PrintArray ; Call the function that pritns the arrays   
      call PrintSpaces ; Printing some spaces
      call  NewLine ; Print a new line
       
      ; Display the message :" Output "
       mov ah, 09h              ; DOS interrupt to display string
       lea dx, messageOutput
       int 21h 
       
       call  NewLine
       call PrintSpaces 
       
       ;;;;; Printing the Result array ;;;;;
       mov si,OFFSET resultrow1 ; We have to go to the start of the resultrow1
       CALL PrintArray ; Call the function that pritns the arrays   
     
     
       jmp EndProgram ; Finish the program
     

;;; Function to print the Arrays !! ;;;;;
PrintArray proc    
                                
     mov cl,15; Number of iterations
     
      L2:    
             
             ;cmp cl, 0
             ;je Return

              mov ax,[si] ; We are loading the values of the array into the ax register because we have to divide every value with 10
              mov bl,10   ; Preaper the bl register for division
              
              xor dx, dx ; Clear the bx register
              mov bx, 10 ; Divisor
    
              div bx     ; Apply division , the remainder is being stored in dl and the quotient into al 
             
              cmp al,0  ; if the quotient is equal to zero that means tha we dont have another digit to divite so the number is single digit
                je SingeDigitOutput    
              
              
              
        ;Else
                    
                                                                                               
                ;;;;;First we have to print out the Quotient;;;;        
                add al, 48 ; Convert to ascii
                
                 push dx ; We have to push dx because we will need it for the output and we want to save his previous value into the stack
                
                 mov dl, al ; Load al into dl to print al into the screen
                 mov ah, 02h         
                 int 21h  
                
                 pop dx ;Take back the value form the stack (witch is the remainder) 
                                 
                                 
                 ;;; Now we are printing the remainder ;;;;
                 mov al, dl ; Move Remainder into al 
                 add al, 48 ; Convert remainder to ascii
                     
                 mov dl, al  ; Load al into dl to print al into the screen
                 mov ah, 02h 
                 int 21h 
                    
                 ;;; Print a space between the numbers ;;;;; 
                 mov dl, ' '     ; ASCII character for a space
                 mov ah, 02h     ; DOS interrupt to display character
                 int 21h
          
           
                 add si,2  ; go to the next element     
                 DEC	cl ; Decrement the value of cl for next iteration            
                    
                 ;; If cl becomes 10 that means we need to output the row2 ;;;   
                 cmp cl,10
                 je  PrintNewLine
                
                 ;; If cl becomes 10 that means we need to output the row3 ;;
                 cmp  cl,5
                 je  PrintNewLine
                 ;; if cl is equas 0 then that means we are at the end of array so we have to return ;;
                 cmp cl,0 
                 je  Return 
                 ;else    
                 Jmp  L2 ; go loop again until cl is 0
                           
      
                   
       SingeDigitOutput: 
            
                
              mov al,[si] ;load the element of the array into al
              add al,48   ;Convert into ascii
              mov dl, al   
              mov ah, 02h         
              int 21h 
              
              mov dl, ' '; Ascii character for a space
              mov ah, 02h ;
              int 21h
                 
              xor ax,ax ; clear al  
 
              add si,2 ; go on the next element  
              DEC	cl   
                  
              ;; If cl becomes 10 that means we need to output the row2 ;;;   
              cmp cl,10
              je  PrintNewLine
                
              ;; If cl becomes 10 that means we need to output the row3 ;;
              cmp  cl,5
              je  PrintNewLine
              ;; if cl is equas 0 then that means we are at the end of array so we have to return ;;
              cmp cl,0 
              je  Return 
              ;else    
              Jmp  L2 ; go loop again until cl is 0
              
                               
    PrintNewLine:  
           
            mov dl, 10
            mov ah, 02h
            int 21h
            mov dl, 13
            mov ah, 02h
            int 21h  
            
            mov ah, 09h   
            lea dx, spaces
            int 21h 
            Jmp  L2
      
    Return:
          ret 
 
         
PrintArray endp          
             
    EndProgram:
    mov ah, 4Ch ; Exit program
    int 21h                                          
          
 
 
 CalcSum proc
                
    ;;;;This Function Calculates the sum for every array 
            
    mov cx,5; number of iterations for every row 
    mov sum,0 ;First we have to declare sum to zero 
    
    LRow:
        mov ax, [bx]; load the the values of array into the ax register      
        add sum, ax ; adding sum with the elemnt of the array row 
        mov ax, sum ; load the value of sum into ax 
        mov [si],ax ; store the sum into the resultrow1  
        
        add bx,2 ; point into the next element of array by increasing the value of bx
        add si,2 ; point into the next element of resultArray by increasing the value of si  
                    
    loop LRow 
    
   
    ret
        
 CalcSUm endp
  
 NewLine proc 
        
      ;;;; This function prints a New line ;;;;;;
      mov dl, 10
      mov ah, 02h
      int 21h
      mov dl, 13
      mov ah, 02h
      int 21h  
     ret 
  
  NewLine endp  
  
  PrintSpaces proc  
    
    ;;;;; This function prints multiple spaces ;;;;;;;; 
    xor ax,ax  ;clear the ax
    xor dx,dx  ;clear the dx
    mov ah, 09h   
    lea dx, spaces ; Load the address of spaces into dx
    int 21h 
    ret 
    
  PrintSpaces endp

end main    



