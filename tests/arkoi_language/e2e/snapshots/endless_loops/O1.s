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
	# if $06.0 then L2 else L3
	jne .LL2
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
	# if $12.0 then L5 else L6
	jne .LL5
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
	# if $18.0 then L8 else L9
	jne .LL8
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
	# if $24.0 then L11 else L12
	jne .LL11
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
	# if $30.0 then L14 else L15
	jne .LL14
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
	# if $36.0 then L17 else L18
	jne .LL17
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
	# if $42.0 then L20 else L21
	jne .LL20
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
	# if $48.0 then L23 else L24
	jne .LL23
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
	# $03.1 @s32 = $02.0
	# goto L28
	jmp .LL28
.LL28:
	# goto L29
	.loc 1 22 0
	jmp .LL29
.LL29:
	# $08.0 @s32 = add @s32 $03.1, 1
	.loc 1 23 0
	mov r10d, eax
	add r10d, 1
	mov edx, r10d
	# $09.0 @bool = status overflow $08.0
	# if $09.0 then L31 else L32
	jo .LL31
	jmp .LL32
.LL32:
	# $03.2 @s32 = $08.0
	.loc 1 23 0
	mov ecx, edx
	# $12.0 @bool = equ @s32 $08.0, 10
	.loc 1 24 0
	cmp edx, 10
	# if $12.0 then L33 else L34
	je .LL33
	jmp .LL34
.LL34:
	# $03.1 @s32 = $03.2
	mov eax, ecx
	# goto L28
	jmp .LL28
.LL33:
	# ret $08.0
	mov eax, edx
	ret
.LL31:
	# stop "The sum doesn't fit into @s32"
	.loc 1 23 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_return_in_loop", .-"arkoi_return_in_loop"

.global "arkoi_return_in_branches"
.type "arkoi_return_in_branches", @function
"arkoi_return_in_branches":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $03.1 @s32 = $02.0
	mov ecx, eax
	# goto L38
	jmp .LL38
.LL38:
	# goto L39
	.loc 1 30 0
	jmp .LL39
.LL39:
	# $08.0 @bool = gth @s32 $03.1, 2
	.loc 1 31 0
	cmp ecx, 2
	# if $08.0 then L41 else L42
	jg .LL41
	jmp .LL42
.LL42:
	# $12.0 @s32 = add @s32 $03.1, 1
	.loc 1 34 0
	add ecx, 1
	# $13.0 @bool = status overflow $12.0
	# if $13.0 then L44 else L45
	jo .LL44
	jmp .LL45
.LL45:
	# $03.2 @s32 = $12.0
	.loc 1 34 0
	mov eax, ecx
	# $03.1 @s32 = $03.2
	mov ecx, eax
	# goto L38
	jmp .LL38
.LL44:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL41:
	# ret $03.1
	mov eax, ecx
	ret
.size "arkoi_return_in_branches", .-"arkoi_return_in_branches"

.global "arkoi_return_in_inner_loop"
.type "arkoi_return_in_inner_loop", @function
"arkoi_return_in_inner_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $03.2 @s32 = $02.0
	# goto L51
	jmp .LL51
.LL51:
	# $08.0 @bool = lth @s32 $03.2, 6
	.loc 1 39 0
	cmp eax, 6
	# if $08.0 then L52 else L53
	jl .LL52
	jmp .LL53
.LL53:
	# ret $03.2
	ret
.LL52:
	# $11.0 @s32 = add @s32 $03.2, 1
	.loc 1 40 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L54 else L55
	jo .LL54
	jmp .LL55
.LL55:
	# $03.3 @s32 = $11.0
	.loc 1 40 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	# goto L51
	jmp .LL51
.LL54:
	# stop "The sum doesn't fit into @s32"
	.loc 1 40 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_return_in_inner_loop", .-"arkoi_return_in_inner_loop"

.global "arkoi_loop_in_branch"
.type "arkoi_loop_in_branch", @function
"arkoi_loop_in_branch":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $07.0 @bool = equ @s32 $02.0, 1
	.loc 1 47 0
	cmp ecx, 1
	# if $07.0 then L61 else L62
	je .LL61
	jmp .LL62
.LL62:
	# $11.0 @bool = equ @s32 $02.0, 2
	.loc 1 49 0
	cmp ecx, 2
	# if $11.0 then L64 else L65
	je .LL64
	jmp .LL65
.LL65:
	# $03.1 @s32 = $02.0
	mov eax, ecx
	# goto L70
	jmp .LL70
.LL70:
	# goto L71
	.loc 1 53 0
	jmp .LL71
.LL71:
	# $17.0 @s32 = add @s32 $03.1, 1
	.loc 1 54 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $18.0 @bool = status overflow $17.0
	# if $18.0 then L73 else L74
	jo .LL73
	jmp .LL74
.LL74:
	# $03.2 @s32 = $17.0
	.loc 1 54 0
	mov eax, ecx
	# $03.1 @s32 = $03.2
	# goto L70
	jmp .LL70
.LL73:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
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
	mov eax, edi
	# $05.0 @s32 = 1
	.loc 1 67 0
	mov edx, 1
	# $07.0 @s32 = 2
	.loc 1 68 0
	mov ecx, 2
	# $11.0 @bool = equ @s32 $02.0, 0
	.loc 1 69 0
	cmp eax, 0
	# if $11.0 then L87 else L88
	je .LL87
	jmp .LL88
.LL88:
	# $07.1 @s32 = $07.0
	mov esi, ecx
	# $05.1 @s32 = $05.0
	# $03.1 @s32 = $02.0
	mov ecx, eax
	# goto L90
	jmp .LL90
.LL90:
	# goto L91
	.loc 1 71 0
	jmp .LL91
.LL91:
	# $16.0 @s32 = add @s32 $05.1, $07.1
	.loc 1 72 0
	mov r10d, edx
	add r10d, esi
	mov eax, r10d
	# $17.0 @bool = status overflow $16.0
	# if $17.0 then L93 else L94
	jo .LL93
	jmp .LL94
.LL94:
	# $05.2 @s32 = $16.0
	.loc 1 72 0
	mov edi, eax
	# $20.0 @s32 = add @s32 $07.1, $03.1
	.loc 1 73 0
	add esi, ecx
	# $21.0 @bool = status overflow $20.0
	# if $21.0 then L95 else L96
	jo .LL95
	jmp .LL96
.LL96:
	# $07.2 @s32 = $20.0
	.loc 1 73 0
	mov edx, esi
	# $24.0 @s32 = add @s32 $03.1, $16.0
	.loc 1 74 0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $25.0 @bool = status overflow $24.0
	# if $25.0 then L97 else L98
	jo .LL97
	jmp .LL98
.LL98:
	# $03.2 @s32 = $24.0
	.loc 1 74 0
	# $07.1 @s32 = $07.2
	mov esi, edx
	# $05.1 @s32 = $05.2
	mov edx, edi
	# $03.1 @s32 = $03.2
	mov ecx, eax
	# goto L90
	jmp .LL90
.LL97:
	# stop "The sum doesn't fit into @s32"
	.loc 1 74 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 83
	jmp .Lstop
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 73 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 83
	jmp .Lstop
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 72 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 83
	jmp .Lstop
.LL87:
	# ret $02.0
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
	.Ltext0: .string	"arkoi_language/e2e/programs/endless_loops.ark:23:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/endless_loops.ark:34:17: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/endless_loops.ark:40:17: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/endless_loops.ark:54:17: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/endless_loops.ark:74:13: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/endless_loops.ark:73:13: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/endless_loops.ark:72:13: The sum doesn't fit into @s32\012"
