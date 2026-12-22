.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/simple.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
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
.size "main", .-"main"

.section .data
