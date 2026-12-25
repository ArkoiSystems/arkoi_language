.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/endless_loops.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 5
	.loc 1 2 0
	mov eax, 5
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] return_in_loop, 1
	mov edi, 5
	call "arkoi_return_in_loop"
	# $05.0 @s32 = 10
	.loc 1 2 0
	mov ecx, 10
	# $06.0 @bool = neq @s32 $04.0, 10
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
	# $08.0 @s32 = 0
	.loc 1 4 0
	mov eax, 0
	# arg @s32 0
	# $10.0 @s32 = call[arkoi] return_in_branches, 1
	mov edi, 0
	call "arkoi_return_in_branches"
	mov ecx, eax
	# $11.0 @s32 = 3
	.loc 1 4 0
	mov eax, 3
	# $12.0 @bool = neq @s32 $10.0, 3
	cmp ecx, 3
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $14.0 @s32 = 7
	.loc 1 6 0
	mov eax, 7
	# arg @s32 7
	# $16.0 @s32 = call[arkoi] return_in_branches, 1
	mov edi, 7
	call "arkoi_return_in_branches"
	# $17.0 @s32 = 7
	.loc 1 6 0
	mov ecx, 7
	# $18.0 @bool = neq @s32 $16.0, 7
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
	# $20.0 @s32 = 3
	.loc 1 8 0
	mov eax, 3
	# arg @s32 3
	# $22.0 @s32 = call[arkoi] return_in_inner_loop, 1
	mov edi, 3
	call "arkoi_return_in_inner_loop"
	# $23.0 @s32 = 6
	.loc 1 8 0
	mov ecx, 6
	# $24.0 @bool = neq @s32 $22.0, 6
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
	# $26.0 @s32 = 1
	.loc 1 10 0
	mov eax, 1
	# arg @s32 1
	# $28.0 @s32 = call[arkoi] loop_in_branch, 1
	mov edi, 1
	call "arkoi_loop_in_branch"
	# $29.0 @s32 = 1
	.loc 1 10 0
	mov ecx, 1
	# $30.0 @bool = neq @s32 $28.0, 1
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
	# $32.0 @s32 = 4
	.loc 1 12 0
	mov eax, 4
	# arg @s32 4
	# $34.0 @s32 = call[arkoi] immediate_return, 1
	mov edi, 4
	call "arkoi_immediate_return"
	# $35.0 @s32 = 4
	.loc 1 12 0
	mov ecx, 4
	# $36.0 @bool = neq @s32 $34.0, 4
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
	# $38.0 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# arg @s32 5
	# $40.0 @s32 = call[arkoi] literal_condition, 1
	mov edi, 5
	call "arkoi_literal_condition"
	mov ecx, eax
	# $41.0 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $42.0 @bool = neq @s32 $40.0, 5
	cmp ecx, 5
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $44.0 @s32 = 0
	.loc 1 16 0
	mov eax, 0
	# arg @s32 0
	# $46.0 @s32 = call[arkoi] loop_in_single_block, 1
	mov edi, 0
	call "arkoi_loop_in_single_block"
	mov ecx, eax
	# $47.0 @s32 = 0
	.loc 1 16 0
	mov eax, 0
	# $48.0 @bool = neq @s32 $46.0, 0
	cmp ecx, 0
	setne al
	# if $48.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# $50.0 @s32 = 0
	.loc 1 18 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $51.0 @s32 = $01.8
	# ret $51.0
	leave
	ret
.LL23:
	# $49.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL20:
	# $43.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.3 @s32 = 6
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.4 @s32 = 5
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.5 @s32 = 4
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.6 @s32 = 3
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.7 @s32 = 2
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.9 @s32 = 1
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
	mov ecx, eax
	# goto L28
	jmp .LL28
.LL28:
	# $03.0 @bool = 1
	.loc 1 21 0
	mov al, 1
	# goto L29
	jmp .LL29
.LL29:
	# $04.0 @s32 = $02.1
	.loc 1 22 0
	mov eax, ecx
	# $05.0 @s32 = 1
	mov ecx, 1
	# $06.0 @s32 = add @s32 $04.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $02.2 @s32 = $06.0
	.loc 1 22 0
	# $08.0 @s32 = $02.2
	.loc 1 23 0
	mov edx, ecx
	# $09.0 @s32 = 10
	mov eax, 10
	# $10.0 @bool = equ @s32 $08.0, 10
	cmp edx, 10
	sete al
	# if $10.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# $02.1 @s32 = $02.2
	# goto L28
	jmp .LL28
.LL33:
	# $11.0 @s32 = $02.2
	.loc 1 24 0
	mov eax, ecx
	# $01.0 @s32 = $11.0
	# $12.0 @s32 = $01.0
	# ret $12.0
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
	mov ecx, eax
	# goto L38
	jmp .LL38
.LL38:
	# $03.0 @bool = 1
	.loc 1 28 0
	mov al, 1
	# goto L39
	jmp .LL39
.LL39:
	# $04.0 @s32 = $02.1
	.loc 1 29 0
	mov eax, ecx
	# $05.0 @s32 = 2
	mov edx, 2
	# $06.0 @bool = gth @s32 $04.0, 2
	cmp eax, 2
	setg al
	# if $06.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $08.0 @s32 = $02.1
	.loc 1 32 0
	# $09.0 @s32 = 1
	mov eax, 1
	# $10.0 @s32 = add @s32 $08.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $11.0 @bool = status overflow $10.0
	seto cl
	# if $11.0 then L44 else L45
	test cl, cl
	jnz .LL44
	jmp .LL45
.LL45:
	# $02.2 @s32 = $10.0
	.loc 1 32 0
	# $02.1 @s32 = $02.2
	mov ecx, eax
	# goto L38
	jmp .LL38
.LL44:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL41:
	# $07.0 @s32 = $02.1
	.loc 1 30 0
	mov eax, ecx
	# $01.0 @s32 = $07.0
	# $12.0 @s32 = $01.0
	# ret $12.0
	ret
.size "arkoi_return_in_branches", .-"arkoi_return_in_branches"

.global "arkoi_return_in_inner_loop"
.type "arkoi_return_in_inner_loop", @function
"arkoi_return_in_inner_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $02.1 @s32 = $02.0
	mov ecx, eax
	# $03.0 @bool = 1
	.loc 1 35 0
	mov al, 1
	# $02.2 @s32 = $02.1
	mov edx, ecx
	# goto L51
	jmp .LL51
.LL51:
	# $04.0 @s32 = $02.2
	.loc 1 36 0
	mov eax, edx
	# $05.0 @s32 = 6
	mov ecx, 6
	# $06.0 @bool = lth @s32 $04.0, 6
	cmp eax, 6
	setl al
	# if $06.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $11.0 @bool = 1
	.loc 1 38 0
	mov al, 1
	# $12.0 @s32 = $02.2
	.loc 1 39 0
	mov eax, edx
	# $01.0 @s32 = $12.0
	# $13.0 @s32 = $01.0
	# ret $13.0
	ret
.LL52:
	# $07.0 @s32 = $02.2
	.loc 1 37 0
	mov eax, edx
	# $08.0 @s32 = 1
	mov ecx, 1
	# $09.0 @s32 = add @s32 $07.0, 1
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
	mov edx, eax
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
	mov edx, edi
	# $03.0 @s32 = $02.0
	.loc 1 43 0
	mov eax, edx
	# $04.0 @s32 = 1
	mov ecx, 1
	# $05.0 @bool = equ @s32 $03.0, 1
	cmp eax, 1
	sete al
	# if $05.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $07.0 @s32 = $02.0
	.loc 1 45 0
	mov ecx, edx
	# $08.0 @s32 = 2
	mov eax, 2
	# $09.0 @bool = equ @s32 $07.0, 2
	cmp ecx, 2
	sete al
	# if $09.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# $02.1 @s32 = $02.0
	mov eax, edx
	# goto L70
	jmp .LL70
.LL70:
	# $12.0 @bool = 1
	.loc 1 49 0
	mov cl, 1
	# goto L71
	jmp .LL71
.LL71:
	# $13.0 @s32 = $02.1
	.loc 1 50 0
	mov ecx, eax
	# $14.0 @s32 = 1
	mov eax, 1
	# $15.0 @s32 = add @s32 $13.0, 1
	add ecx, 1
	# $16.0 @bool = status overflow $15.0
	seto al
	# if $16.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# $02.2 @s32 = $15.0
	.loc 1 50 0
	mov eax, ecx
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
	# $10.0 @bool = 1
	.loc 1 46 0
	mov al, 1
	# $11.0 @s32 = 5
	.loc 1 47 0
	mov eax, 5
	# $02.3 @s32 = 5
	mov eax, 5
	# goto L67
	jmp .LL67
.LL61:
	# $06.0 @s32 = $02.0
	.loc 1 44 0
	mov eax, edx
	# $01.0 @s32 = $06.0
	# $17.0 @s32 = $01.0
	# ret $17.0
	ret
.size "arkoi_loop_in_branch", .-"arkoi_loop_in_branch"

.global "arkoi_immediate_return"
.type "arkoi_immediate_return", @function
"arkoi_immediate_return":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @bool = 1
	.loc 1 53 0
	mov al, 1
	# $04.0 @s32 = $02.0
	.loc 1 54 0
	mov eax, ecx
	# $01.0 @s32 = $04.0
	# $05.0 @s32 = $01.0
	# ret $05.0
	ret
.size "arkoi_immediate_return", .-"arkoi_immediate_return"

.global "arkoi_literal_condition"
.type "arkoi_literal_condition", @function
"arkoi_literal_condition":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @bool = 1
	.loc 1 57 0
	mov al, 1
	# $04.0 @s32 = $02.0
	.loc 1 58 0
	mov eax, ecx
	# $01.0 @s32 = $04.0
	# $05.0 @s32 = $01.0
	# ret $05.0
	ret
.size "arkoi_literal_condition", .-"arkoi_literal_condition"

.global "arkoi_loop_in_single_block"
.type "arkoi_loop_in_single_block", @function
"arkoi_loop_in_single_block":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $04.0 @s32 = 1
	.loc 1 62 0
	mov eax, 1
	# $03.0 @s32 = 1
	mov edi, 1
	# $06.0 @s32 = 2
	.loc 1 63 0
	mov eax, 2
	# $05.0 @s32 = 2
	mov esi, 2
	# $07.0 @s32 = $02.0
	.loc 1 64 0
	mov edx, ecx
	# $08.0 @s32 = 0
	mov eax, 0
	# $09.0 @bool = equ @s32 $07.0, 0
	cmp edx, 0
	sete al
	# if $09.0 then L87 else L88
	test al, al
	jnz .LL87
	jmp .LL88
.LL88:
	# $05.1 @s32 = $05.0
	# $03.1 @s32 = $03.0
	mov edx, edi
	# $02.1 @s32 = $02.0
	mov eax, ecx
	# goto L90
	jmp .LL90
.LL90:
	# $11.0 @bool = 1
	.loc 1 66 0
	mov cl, 1
	# goto L91
	jmp .LL91
.LL91:
	# $12.0 @s32 = $03.1
	.loc 1 67 0
	# $13.0 @s32 = $05.1
	mov ecx, esi
	# $14.0 @s32 = add @s32 $12.0, $13.0
	mov r10d, edx
	add r10d, ecx
	mov ecx, r10d
	# $15.0 @bool = status overflow $14.0
	seto dl
	# if $15.0 then L93 else L94
	test dl, dl
	jnz .LL93
	jmp .LL94
.LL94:
	# $03.2 @s32 = $14.0
	.loc 1 67 0
	mov edx, ecx
	# $16.0 @s32 = $05.1
	.loc 1 68 0
	# $17.0 @s32 = $02.1
	mov ecx, eax
	# $18.0 @s32 = add @s32 $16.0, $17.0
	add esi, ecx
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L95 else L96
	test cl, cl
	jnz .LL95
	jmp .LL96
.LL96:
	# $05.2 @s32 = $18.0
	.loc 1 68 0
	mov ecx, esi
	# $20.0 @s32 = $02.1
	.loc 1 69 0
	# $21.0 @s32 = $03.2
	mov esi, edx
	# $22.0 @s32 = add @s32 $20.0, $21.0
	add eax, esi
	# $23.0 @bool = status overflow $22.0
	seto sil
	# if $23.0 then L97 else L98
	test sil, sil
	jnz .LL97
	jmp .LL98
.LL98:
	# $02.2 @s32 = $22.0
	.loc 1 69 0
	# $05.1 @s32 = $05.2
	mov esi, ecx
	# $03.1 @s32 = $03.2
	# $02.1 @s32 = $02.2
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
	# $10.0 @s32 = $02.0
	.loc 1 65 0
	mov eax, ecx
	# $01.0 @s32 = $10.0
	# $24.0 @s32 = $01.0
	# ret $24.0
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
