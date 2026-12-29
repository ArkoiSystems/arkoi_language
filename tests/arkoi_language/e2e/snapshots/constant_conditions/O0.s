.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/constant_conditions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 1
	.loc 1 2 0
	mov eax, 1
	# arg @s32 1
	# $04.0 @s32 = call[arkoi] branches, 1
	mov edi, 1
	call "arkoi_branches"
	# $05.0 @s32 = 12
	.loc 1 2 0
	mov ecx, 12
	# $06.0 @bool = neq @s32 $04.0, 12
	cmp eax, 12
	# if $06.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $08.0 @s32 = 5
	.loc 1 4 0
	mov eax, 5
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] skipped_loop, 1
	mov edi, 5
	call "arkoi_skipped_loop"
	# $11.0 @s32 = 5
	.loc 1 4 0
	mov ecx, 5
	# $12.0 @bool = neq @s32 $10.0, 5
	cmp eax, 5
	# if $12.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $14.0 @s32 = 5
	.loc 1 6 0
	mov eax, 5
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] removed_assignment, 1
	mov edi, 5
	call "arkoi_removed_assignment"
	# $17.0 @s32 = 6
	.loc 1 6 0
	mov ecx, 6
	# $18.0 @bool = neq @s32 $16.0, 6
	cmp eax, 6
	# if $18.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $20.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# arg @s32 2
	# $22.0 @s32 = call[arkoi] removed_assignment, 1
	mov edi, 2
	call "arkoi_removed_assignment"
	# $23.0 @s32 = 3
	.loc 1 8 0
	mov ecx, 3
	# $24.0 @bool = neq @s32 $22.0, 3
	cmp eax, 3
	# if $24.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $26.0 @s32 = 7
	.loc 1 10 0
	mov eax, 7
	# arg @s32 7
	# $28.0 @s32 = call[arkoi] removed_loop, 1
	mov edi, 7
	call "arkoi_removed_loop"
	mov ecx, eax
	# $29.0 @s32 = 207
	.loc 1 10 0
	mov eax, 207
	# $30.0 @bool = neq @s32 $28.0, 207
	cmp ecx, 207
	# if $30.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $32.0 @s32 = 1
	.loc 1 12 0
	mov eax, 1
	# arg @s32 1
	# $34.0 @s32 = call[arkoi] removed_loop, 1
	mov edi, 1
	call "arkoi_removed_loop"
	# $35.0 @s32 = 401
	.loc 1 12 0
	mov ecx, 401
	# $36.0 @bool = neq @s32 $34.0, 401
	cmp eax, 401
	# if $36.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# $38.0 @s32 = 0
	.loc 1 14 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $39.0 @s32 = $01.6
	# ret $39.0
	leave
	ret
.LL17:
	# $37.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.7 @s32 = 1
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
	# $04.0 @s32 = $02.0
	.loc 1 17 0
	# $03.0 @s32 = $04.0
	mov ecx, eax
	# $05.0 @bool = 1
	.loc 1 18 0
	mov al, 1
	# goto L22
	jmp .LL22
.LL22:
	# $06.0 @s32 = $03.0
	.loc 1 19 0
	mov eax, ecx
	# $07.0 @s32 = 1
	mov ecx, 1
	# $08.0 @s32 = add @s32 $06.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $09.0 @bool = status overflow $08.0
	# if $09.0 then L25 else L26
	jo .LL25
	jmp .LL26
.LL26:
	# $03.6 @s32 = $08.0
	.loc 1 19 0
	mov eax, ecx
	# $03.2 @s32 = $03.6
	mov ecx, eax
	# $14.0 @bool = 0
	.loc 1 22 0
	mov al, 0
	# goto L30
	jmp .LL30
.LL30:
	# $19.0 @s32 = $03.2
	.loc 1 25 0
	mov eax, ecx
	# $20.0 @s32 = 10
	mov ecx, 10
	# $21.0 @s32 = add @s32 $19.0, 10
	add eax, 10
	# $22.0 @bool = status overflow $21.0
	# if $22.0 then L34 else L35
	jo .LL34
	jmp .LL35
.LL35:
	# $03.3 @s32 = $21.0
	.loc 1 25 0
	# $03.4 @s32 = $03.3
	# $23.0 @s32 = $03.4
	.loc 1 26 0
	# $01.0 @s32 = $23.0
	# $24.0 @s32 = $01.0
	# ret $24.0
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
	# $04.0 @s32 = $02.0
	.loc 1 29 0
	# $03.0 @s32 = $04.0
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# $05.0 @bool = 0
	.loc 1 30 0
	mov al, 0
	# $10.0 @s32 = $03.1
	.loc 1 32 0
	mov eax, ecx
	# $01.0 @s32 = $10.0
	# $11.0 @s32 = $01.0
	# ret $11.0
	ret
.size "arkoi_skipped_loop", .-"arkoi_skipped_loop"

.global "arkoi_removed_assignment"
.type "arkoi_removed_assignment", @function
"arkoi_removed_assignment":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 36 0
	# $03.0 @s32 = $04.0
	mov esi, eax
	# $05.0 @bool = 0
	.loc 1 37 0
	mov al, 0
	# goto L56
	jmp .LL56
.LL56:
	# $18.0 @bool = 0
	.loc 1 41 0
	mov al, 0
	# $19.0 @s32 = $03.0
	mov ecx, esi
	# $20.0 @s32 = 2
	mov edx, 2
	# $21.0 @bool = lth @s32 $19.0, 2
	cmp ecx, 2
	# $18.1 @bool = $18.0
	mov dl, al
	# if $21.0 then L60 else L61
	jl .LL60
	jmp .LL61
.LL61:
	# $25.0 @bool = $18.1
	.loc 1 41 0
	mov al, dl
	# if $25.0 then L57 else L58
	test al, al
	jne .LL57
	jmp .LL58
.LL58:
	# goto L47
	jmp .LL47
.LL47:
	# $03.1 @s32 = $03.0
	mov edx, esi
	# $27.0 @bool = 0
	.loc 1 43 0
	mov sil, 0
	# $28.0 @s32 = $03.1
	mov ecx, edx
	# $29.0 @s32 = 4
	mov eax, 4
	# $30.0 @bool = gth @s32 $28.0, 4
	cmp ecx, 4
	# if $30.0 then L65 else L66
	jg .LL65
	jmp .LL66
.LL66:
	# $31.0 @s32 = $03.1
	.loc 1 43 0
	mov eax, edx
	# $32.0 @s32 = 2
	mov ecx, 2
	# $33.0 @bool = equ @s32 $31.0, 2
	cmp eax, 2
	# $27.1 @bool = $27.0
	mov cl, sil
	# if $33.0 then L65 else L67
	je .LL65
	jmp .LL67
.LL67:
	# $34.0 @bool = $27.1
	.loc 1 43 0
	mov al, cl
	# if $34.0 then L62 else L63
	test al, al
	jne .LL62
	jmp .LL63
.LL63:
	# $03.2 @s32 = $03.1
	mov eax, edx
	# goto L64
	jmp .LL64
.LL64:
	# $39.0 @s32 = $03.2
	.loc 1 45 0
	# $01.1 @s32 = $39.0
	# $01.2 @s32 = $01.1
	# goto L44
	jmp .LL44
.LL44:
	# $40.0 @s32 = $01.2
	# ret $40.0
	ret
.LL62:
	# $35.0 @s32 = $03.1
	.loc 1 44 0
	mov eax, edx
	# $36.0 @s32 = 1
	mov ecx, 1
	# $37.0 @s32 = add @s32 $35.0, 1
	mov r10d, eax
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
	# $26.0 @s32 = $03.0
	.loc 1 42 0
	mov eax, esi
	# $01.0 @s32 = $26.0
	# $01.2 @s32 = $01.0
	# goto L44
	jmp .LL44
.LL60:
	# $22.0 @s32 = $03.0
	.loc 1 41 0
	mov ecx, esi
	# $23.0 @s32 = 3
	mov edx, 3
	# $24.0 @bool = neq @s32 $22.0, 3
	cmp ecx, 3
	# $18.1 @bool = $18.0
	mov dl, al
	# if $24.0 then L59 else L61
	jne .LL59
	jmp .LL61
.LL59:
	# $18.2 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $18.1 @bool = $18.2
	mov dl, al
	# goto L61
	jmp .LL61
.size "arkoi_removed_assignment", .-"arkoi_removed_assignment"

.global "arkoi_removed_loop"
.type "arkoi_removed_loop", @function
"arkoi_removed_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @bool = 1
	.loc 1 48 0
	mov al, 1
	# $04.0 @bool = 0
	.loc 1 49 0
	mov al, 0
	# $17.0 @bool = 1
	.loc 1 52 0
	mov al, 1
	# goto L87
	jmp .LL87
.LL87:
	# $18.0 @s32 = $02.0
	.loc 1 53 0
	mov edx, ecx
	# $19.0 @s32 = 6
	mov eax, 6
	# $20.0 @bool = gth @s32 $18.0, 6
	cmp edx, 6
	# if $20.0 then L89 else L90
	jg .LL89
	jmp .LL90
.LL90:
	# goto L91
	jmp .LL91
.LL91:
	# $25.0 @s32 = $02.0
	.loc 1 55 0
	# $26.0 @s32 = 400
	mov eax, 400
	# $27.0 @s32 = add @s32 $25.0, 400
	mov r10d, ecx
	add r10d, 400
	mov eax, r10d
	# $28.0 @bool = status overflow $27.0
	# if $28.0 then L94 else L95
	jo .LL94
	jmp .LL95
.LL95:
	# $01.0 @s32 = $27.0
	.loc 1 55 0
	# $01.2 @s32 = $01.0
	# goto L71
	jmp .LL71
.LL71:
	# $29.0 @s32 = $01.2
	# ret $29.0
	ret
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL89:
	# $21.0 @s32 = $02.0
	.loc 1 54 0
	# $22.0 @s32 = 200
	mov eax, 200
	# $23.0 @s32 = add @s32 $21.0, 200
	mov r10d, ecx
	add r10d, 200
	mov eax, r10d
	# $24.0 @bool = status overflow $23.0
	# if $24.0 then L92 else L93
	jo .LL92
	jmp .LL93
.LL93:
	# $01.1 @s32 = $23.0
	.loc 1 54 0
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
