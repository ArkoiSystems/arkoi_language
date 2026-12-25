.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/endless_loops.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] return_in_loop, 1
	.loc 1 2 0
	mov edi, 5
	call "arkoi_return_in_loop"
	# $06.0 @bool = neq @s32 $04.0, 10
	.loc 1 2 0
	cmp eax, 10
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 0
	# $10.0 @s32 = call[arkoi] return_in_branches, 1
	.loc 1 4 0
	mov edi, 0
	call "arkoi_return_in_branches"
	# $12.0 @bool = neq @s32 $10.0, 3
	.loc 1 4 0
	cmp eax, 3
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 7
	# $16.0 @s32 = call[arkoi] return_in_branches, 1
	.loc 1 6 0
	mov edi, 7
	call "arkoi_return_in_branches"
	# $18.0 @bool = neq @s32 $16.0, 7
	.loc 1 6 0
	cmp eax, 7
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 3
	# $22.0 @s32 = call[arkoi] return_in_inner_loop, 1
	.loc 1 8 0
	mov edi, 3
	call "arkoi_return_in_inner_loop"
	# $24.0 @bool = neq @s32 $22.0, 6
	.loc 1 8 0
	cmp eax, 6
	setne al
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 1
	# $28.0 @s32 = call[arkoi] loop_in_branch, 1
	.loc 1 10 0
	mov edi, 1
	call "arkoi_loop_in_branch"
	# $30.0 @bool = neq @s32 $28.0, 1
	.loc 1 10 0
	cmp eax, 1
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 4
	# $34.0 @s32 = call[arkoi] immediate_return, 1
	.loc 1 12 0
	mov edi, 4
	call "arkoi_immediate_return"
	# $36.0 @bool = neq @s32 $34.0, 4
	.loc 1 12 0
	cmp eax, 4
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @s32 5
	# $40.0 @s32 = call[arkoi] literal_condition, 1
	.loc 1 14 0
	mov edi, 5
	call "arkoi_literal_condition"
	# $42.0 @bool = neq @s32 $40.0, 5
	.loc 1 14 0
	cmp eax, 5
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @s32 0
	# $46.0 @s32 = call[arkoi] loop_in_single_block, 1
	.loc 1 16 0
	mov edi, 0
	call "arkoi_loop_in_single_block"
	# $48.0 @bool = neq @s32 $46.0, 0
	.loc 1 16 0
	cmp eax, 0
	setne al
	# if $48.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# $01.0 @s32 = 0
	.loc 1 18 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.8
	leave
	ret
.LL23:
	# $01.1 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL20:
	# $01.2 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL17:
	# $01.3 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL14:
	# $01.4 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL11:
	# $01.5 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL8:
	# $01.6 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL5:
	# $01.7 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL2:
	# $01.9 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.8 @s32 = $01.9
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_return_in_loop"
.type "arkoi_return_in_loop", @function
"arkoi_return_in_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $02.1 @s32 = $02.0
	# goto L28
	jmp .LL28
.LL28:
	# goto L29
	.loc 1 21 0
	jmp .LL29
.LL29:
	# $06.0 @s32 = add @s32 $02.1, 1
	.loc 1 22 0
	mov r10d, eax
	add r10d, 1
	mov edx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $02.2 @s32 = $06.0
	.loc 1 22 0
	mov ecx, edx
	# $10.0 @bool = equ @s32 $06.0, 10
	.loc 1 23 0
	cmp edx, 10
	sete al
	# if $10.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# $02.1 @s32 = $02.2
	mov eax, ecx
	# goto L28
	jmp .LL28
.LL33:
	# ret $06.0
	mov eax, edx
	ret
.LL31:
	# stop "The sum doesn't fit into @s32"
	.loc 1 22 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_return_in_loop", .-"arkoi_return_in_loop"

.global "arkoi_return_in_branches"
.type "arkoi_return_in_branches", @function
"arkoi_return_in_branches":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $02.1 @s32 = $02.0
	# goto L38
	jmp .LL38
.LL38:
	# goto L39
	.loc 1 28 0
	jmp .LL39
.LL39:
	# $06.0 @bool = gth @s32 $02.1, 2
	.loc 1 29 0
	cmp eax, 2
	setg cl
	# if $06.0 then L41 else L42
	test cl, cl
	jnz .LL41
	jmp .LL42
.LL42:
	# $10.0 @s32 = add @s32 $02.1, 1
	.loc 1 32 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $02.2 @s32 = $10.0
	.loc 1 32 0
	mov eax, ecx
	# $02.1 @s32 = $02.2
	# goto L38
	jmp .LL38
.LL44:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL41:
	# ret $02.1
	ret
.size "arkoi_return_in_branches", .-"arkoi_return_in_branches"

.global "arkoi_return_in_inner_loop"
.type "arkoi_return_in_inner_loop", @function
"arkoi_return_in_inner_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $02.2 @s32 = $02.0
	# goto L51
	jmp .LL51
.LL51:
	# $06.0 @bool = lth @s32 $02.2, 6
	.loc 1 36 0
	cmp eax, 6
	setl cl
	# if $06.0 then L52 else L53
	test cl, cl
	jnz .LL52
	jmp .LL53
.LL53:
	# ret $02.2
	ret
.LL52:
	# $09.0 @s32 = add @s32 $02.2, 1
	.loc 1 37 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $10.0 @bool = status overflow $09.0
	seto al
	# if $10.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $02.3 @s32 = $09.0
	.loc 1 37 0
	mov eax, ecx
	# $02.2 @s32 = $02.3
	# goto L51
	jmp .LL51
.LL54:
	# stop "The sum doesn't fit into @s32"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_return_in_inner_loop", .-"arkoi_return_in_inner_loop"

.global "arkoi_loop_in_branch"
.type "arkoi_loop_in_branch", @function
"arkoi_loop_in_branch":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $05.0 @bool = equ @s32 $02.0, 1
	.loc 1 43 0
	cmp ecx, 1
	sete al
	# if $05.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $09.0 @bool = equ @s32 $02.0, 2
	.loc 1 45 0
	cmp ecx, 2
	sete al
	# if $09.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# $02.1 @s32 = $02.0
	mov eax, ecx
	# goto L70
	jmp .LL70
.LL70:
	# goto L71
	.loc 1 49 0
	jmp .LL71
.LL71:
	# $15.0 @s32 = add @s32 $02.1, 1
	.loc 1 50 0
	add eax, 1
	# $16.0 @bool = status overflow $15.0
	seto cl
	# if $16.0 then L73 else L74
	test cl, cl
	jnz .LL73
	jmp .LL74
.LL74:
	# $02.2 @s32 = $15.0
	.loc 1 50 0
	# $02.1 @s32 = $02.2
	# goto L70
	jmp .LL70
.LL73:
	# stop "The sum doesn't fit into @s32"
	.loc 1 50 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 83
	jmp .Lstop
.LL64:
	# goto L67
	jmp .LL67
.LL67:
	# goto L67
	jmp .LL67
.LL61:
	# ret $02.0
	mov eax, ecx
	ret
.size "arkoi_loop_in_branch", .-"arkoi_loop_in_branch"

.global "arkoi_immediate_return"
.type "arkoi_immediate_return", @function
"arkoi_immediate_return":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# ret $02.0
	ret
.size "arkoi_immediate_return", .-"arkoi_immediate_return"

.global "arkoi_literal_condition"
.type "arkoi_literal_condition", @function
"arkoi_literal_condition":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# ret $02.0
	ret
.size "arkoi_literal_condition", .-"arkoi_literal_condition"

.global "arkoi_loop_in_single_block"
.type "arkoi_loop_in_single_block", @function
"arkoi_loop_in_single_block":
	# $02.0 @s32 = $n.0
	mov esi, edi
	# $03.0 @s32 = 1
	.loc 1 62 0
	mov eax, 1
	# $05.0 @s32 = 2
	.loc 1 63 0
	mov edx, 2
	# $09.0 @bool = equ @s32 $02.0, 0
	.loc 1 64 0
	cmp esi, 0
	sete cl
	# if $09.0 then L87 else L88
	test cl, cl
	jnz .LL87
	jmp .LL88
.LL88:
	# $05.1 @s32 = $05.0
	mov ecx, edx
	# $03.1 @s32 = $03.0
	mov edx, eax
	# $02.1 @s32 = $02.0
	# goto L90
	jmp .LL90
.LL90:
	# goto L91
	.loc 1 66 0
	jmp .LL91
.LL91:
	# $14.0 @s32 = add @s32 $03.1, $05.1
	.loc 1 67 0
	add edx, ecx
	# $15.0 @bool = status overflow $14.0
	seto al
	# if $15.0 then L93 else L94
	test al, al
	jnz .LL93
	jmp .LL94
.LL94:
	# $03.2 @s32 = $14.0
	.loc 1 67 0
	mov edi, edx
	# $18.0 @s32 = add @s32 $05.1, $02.1
	.loc 1 68 0
	add ecx, esi
	# $19.0 @bool = status overflow $18.0
	seto al
	# if $19.0 then L95 else L96
	test al, al
	jnz .LL95
	jmp .LL96
.LL96:
	# $05.2 @s32 = $18.0
	.loc 1 68 0
	# $22.0 @s32 = add @s32 $02.1, $14.0
	.loc 1 69 0
	mov r10d, esi
	add r10d, edx
	mov eax, r10d
	# $23.0 @bool = status overflow $22.0
	seto dl
	# if $23.0 then L97 else L98
	test dl, dl
	jnz .LL97
	jmp .LL98
.LL98:
	# $02.2 @s32 = $22.0
	.loc 1 69 0
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	mov edx, edi
	# $02.1 @s32 = $02.2
	mov esi, eax
	# goto L90
	jmp .LL90
.LL97:
	# stop "The sum doesn't fit into @s32"
	.loc 1 69 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 83
	jmp .Lstop
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 83
	jmp .Lstop
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 83
	jmp .Lstop
.LL87:
	# ret $02.0
	mov eax, esi
	ret
.size "arkoi_loop_in_single_block", .-"arkoi_loop_in_single_block"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/endless_loops.ark:22:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/endless_loops.ark:32:17: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/endless_loops.ark:37:17: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/endless_loops.ark:50:17: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/endless_loops.ark:69:13: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/endless_loops.ark:68:13: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/endless_loops.ark:67:13: The sum doesn't fit into @s32\012"
