section .data
  buf: db "5", 10
section .text
  global _start
_start:
  again:
    mov rax, 1
    mov rdi, 1
    mov rsi, buf
    mov rdx, 2
    syscall
    dec byte [buf]
    cmp [buf], byte '0'
    jnz again
  mov rax, 60
  mov rdi, 0
  syscall

