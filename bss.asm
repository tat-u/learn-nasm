; BSS セクションは実行時に動的に変化する値を格納するために使う
; .bss も .data も、除いて動作する場合は除いてよい
; .bss 以外で resb により未初期化のメモリを確保しようとするとエラーになる
; 同様に、.data 以外で初期値が与えられたメモリを確保しようとしてもエラーになる

section .bss
  wsp resb 4        ; work-space

section .text

global _start

_start:
  ; x86-64 アーキテクチャはリトルエンディアン
  ; マルチバイトの数値は逆順にメモリへ格納されてしまう
  ; なので、「逆順に読んだら所望のバイトが順に取り出されるような値」に変換する
  ; 値として格納したいならば、バイト単位で逆順にした値で格納しないといけない、と表現しても正しい
  
  mov r8, 0xF09F988A  ; 0xF09F988A          (8A 98 9F F0 00 00 00 00)
  bswap r8            ; 0x8A989FF000000000  (00 00 00 00 F0 9F 98 8A)
  shr r8, 32          ; 0x8A878FF0          (F0 9F 98 8A 00 00 00 00)
  mov [wsp], r8

  mov rax, 1        ; syscall #1 (write)
  mov rdi, 1        ; int fd
  lea rsi, [wsp]    ; const void *buf
  mov rdx, 4        ; size_t count
  syscall           ; rax <- ssize_t

  mov rax, 60       ; syscall #60 (exit)
  xor rdi, rdi      ; int status
  syscall           ; (void)
