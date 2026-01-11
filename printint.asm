ASCII_ZERO equ 48
ASCII_MINUS equ 45
ITOA_BUFSIZE equ 20

section .bss

itoa_buf resb ITOA_BUFSIZE

section .text

global _start

itoa_u64:
  ; arg1: rdi
  ;   64-bit integer = dividend
  ; ret1: rax
  ;   10 進数で表現した ASCII コード列の先頭のアドレス
  ; ret2: rdx
  ;   10 進数での桁数

  push rdi                  ; arg1
  push rcx                  ; used as counter
  push rbx                  ; used as divisor

  mov rax, rdi              ; rax <- dividend
  mov rbx, 10               ; rbx <- divisor
  
  mov rcx, ITOA_BUFSIZE  ; counter

  .loop:
    dec rcx                 ; ITOA_BUFSIZE - 1, ITOA_BUFSIZE - 2, ..., 0

    xor rdx, rdx            ; clear rdx (upper 64 bit of dividend)
    div rbx                 ; rax <- quotient, rdx <- remainder

    add dl, ASCII_ZERO      ; to ASCII char code

    mov byte [itoa_buf + rcx], dl

    test rax, rax           ; if (rax == 0) break
    jz .loop_brk

    test rcx, rcx           ; if (rcx != 0) jump to .loop
    jnz .loop
  
  .loop_brk:
    ; ret1
    lea rax, [itoa_buf + rcx]

    ; ret2
    mov rdx, ITOA_BUFSIZE
    sub rdx, rcx

  pop rbx
  pop rcx
  pop rdi

  ret

itoa_i64:
  ; arg1: rdi
  ;   64-bit integer = dividend
  ; ret1: rax
  ;   10 進数で表現した ASCII コード列の先頭のアドレス
  ; ret2: rdx
  ;   10 進数での桁数

  push rdi

  ; 符号ビットを取り出して分岐
  ; ここでは rax を計算用に使う
  mov rax, rdi
  shr rax, 63
  test rax, rax
  jnz .if_negative    ; if (rax != 0) jump to .if_negative

  .if_positive:
    call itoa_u64
    jmp .if_end

  .if_negative:
    ; 2 の補数をとり正の整数へ補正
    not rdi
    add rdi, 1
  
    call itoa_u64

    ; マイナス記号を一つ左の桁として追加
    ; ここでは rdi を計算用に使う
    inc rdx                         ; 桁数を一つ増やす

    mov rdi, ITOA_BUFSIZE       ; ASCII 文字列の先頭アドレスを再計算
    sub rdi, rdx
    lea rax, [itoa_buf + rdi]

    mov byte [rax], ASCII_MINUS     ; マイナス文字を書き込む

  .if_end:
  
  pop rdi

  ret


_start:
  mov rdi, 0xC0FFEE
  call itoa_i64

  mov r8, rax

  mov rax, 1      ; syscall #1 (write)
  mov rdi, 1      ; int fd
  mov rsi, r8     ; const void *buf
  ; mov rdx, rdx  ; size_t count
  syscall         ; rax <- ssize_t

  mov rax, 60     ; syscall #60 (exit)
  xor rdi, rdi    ; int status
  syscall         ; (void)