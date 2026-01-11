section .data

smile db 0xF0, 0x9F, 0x98, 0x8A

section .text

global _start

_start:
  mov rax, 1      ; system call no.
  mov rdi, 1      ; arg1: int fd
  mov rsi, smile  ; arg2: const void *buf
  mov rdx, 4      ; arg3: size_t count
  syscall

  mov rax, 60     ; system call no.
  xor rdi, rdi    ; arg1: status
  syscall