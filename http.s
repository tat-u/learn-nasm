	.file	"http.c"
	.text
	.section	.rodata
.LC0:
	.string	"socketerr\n"
.LC1:
	.string	"binderr\n"
.LC2:
	.string	"listenerr\n"
.LC3:
	.string	"accepterr\n"
	.align 8
.LC4:
	.string	"HTTP/1.1 200 OK\r\n\r\nHello from server!"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$1104, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$0, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	%eax, -1092(%rbp)
	cmpl	$0, -1092(%rbp)
	jns	.L2
	movl	$11, %edx
	leaq	.LC0(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	call	write@PLT
	movl	$1, %eax
	jmp	.L9
.L2:
	movl	$1, -1100(%rbp)
	leaq	-1100(%rbp), %rdx
	movl	-1092(%rbp), %eax
	movl	$4, %r8d
	movq	%rdx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movl	%eax, %edi
	call	setsockopt@PLT
	movw	$2, -1072(%rbp)
	movl	$0, -1068(%rbp)
	movl	$8080, %edi
	call	htons@PLT
	movw	%ax, -1070(%rbp)
	leaq	-1072(%rbp), %rcx
	movl	-1092(%rbp), %eax
	movl	$16, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	bind@PLT
	testl	%eax, %eax
	jns	.L4
	movl	$8, %edx
	leaq	.LC1(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	call	write@PLT
	movl	$1, %eax
	jmp	.L9
.L4:
	movl	-1092(%rbp), %eax
	movl	$3, %esi
	movl	%eax, %edi
	call	listen@PLT
	testl	%eax, %eax
	jns	.L5
	movl	$10, %edx
	leaq	.LC2(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	call	write@PLT
	movl	$1, %eax
	jmp	.L9
.L5:
	movl	$16, -1096(%rbp)
	leaq	-1096(%rbp), %rdx
	leaq	-1056(%rbp), %rcx
	movl	-1092(%rbp), %eax
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	accept@PLT
	movl	%eax, -1088(%rbp)
	cmpl	$0, -1088(%rbp)
	jns	.L6
	movl	$10, %edx
	leaq	.LC3(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	call	write@PLT
	jmp	.L5
.L6:
	leaq	-1040(%rbp), %rsi
	movl	-1088(%rbp), %eax
	movl	$0, %ecx
	movl	$1024, %edx
	movl	%eax, %edi
	call	recv@PLT
	movl	%eax, -1084(%rbp)
	cmpl	$0, -1084(%rbp)
	jle	.L8
	movl	-1084(%rbp), %eax
	movslq	%eax, %rdx
	leaq	-1040(%rbp), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	write@PLT
.L8:
	leaq	.LC4(%rip), %rax
	movq	%rax, -1080(%rbp)
	movq	-1080(%rbp), %rsi
	movl	-1088(%rbp), %eax
	movl	$0, %ecx
	movl	$37, %edx
	movl	%eax, %edi
	call	send@PLT
	movl	-1088(%rbp), %eax
	movl	%eax, %edi
	call	close@PLT
	jmp	.L5
.L9:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L10
	call	__stack_chk_fail@PLT
.L10:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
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
