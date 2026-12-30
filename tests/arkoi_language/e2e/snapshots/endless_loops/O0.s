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
	# if $06.0 then L2 else L3
	jne .LL2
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
	# if $12.0 then L5 else L6
	jne .LL5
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
	# if $18.0 then L8 else L9
	jne .LL8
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
	# if $24.0 then L11 else L12
	jne .LL11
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
	# if $30.0 then L14 else L15
	jne .LL14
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
	# if $36.0 then L17 else L18
	jne .LL17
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
	# if $42.0 then L20 else L21
	jne .LL20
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
	# if $48.0 then L23 else L24
	jne .LL23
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
	# $04.0 @s32 = $02.0
	.loc 1 21 0
	# $03.0 @s32 = $04.0
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# goto L28
	jmp .LL28
.LL28:
	# $05.0 @bool = 1
	.loc 1 22 0
	mov al, 1
	# goto L29
	jmp .LL29
.LL29:
	# $06.0 @s32 = $03.1
	.loc 1 23 0
	# $07.0 @s32 = 1
	mov eax, 1
	# $08.0 @s32 = add @s32 $06.0, 1
	add ecx, 1
	# $09.0 @bool = status overflow $08.0
	# if $09.0 then L31 else L32
	jo .LL31
	jmp .LL32
.LL32:
	# $03.2 @s32 = $08.0
	.loc 1 23 0
	# $10.0 @s32 = $03.2
	.loc 1 24 0
	mov eax, ecx
	# $11.0 @s32 = 10
	mov edx, 10
	# $12.0 @bool = equ @s32 $10.0, 10
	cmp eax, 10
	# if $12.0 then L33 else L34
	je .LL33
	jmp .LL34
.LL34:
	# $03.1 @s32 = $03.2
	# goto L28
	jmp .LL28
.LL33:
	# $13.0 @s32 = $03.2
	.loc 1 25 0
	mov eax, ecx
	# $01.0 @s32 = $13.0
	# $14.0 @s32 = $01.0
	# ret $14.0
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
	# $04.0 @s32 = $02.0
	.loc 1 29 0
	# $03.0 @s32 = $04.0
	# $03.1 @s32 = $03.0
	mov edx, eax
	# goto L38
	jmp .LL38
.LL38:
	# $05.0 @bool = 1
	.loc 1 30 0
	mov al, 1
	# goto L39
	jmp .LL39
.LL39:
	# $06.0 @s32 = $03.1
	.loc 1 31 0
	mov ecx, edx
	# $07.0 @s32 = 2
	mov eax, 2
	# $08.0 @bool = gth @s32 $06.0, 2
	cmp ecx, 2
	# if $08.0 then L41 else L42
	jg .LL41
	jmp .LL42
.LL42:
	# $10.0 @s32 = $03.1
	.loc 1 34 0
	mov eax, edx
	# $11.0 @s32 = 1
	mov ecx, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	add eax, 1
	# $13.0 @bool = status overflow $12.0
	# if $13.0 then L44 else L45
	jo .LL44
	jmp .LL45
.LL45:
	# $03.2 @s32 = $12.0
	.loc 1 34 0
	# $03.1 @s32 = $03.2
	mov edx, eax
	# goto L38
	jmp .LL38
.LL44:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL41:
	# $09.0 @s32 = $03.1
	.loc 1 32 0
	mov eax, edx
	# $01.0 @s32 = $09.0
	# $14.0 @s32 = $01.0
	# ret $14.0
	ret
.size "arkoi_return_in_branches", .-"arkoi_return_in_branches"

.global "arkoi_return_in_inner_loop"
.type "arkoi_return_in_inner_loop", @function
"arkoi_return_in_inner_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 37 0
	# $03.0 @s32 = $04.0
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# $05.0 @bool = 1
	.loc 1 38 0
	mov al, 1
	# $03.2 @s32 = $03.1
	mov edx, ecx
	# goto L51
	jmp .LL51
.LL51:
	# $06.0 @s32 = $03.2
	.loc 1 39 0
	mov eax, edx
	# $07.0 @s32 = 6
	mov ecx, 6
	# $08.0 @bool = lth @s32 $06.0, 6
	cmp eax, 6
	# if $08.0 then L52 else L53
	jl .LL52
	jmp .LL53
.LL53:
	# $13.0 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $14.0 @s32 = $03.2
	.loc 1 42 0
	mov eax, edx
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL52:
	# $09.0 @s32 = $03.2
	.loc 1 40 0
	mov ecx, edx
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 $09.0, 1
	add ecx, 1
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L54 else L55
	jo .LL54
	jmp .LL55
.LL55:
	# $03.3 @s32 = $11.0
	.loc 1 40 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	mov edx, eax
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
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 46 0
	# $03.0 @s32 = $04.0
	mov edx, eax
	# $05.0 @s32 = $03.0
	.loc 1 47 0
	mov eax, edx
	# $06.0 @s32 = 1
	mov ecx, 1
	# $07.0 @bool = equ @s32 $05.0, 1
	cmp eax, 1
	# if $07.0 then L61 else L62
	je .LL61
	jmp .LL62
.LL62:
	# $09.0 @s32 = $03.0
	.loc 1 49 0
	mov eax, edx
	# $10.0 @s32 = 2
	mov ecx, 2
	# $11.0 @bool = equ @s32 $09.0, 2
	cmp eax, 2
	# if $11.0 then L64 else L65
	je .LL64
	jmp .LL65
.LL65:
	# $03.1 @s32 = $03.0
	mov eax, edx
	# goto L70
	jmp .LL70
.LL70:
	# $14.0 @bool = 1
	.loc 1 53 0
	mov cl, 1
	# goto L71
	jmp .LL71
.LL71:
	# $15.0 @s32 = $03.1
	.loc 1 54 0
	mov ecx, eax
	# $16.0 @s32 = 1
	mov eax, 1
	# $17.0 @s32 = add @s32 $15.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $18.0 @bool = status overflow $17.0
	# if $18.0 then L73 else L74
	jo .LL73
	jmp .LL74
.LL74:
	# $03.2 @s32 = $17.0
	.loc 1 54 0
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
	# $12.0 @bool = 1
	.loc 1 50 0
	mov al, 1
	# $13.0 @s32 = 5
	.loc 1 51 0
	mov eax, 5
	# $03.3 @s32 = 5
	mov eax, 5
	# goto L67
	jmp .LL67
.LL61:
	# $08.0 @s32 = $03.0
	.loc 1 48 0
	mov eax, edx
	# $01.0 @s32 = $08.0
	# $19.0 @s32 = $01.0
	# ret $19.0
	ret
.size "arkoi_loop_in_branch", .-"arkoi_loop_in_branch"

.global "arkoi_immediate_return"
.type "arkoi_immediate_return", @function
"arkoi_immediate_return":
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
.size "arkoi_immediate_return", .-"arkoi_immediate_return"

.global "arkoi_literal_condition"
.type "arkoi_literal_condition", @function
"arkoi_literal_condition":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @bool = 1
	.loc 1 61 0
	mov al, 1
	# $04.0 @s32 = $02.0
	.loc 1 62 0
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
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 66 0
	# $03.0 @s32 = $04.0
	mov esi, eax
	# $06.0 @s32 = 1
	.loc 1 67 0
	mov eax, 1
	# $05.0 @s32 = 1
	mov edx, 1
	# $08.0 @s32 = 2
	.loc 1 68 0
	mov eax, 2
	# $07.0 @s32 = 2
	mov edi, 2
	# $09.0 @s32 = $03.0
	.loc 1 69 0
	mov eax, esi
	# $10.0 @s32 = 0
	mov ecx, 0
	# $11.0 @bool = equ @s32 $09.0, 0
	cmp eax, 0
	# if $11.0 then L87 else L88
	je .LL87
	jmp .LL88
.LL88:
	# $07.1 @s32 = $07.0
	mov ecx, edi
	# $05.1 @s32 = $05.0
	# $03.1 @s32 = $03.0
	# goto L90
	jmp .LL90
.LL90:
	# $13.0 @bool = 1
	.loc 1 71 0
	mov al, 1
	# goto L91
	jmp .LL91
.LL91:
	# $14.0 @s32 = $05.1
	.loc 1 72 0
	# $15.0 @s32 = $07.1
	mov eax, ecx
	# $16.0 @s32 = add @s32 $14.0, $15.0
	mov r10d, edx
	add r10d, eax
	mov eax, r10d
	# $17.0 @bool = status overflow $16.0
	# if $17.0 then L93 else L94
	jo .LL93
	jmp .LL94
.LL94:
	# $05.2 @s32 = $16.0
	.loc 1 72 0
	mov edx, eax
	# $18.0 @s32 = $07.1
	.loc 1 73 0
	# $19.0 @s32 = $03.1
	mov eax, esi
	# $20.0 @s32 = add @s32 $18.0, $19.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $21.0 @bool = status overflow $20.0
	# if $21.0 then L95 else L96
	jo .LL95
	jmp .LL96
.LL96:
	# $07.2 @s32 = $20.0
	.loc 1 73 0
	mov ecx, eax
	# $22.0 @s32 = $03.1
	.loc 1 74 0
	mov eax, esi
	# $23.0 @s32 = $05.2
	mov esi, edx
	# $24.0 @s32 = add @s32 $22.0, $23.0
	add eax, esi
	# $25.0 @bool = status overflow $24.0
	# if $25.0 then L97 else L98
	jo .LL97
	jmp .LL98
.LL98:
	# $03.2 @s32 = $24.0
	.loc 1 74 0
	# $07.1 @s32 = $07.2
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	mov esi, eax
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
	# $12.0 @s32 = $03.0
	.loc 1 70 0
	mov eax, esi
	# $01.0 @s32 = $12.0
	# $26.0 @s32 = $01.0
	# ret $26.0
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
