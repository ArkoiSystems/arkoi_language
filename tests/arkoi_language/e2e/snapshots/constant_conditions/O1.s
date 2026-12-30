.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/constant_conditions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 1
	# $04.0 @s32 = call[arkoi] branches, 1
	.loc 1 2 0
	mov edi, 1
	call "arkoi_branches"
	# $06.0 @bool = neq @s32 $04.0, 12
	.loc 1 2 0
	cmp eax, 12
	# if $06.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] skipped_loop, 1
	.loc 1 4 0
	mov edi, 5
	call "arkoi_skipped_loop"
	# $12.0 @bool = neq @s32 $10.0, 5
	.loc 1 4 0
	cmp eax, 5
	# if $12.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] removed_assignment, 1
	.loc 1 6 0
	mov edi, 5
	call "arkoi_removed_assignment"
	# $18.0 @bool = neq @s32 $16.0, 6
	.loc 1 6 0
	cmp eax, 6
	# if $18.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 2
	# $22.0 @s32 = call[arkoi] removed_assignment, 1
	.loc 1 8 0
	mov edi, 2
	call "arkoi_removed_assignment"
	# $24.0 @bool = neq @s32 $22.0, 3
	.loc 1 8 0
	cmp eax, 3
	# if $24.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 7
	# $28.0 @s32 = call[arkoi] removed_loop, 1
	.loc 1 10 0
	mov edi, 7
	call "arkoi_removed_loop"
	# $30.0 @bool = neq @s32 $28.0, 207
	.loc 1 10 0
	cmp eax, 207
	# if $30.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 1
	# $34.0 @s32 = call[arkoi] removed_loop, 1
	.loc 1 12 0
	mov edi, 1
	call "arkoi_removed_loop"
	# $36.0 @bool = neq @s32 $34.0, 401
	.loc 1 12 0
	cmp eax, 401
	# if $36.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# $01.0 @s32 = 0
	.loc 1 14 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.6
	leave
	ret
.LL17:
	# $01.1 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL14:
	# $01.2 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL11:
	# $01.3 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $01.4 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $01.5 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $01.7 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_branches"
.type "arkoi_branches", @function
"arkoi_branches":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# goto L22
	.loc 1 18 0
	jmp .LL22
.LL22:
	# $08.0 @s32 = add @s32 $02.0, 1
	.loc 1 19 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $09.0 @bool = status overflow $08.0
	# if $09.0 then L25 else L26
	jo .LL25
	jmp .LL26
.LL26:
	# goto L30
	.loc 1 22 0
	jmp .LL30
.LL30:
	# $21.0 @s32 = add @s32 $08.0, 10
	.loc 1 25 0
	mov r10d, ecx
	add r10d, 10
	mov eax, r10d
	# $22.0 @bool = status overflow $21.0
	# if $22.0 then L34 else L35
	jo .LL34
	jmp .LL35
.LL35:
	# ret $21.0
	ret
.LL34:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 89
	jmp .Lstop
.LL25:
	# stop "The sum doesn't fit into @s32"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_branches", .-"arkoi_branches"

.global "arkoi_skipped_loop"
.type "arkoi_skipped_loop", @function
"arkoi_skipped_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# ret $02.0
	ret
.size "arkoi_skipped_loop", .-"arkoi_skipped_loop"

.global "arkoi_removed_assignment"
.type "arkoi_removed_assignment", @function
"arkoi_removed_assignment":
	# $02.0 @s32 = $n.0
	mov esi, edi
	# goto L56
	jmp .LL56
.LL56:
	# $18.0 @bool = 0
	.loc 1 41 0
	mov cl, 0
	# $21.0 @bool = lth @s32 $02.0, 2
	cmp esi, 2
	# $18.1 @bool = $18.0
	mov al, cl
	# if $21.0 then L60 else L61
	jl .LL60
	jmp .LL61
.LL61:
	# if $18.1 then L57 else L58
	.loc 1 41 0
	test al, al
	jne .LL57
	jmp .LL58
.LL58:
	# goto L47
	jmp .LL47
.LL47:
	# $27.0 @bool = 0
	.loc 1 43 0
	mov cl, 0
	# $30.0 @bool = gth @s32 $02.0, 4
	cmp esi, 4
	# if $30.0 then L65 else L66
	jg .LL65
	jmp .LL66
.LL66:
	# $33.0 @bool = equ @s32 $02.0, 2
	.loc 1 43 0
	cmp esi, 2
	# $27.1 @bool = $27.0
	# if $33.0 then L65 else L67
	je .LL65
	jmp .LL67
.LL67:
	# if $27.1 then L62 else L63
	.loc 1 43 0
	test cl, cl
	jne .LL62
	jmp .LL63
.LL63:
	# $03.2 @s32 = $02.0
	mov eax, esi
	# goto L64
	jmp .LL64
.LL64:
	# $01.1 @s32 = $03.2
	.loc 1 45 0
	# $01.2 @s32 = $01.1
	# goto L44
	jmp .LL44
.LL44:
	# ret $01.2
	ret
.LL62:
	# $37.0 @s32 = add @s32 $02.0, 1
	.loc 1 44 0
	mov r10d, esi
	add r10d, 1
	mov ecx, r10d
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L68 else L69
	jo .LL68
	jmp .LL69
.LL69:
	# $03.3 @s32 = $37.0
	.loc 1 44 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	# goto L64
	jmp .LL64
.LL68:
	# stop "The sum doesn't fit into @s32"
	.loc 1 44 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 89
	jmp .Lstop
.LL65:
	# $27.2 @bool = 1
	.loc 1 43 0
	mov al, 1
	# $27.1 @bool = $27.2
	mov cl, al
	# goto L67
	jmp .LL67
.LL57:
	# $01.0 @s32 = $02.0
	.loc 1 42 0
	mov eax, esi
	# $01.2 @s32 = $01.0
	# goto L44
	jmp .LL44
.LL60:
	# $24.0 @bool = neq @s32 $02.0, 3
	.loc 1 41 0
	cmp esi, 3
	# $18.1 @bool = $18.0
	mov al, cl
	# if $24.0 then L59 else L61
	jne .LL59
	jmp .LL61
.LL59:
	# $18.2 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $18.1 @bool = $18.2
	# goto L61
	jmp .LL61
.size "arkoi_removed_assignment", .-"arkoi_removed_assignment"

.global "arkoi_removed_loop"
.type "arkoi_removed_loop", @function
"arkoi_removed_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L87
	.loc 1 52 0
	jmp .LL87
.LL87:
	# $20.0 @bool = gth @s32 $02.0, 6
	.loc 1 53 0
	cmp ecx, 6
	# if $20.0 then L89 else L90
	jg .LL89
	jmp .LL90
.LL90:
	# goto L91
	jmp .LL91
.LL91:
	# $27.0 @s32 = add @s32 $02.0, 400
	.loc 1 55 0
	add ecx, 400
	# $28.0 @bool = status overflow $27.0
	# if $28.0 then L94 else L95
	jo .LL94
	jmp .LL95
.LL95:
	# $01.2 @s32 = $27.0
	mov eax, ecx
	# goto L71
	.loc 1 55 0
	jmp .LL71
.LL71:
	# ret $01.2
	ret
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL89:
	# $23.0 @s32 = add @s32 $02.0, 200
	.loc 1 54 0
	add ecx, 200
	# $24.0 @bool = status overflow $23.0
	# if $24.0 then L92 else L93
	jo .LL92
	jmp .LL93
.LL93:
	# $01.1 @s32 = $23.0
	.loc 1 54 0
	mov eax, ecx
	# $01.2 @s32 = $01.1
	# goto L71
	jmp .LL71
.LL92:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_removed_loop", .-"arkoi_removed_loop"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/constant_conditions.ark:25:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/constant_conditions.ark:19:13: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/constant_conditions.ark:44:13: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/constant_conditions.ark:55:20: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/constant_conditions.ark:54:24: The sum doesn't fit into @s32\012"
