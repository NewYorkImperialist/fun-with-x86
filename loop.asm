section .data
  msg: db "Hello, World", 10
  len equ $ - msg
section .text 
  global _start
_start:
  mov rbx, 5
  again:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len
    syscall
    dec rbx
    jnz again
  mov rax, 60
  mov rdi, 0
  syscall
