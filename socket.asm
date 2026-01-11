section .data

addr:
  dw 2
  db 0x00, 0x50
  db 142, 250, 196, 132
  dq 0

section .text

global _start

_start:
  mov rax, 41   ; syscall #41 (socket)
  mov rdi, 2    ; int domain: AF_INET (2)
  mov rsi, 1    ; int type: SOCK_STREAM (1)
  mov rdx, 0    ; int protocol: default
  syscall       ; rax <- ret

  mov r8, rax   ; ファイルディスクリプタを r8 に保持しておく

  mov rax, 42   ; syscall #42 (connect)
  mov rdi, r8   ; int sockfd
  mov rsi, addr ; const struct sockaddr *addr
  mov rdx, 16   ; socklen_t addrlen
  syscall       ; rax <- ret

  mov r9, rax

  mov rax, 3    ; system call #3 (close)
  mov rdi, r8   ; int fd
  syscall

  mov rax, 1        ; syscall #1 (write)
  mov rdi, 1        ; int fd
  lea rsi, [r9+48]  ; const void *buf
  mov rdx, 1        ; size_t count
  syscall

  mov rax, 60     ; system call no.
  xor rdi, rdi    ; arg1: status
  syscall
