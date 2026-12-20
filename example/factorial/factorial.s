.intel_syntax noprefix
.file 1 "example/factorial/factorial.ark"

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
	enter 8, 0
	push rbx
	# $02.0 @u32 = 7
	.loc 1 2 0
	mov eax, 7
	# arg @u32 7
	# $04.0 @u32 = call factorial_recursive, 1
	mov edi, 7
	call arkoi_factorial_recursive
	mov ebx, eax
	# $05.0 @u32 = 7
	.loc 1 2 0
	mov eax, 7
	# arg @u32 7
	# $07.0 @u32 = call factorial_while, 1
	mov edi, 7
	call arkoi_factorial_while
	# $08.0 @u32 = sub @u32 $04.0, $07.0
	.loc 1 2 0
	mov r10d, ebx
	sub r10d, eax
	mov eax, r10d
	# $01.0 @u32 = $08.0
	# $09.0 @u32 = $01.0
	# ret $09.0
	pop rbx
	leave
	ret
.size main, .-main

.global arkoi_factorial_recursive
.type arkoi_factorial_recursive, @function
arkoi_factorial_recursive:
	enter 8, 0
	push rbx
	# $02.0 @u32 = $n.0
	mov edx, edi
	# $03.0 @u32 = $02.0
	.loc 1 5 0
	mov ecx, edx
	# $04.0 @u32 = 1
	mov eax, 1
	# $05.0 @bool = equ @u32 $03.0, 1
	cmp ecx, 1
	sete al
	# if $05.0 then L4 else L5
	test al, al
	jnz L4
	jmp L5
L5:
	# $07.0 @u32 = $02.0
	.loc 1 8 0
	mov ebx, edx
	# $08.0 @u32 = $02.0
	mov ecx, edx
	# $09.0 @u32 = 1
	mov eax, 1
	# $10.0 @u32 = sub @u32 $08.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# arg @u32 $10.0
	# $12.0 @u32 = call factorial_recursive, 1
	mov edi, eax
	call arkoi_factorial_recursive
	# $13.0 @u32 = mul @u32 $07.0, $12.0
	.loc 1 8 0
	mov r10d, ebx
	imul r10d, eax
	mov eax, r10d
	# $01.0 @u32 = $13.0
	# $01.1 @u32 = $01.0
	# goto L3
	jmp L3
L3:
	# $14.0 @u32 = $01.1
	# ret $14.0
	pop rbx
	leave
	ret
L4:
	# $06.0 @u32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.2 @u32 = 1
	mov eax, 1
	# $01.1 @u32 = $01.2
	# goto L3
	jmp L3
.size arkoi_factorial_recursive, .-arkoi_factorial_recursive

.global arkoi_factorial_while
.type arkoi_factorial_while, @function
arkoi_factorial_while:
	# $02.0 @u32 = $n.0
	mov ecx, edi
	# $04.0 @u32 = 1
	.loc 1 11 0
	mov eax, 1
	# $03.0 @u32 = 1
	mov eax, 1
	# $03.1 @u32 = $03.0
	mov edx, eax
	# $02.1 @u32 = $02.0
	mov esi, ecx
	# goto L9
	jmp L9
L9:
	# $05.0 @u32 = $02.1
	.loc 1 12 0
	mov eax, esi
	# $06.0 @u32 = 0
	mov ecx, 0
	# $07.0 @bool = neq @u32 $05.0, 0
	cmp eax, 0
	setne al
	# if $07.0 then L10 else L11
	test al, al
	jnz L10
	jmp L11
L11:
	# $14.0 @u32 = $03.1
	.loc 1 15 0
	mov eax, edx
	# $01.0 @u32 = $14.0
	# $15.0 @u32 = $01.0
	# ret $15.0
	ret
L10:
	# $08.0 @u32 = $03.1
	.loc 1 13 0
	mov eax, edx
	# $09.0 @u32 = $02.1
	mov ecx, esi
	# $10.0 @u32 = mul @u32 $08.0, $09.0
	imul eax, ecx
	# $03.2 @u32 = $10.0
	mov ecx, eax
	# $11.0 @u32 = $02.1
	.loc 1 14 0
	mov edx, esi
	# $12.0 @u32 = 1
	mov eax, 1
	# $13.0 @u32 = sub @u32 $11.0, 1
	mov r10d, edx
	sub r10d, 1
	mov eax, r10d
	# $02.2 @u32 = $13.0
	# $03.1 @u32 = $03.2
	mov edx, ecx
	# $02.1 @u32 = $02.2
	mov esi, eax
	# goto L9
	jmp L9
.size arkoi_factorial_while, .-arkoi_factorial_while

.section .data
