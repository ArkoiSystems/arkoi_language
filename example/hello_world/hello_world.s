.intel_syntax noprefix
.file 1 "example/hello_world/hello_world.ark"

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
	# $02.0 @s32 = 0
	.loc 1 2 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov eax, 0
	# ret 0
	mov eax, 0
	ret
.size main, .-main

.section .data
