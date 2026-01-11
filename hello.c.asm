; # gcc -S -masm=intel -fno-asynchronous-unwind-tables で生成した GAS コードを NASM でコンパイル可能にするハンズオン


; ```
; .file "hello.c"
; .intel_syntax noprefix
; .text
; .section .rodata
;
; .LC0:
;  .string "Hello, World!"
;  .text
;  .globl main
;  .type main, @function
; ```


; メタデータ系が多いので、要点のみに絞る。つまり、ここまででは以下 2 点で OK
; - LC0 というラベルで、"Hello, World!" の固定データを宣言する
; - main はグローバルなラベルとする

; ただし、外部ライブラリを使う (puts は C の世界にある) ため、
; extern で外部関数 puts を呼び出せるようにする (C 言語で扱っているものと同等)

section .data
  LC0 db "Hello, World!"

section .text
	extern puts
	global main

; ```
; main:
;   endbr64
;   push rbp
;   mov rbp, rsp
;   lea rax, .LC0[rip]
;   mov rdi, rax
;   call puts@PLT
;   mov eax, 0
;   pop rbp
;   ret
; ```

; endbr64 は End Branch 64 を意味する、Intel の新しい CPU にある制御フロー保護用の命令だが、
; あまり重要ではないので無視してみる
; .ident .size .align なども一旦無視

; **出典不明** [rel LC0] でアドレスが相対化？される

; puts@PLT (procedure linkage table を参照して呼び出す) はそのままだと解釈してくれないので、NASM 特有の記法にしないといけない
; puts wrt ..plt に置き換える

main:
	endbr64

	push rbp
	mov rbp, rsp

  lea rax, [rel LC0]
  mov rdi, rax
  call puts wrt ..plt
  mov eax, 0

	pop rbp
	ret


; 後半は多分処理と関係ないので無視する
; コンパイラとバージョンを記録しておくことで、バグがあったときに誰かが見て特定できるようにするために情報が残されている

; ```
;   .size main, .-main
;   .ident "GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.2) 11.4.0"
;   .section .note.GNU-stack,"",@progbits
;   .section .note.gnu.property,"a"
;   .align 8
;   .long 1f - 0f
;   .long 4f - 1f
;   .long 5
;
; 0:
;   .string "GNU"
; 1:
;   .align 8
;   .long 0xc0000002
;   .long 3f - 2f
; 2:
;   .long 0x3
; 3:
;   .align 8
; 4:
; ```
