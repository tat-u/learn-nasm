	.file	"hello_syscall.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"Hello, World!\n"
	.text
	.globl	main
	.type	main, @function

; main より上は察して読む

main:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	edx, 14
	lea	rax, .LC0[rip] 			; 引数の受け渡しは、C 言語のコード上の右から左、ということ？
	mov	rsi, rax						; 「LTR とは逆方向」でやっている気がするが常にこうなのか？
	mov	edi, 1
	call	write@PLT					; 案の定、include しているのでこうなる。C はシステムコールを「直接」叩いているわけではない！
	mov	eax, 0
	pop	rbp
	ret

	; 以降の行はメインの処理と関係ない

	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.2) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
