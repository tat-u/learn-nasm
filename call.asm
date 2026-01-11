putc:
  push rcx  ; will be overwritten by syscall
  push rax
  push rdi  ; NOTE: syscall の引数の順番にするため、あえて rdi を末尾にせず [rsp+16] で読み出します
  push rsi
  push rdx

  mov rax, 1        ; syscall #1 (write)
  mov rdi, 1        ; int fd
  lea rsi, [rsp+16] ; const void *buf
  mov rdx, 1        ; size_t count
  syscall           ; rax <- ssize_t

  pop rdx
  pop rsi
  pop rdi
  pop rax
  pop rcx
  ret

global _start

_start:
  ; 表示可能な ASCII 文字をすべて表示する
  ; 0x20(32) SPC(空白文字) から 0x7E(126) ~（チルダ） まで
  mov rcx, 95
  mov rdi, 32

  loop:
    call putc
    inc rdi
  
  dec rcx
  jnz loop

  mov rax, 60
  mov rdi, rdi
  syscall
