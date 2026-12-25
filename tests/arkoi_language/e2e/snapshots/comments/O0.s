.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/comments.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $03.0 @s32 = 0
	.loc 1 5 0
	mov eax, 0
	# $02.0 @s32 = 0
	mov eax, 0
	# $04.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $05.0 @s32 = 2
	mov eax, 2
	# arg @s32 1
	# arg @s32 2
	# $08.0 @s32 = call[arkoi] add, 2
	mov edi, 1
	mov esi, 2
	call "arkoi_add"
	# $09.0 @s32 = 3
	.loc 1 6 0
	mov ecx, 3
	# $10.0 @bool = neq @s32 $08.0, 3
	cmp eax, 3
	setne al
	# if $10.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# $12.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $13.0 @s32 = 2
	mov eax, 2
	# arg @s32 2
	# arg @s32 2
	# $16.0 @s32 = call[arkoi] add, 2
	mov edi, 2
	mov esi, 2
	call "arkoi_add"
	mov ecx, eax
	# $17.0 @s32 = 4
	.loc 1 8 0
	mov eax, 4
	# $18.0 @bool = neq @s32 $16.0, 4
	cmp ecx, 4
	setne al
	# if $18.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# $20.0 @s32 = 0
	.loc 1 13 0
	mov eax, 0
	# $02.1 @s32 = 0
	mov eax, 0
	# $02.2 @s32 = $02.1
	# goto L7
	jmp .LL7
.LL7:
	# $02.4 @s32 = $02.2
	mov ecx, eax
	# goto L4
	jmp .LL4
.LL4:
	# goto L8
	jmp .LL8
.LL8:
	# $21.0 @s32 = $02.4
	.loc 1 19 0
	mov edx, ecx
	# $22.0 @s32 = 0
	mov eax, 0
	# $23.0 @bool = gth @s32 $21.0, 0
	cmp edx, 0
	setg al
	# if $23.0 then L9 else L10
	test al, al
	jnz .LL9
	jmp .LL10
.LL10:
	# $25.0 @s32 = call[arkoi] print_nothing, 0
	.loc 1 21 0
	call "arkoi_print_nothing"
	# $26.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $27.0 @s32 = $01.1
	# ret $27.0
	leave
	ret
.LL9:
	# $24.0 @s32 = $02.4
	.loc 1 20 0
	mov eax, ecx
	# $01.2 @s32 = $24.0
	# $01.1 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL5:
	# $19.0 @s32 = 2
	.loc 1 10 0
	mov eax, 2
	# $02.3 @s32 = 2
	mov eax, 2
	# $02.2 @s32 = $02.3
	# goto L7
	jmp .LL7
.LL2:
	# $11.0 @s32 = 1
	.loc 1 7 0
	mov eax, 1
	# $02.5 @s32 = 1
	mov eax, 1
	# $02.4 @s32 = $02.5
	mov ecx, eax
	# goto L4
	jmp .LL4
.size "main", .-"main"

.global "arkoi_add"
.type "arkoi_add", @function
"arkoi_add":
	# $02.0 @s32 = $left.0
	mov eax, edi
	# $03.0 @s32 = $right.0
	mov ecx, esi
	# $04.0 @s32 = $02.0
	.loc 1 26 0
	# $05.0 @s32 = $03.0
	# $06.0 @s32 = add @s32 $04.0, $05.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# $01.0 @s32 = $06.0
	.loc 1 26 0
	mov eax, ecx
	# $08.0 @s32 = $01.0
	# ret $08.0
	ret
.LL13:
	# stop "The sum doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 78
	jmp .Lstop
.size "arkoi_add", .-"arkoi_add"

.global "arkoi_print_nothing"
.type "arkoi_print_nothing", @function
"arkoi_print_nothing":
	# $02.0 @s32 = 0
	.loc 1 30 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov eax, 0
	# ret 0
	mov eax, 0
	ret
.size "arkoi_print_nothing", .-"arkoi_print_nothing"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/comments.ark:26:12: The sum doesn't fit into @s32\012"
