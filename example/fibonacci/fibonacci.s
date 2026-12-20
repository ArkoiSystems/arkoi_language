.intel_syntax noprefix
.file 1 "example/fibonacci/fibonacci.ark"

.section .text
.global _start
_start:
	call main
	mov rdi, rax
	mov rax, 60
	syscall

.global main
.type main, @function
main:
	enter 0, 0
	# $02.0 @u32 = 20
	.loc 1 2 0
	mov eax, 20
	# arg @u32 20
	# $04.0 @u32 = call fib, 1
	mov edi, 20
	call arkoi_fib
	# $01.0 @u32 = $04.0
	.loc 1 2 0
	# $05.0 @u32 = $01.0
	# ret $05.0
	leave
	ret
.size main, .-main

.global arkoi_fib
.type arkoi_fib, @function
arkoi_fib:
	enter 0, 0
	push rbx
	push r12
	# $02.0 @u32 = $n.0
	mov ebx, edi
	# $03.0 @u32 = $02.0
	.loc 1 6 0
	mov ecx, ebx
	# $04.0 @u32 = 1
	mov eax, 1
	# $05.0 @bool = loe @u32 $03.0, 1
	cmp ecx, 1
	setbe al
	# if $05.0 then L4 else L5
	test al, al
	jnz L4
	jmp L5
L5:
	# $07.0 @u32 = $02.0
	.loc 1 8 0
	mov ecx, ebx
	# $08.0 @u32 = 1
	mov eax, 1
	# $09.0 @u32 = sub @u32 $07.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# arg @u32 $09.0
	# $11.0 @u32 = call fib, 1
	mov edi, eax
	call arkoi_fib
	mov r12d, eax
	# $12.0 @u32 = $02.0
	.loc 1 8 0
	mov eax, ebx
	# $13.0 @u32 = 2
	mov ecx, 2
	# $14.0 @u32 = sub @u32 $12.0, 2
	sub eax, 2
	# arg @u32 $14.0
	# $16.0 @u32 = call fib, 1
	mov edi, eax
	call arkoi_fib
	# $17.0 @u32 = add @u32 $11.0, $16.0
	.loc 1 8 0
	mov r10d, r12d
	add r10d, eax
	mov eax, r10d
	# $01.0 @u32 = $17.0
	# $01.1 @u32 = $01.0
	# goto L3
	jmp L3
L3:
	# $18.0 @u32 = $01.1
	# ret $18.0
	pop r12
	pop rbx
	leave
	ret
L4:
	# $06.0 @u32 = $02.0
	.loc 1 7 0
	mov eax, ebx
	# $01.2 @u32 = $06.0
	# $01.1 @u32 = $01.2
	# goto L3
	jmp L3
.size arkoi_fib, .-arkoi_fib

.section .data
