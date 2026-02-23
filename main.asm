global _start

section .bss
  read_buffer resb 3 ; 100 - 3 bytes max

section .data
  select_number db 0
  random_number db 0

section .rodata
  welcome_message db "Welcome to game 'Guess Number'!", 0xA, "Athor: Miraly", 0xA, "Repository: github.com/mental0-main/guess-number", 0xA, 0xA, 0x0
  len_welcome_message equ $ - welcome_message

  input_message db "Your choose: ", 0x0
  len_input_message equ $ - input_message

  too_high_message db "Too high!", 0xA, 0x0
  len_too_high_message equ $ - too_high_message

  too_low_message db "Too low!", 0xA, 0x0
  len_too_low_message equ $ - too_low_message
  
  equal_message db "Correct! Try again?", 0xA, 0x0
  len_qual_message equ $ - equal_message

  
section .text
_start:
  jmp game_init

exit:
  mov rdi, 0
  mov rax, 60
  syscall

game_init:
  mov rax, 1
  mov rdi, 1
  mov rsi, welcome_message
  mov rdx, len_welcome_message
  syscall

  call generate_random
  mov [random_number], ah

  jmp game_loop

game_loop:
  ; your choose: 
  mov rax, 1 
  mov rdi, 1 
  mov rsi, input_message
  mov rdx, len_input_message
  syscall

  ; accept data from user
  mov rax, 0
  mov rdi, 0
  mov rsi, read_buffer
  mov rdx, 3
  syscall

  jmp game_loop

generate_random:
  sub rsp, 8
  mov rax, 318
  mov rdi, rsp
  mov rsi, 1
  mov rdx, 0
  syscall

  movzx ax, byte [rsp]
  mov cl, 101
  div cl
  add rsp, 8
  
  ret
