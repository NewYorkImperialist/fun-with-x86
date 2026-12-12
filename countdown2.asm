section .data
  buf: db "5", 10
section .text
  global _start
_start:
  loop:
    call print_digit
    dec byte [buf]
    cmp [buf], byte '0'
    jnz loop
  mov rax, 60
  mov rdi, 0
  syscall
print_digit:
  mov rax, 1
  mov rdi, 1
  mov rsi, buf
  mov rdx, 2
  syscall
  ret
