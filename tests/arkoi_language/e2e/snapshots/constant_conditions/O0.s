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
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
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
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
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
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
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
	setne al
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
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
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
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
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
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
	mov ecx, edi
	# $03.0 @bool = 1
	.loc 1 17 0
	mov al, 1
	# goto L22
	jmp .LL22
.LL22:
	# $04.0 @s32 = $02.0
	.loc 1 18 0
	mov eax, ecx
	# $05.0 @s32 = 1
	mov ecx, 1
	# $06.0 @s32 = add @s32 $04.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# $02.6 @s32 = $06.0
	.loc 1 18 0
	mov eax, ecx
	# $02.2 @s32 = $02.6
	# $12.0 @bool = 0
	.loc 1 21 0
	mov cl, 0
	# goto L30
	jmp .LL30
.LL30:
	# $17.0 @s32 = $02.2
	.loc 1 24 0
	# $18.0 @s32 = 10
	mov ecx, 10
	# $19.0 @s32 = add @s32 $17.0, 10
	add eax, 10
	# $20.0 @bool = status overflow $19.0
	seto cl
	# if $20.0 then L34 else L35
	test cl, cl
	jnz .LL34
	jmp .LL35
.LL35:
	# $02.3 @s32 = $19.0
	.loc 1 24 0
	# $02.4 @s32 = $02.3
	# $21.0 @s32 = $02.4
	.loc 1 25 0
	# $01.0 @s32 = $21.0
	# $22.0 @s32 = $01.0
	# ret $22.0
	ret
.LL34:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 89
	jmp .Lstop
.LL25:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_branches", .-"arkoi_branches"

.global "arkoi_skipped_loop"
.type "arkoi_skipped_loop", @function
"arkoi_skipped_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $02.1 @s32 = $02.0
	mov ecx, eax
	# $03.0 @bool = 0
	.loc 1 28 0
	mov al, 0
	# $08.0 @s32 = $02.1
	.loc 1 30 0
	mov eax, ecx
	# $01.0 @s32 = $08.0
	# $09.0 @s32 = $01.0
	# ret $09.0
	ret
.size "arkoi_skipped_loop", .-"arkoi_skipped_loop"

.global "arkoi_removed_assignment"
.type "arkoi_removed_assignment", @function
"arkoi_removed_assignment":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @bool = 0
	.loc 1 34 0
	mov al, 0
	# goto L56
	jmp .LL56
.LL56:
	# $16.0 @bool = 0
	.loc 1 38 0
	mov sil, 0
	# $17.0 @s32 = $02.0
	mov edx, ecx
	# $18.0 @s32 = 2
	mov eax, 2
	# $19.0 @bool = lth @s32 $17.0, 2
	cmp edx, 2
	setl al
	# $16.1 @bool = $16.0
	mov dl, sil
	# if $19.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $23.0 @bool = $16.1
	.loc 1 38 0
	mov al, dl
	# if $23.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L47
	jmp .LL47
.LL47:
	# $02.1 @s32 = $02.0
	mov edx, ecx
	# $25.0 @bool = 0
	.loc 1 40 0
	mov sil, 0
	# $26.0 @s32 = $02.1
	mov eax, edx
	# $27.0 @s32 = 4
	mov ecx, 4
	# $28.0 @bool = gth @s32 $26.0, 4
	cmp eax, 4
	setg al
	# if $28.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# $29.0 @s32 = $02.1
	.loc 1 40 0
	mov eax, edx
	# $30.0 @s32 = 2
	mov ecx, 2
	# $31.0 @bool = equ @s32 $29.0, 2
	cmp eax, 2
	sete al
	# $25.1 @bool = $25.0
	mov cl, sil
	# if $31.0 then L65 else L67
	test al, al
	jnz .LL65
	jmp .LL67
.LL67:
	# $32.0 @bool = $25.1
	.loc 1 40 0
	mov al, cl
	# if $32.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# $02.2 @s32 = $02.1
	mov eax, edx
	# goto L64
	jmp .LL64
.LL64:
	# $37.0 @s32 = $02.2
	.loc 1 42 0
	# $01.1 @s32 = $37.0
	# $01.2 @s32 = $01.1
	# goto L44
	jmp .LL44
.LL44:
	# $38.0 @s32 = $01.2
	# ret $38.0
	ret
.LL62:
	# $33.0 @s32 = $02.1
	.loc 1 41 0
	mov eax, edx
	# $34.0 @s32 = 1
	mov ecx, 1
	# $35.0 @s32 = add @s32 $33.0, 1
	add eax, 1
	# $36.0 @bool = status overflow $35.0
	seto cl
	# if $36.0 then L68 else L69
	test cl, cl
	jnz .LL68
	jmp .LL69
.LL69:
	# $02.3 @s32 = $35.0
	.loc 1 41 0
	# $02.2 @s32 = $02.3
	# goto L64
	jmp .LL64
.LL68:
	# stop "The sum doesn't fit into @s32"
	.loc 1 41 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 89
	jmp .Lstop
.LL65:
	# $25.2 @bool = 1
	.loc 1 40 0
	mov al, 1
	# $25.1 @bool = $25.2
	mov cl, al
	# goto L67
	jmp .LL67
.LL57:
	# $24.0 @s32 = $02.0
	.loc 1 39 0
	mov eax, ecx
	# $01.0 @s32 = $24.0
	# $01.2 @s32 = $01.0
	# goto L44
	jmp .LL44
.LL60:
	# $20.0 @s32 = $02.0
	.loc 1 38 0
	mov edx, ecx
	# $21.0 @s32 = 3
	mov eax, 3
	# $22.0 @bool = neq @s32 $20.0, 3
	cmp edx, 3
	setne al
	# $16.1 @bool = $16.0
	mov dl, sil
	# if $22.0 then L59 else L61
	test al, al
	jnz .LL59
	jmp .LL61
.LL59:
	# $16.2 @bool = 1
	.loc 1 38 0
	mov al, 1
	# $16.1 @bool = $16.2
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
	.loc 1 45 0
	mov al, 1
	# $04.0 @bool = 0
	.loc 1 46 0
	mov al, 0
	# $17.0 @bool = 1
	.loc 1 49 0
	mov al, 1
	# goto L87
	jmp .LL87
.LL87:
	# $18.0 @s32 = $02.0
	.loc 1 50 0
	mov edx, ecx
	# $19.0 @s32 = 6
	mov eax, 6
	# $20.0 @bool = gth @s32 $18.0, 6
	cmp edx, 6
	setg al
	# if $20.0 then L89 else L90
	test al, al
	jnz .LL89
	jmp .LL90
.LL90:
	# goto L91
	jmp .LL91
.LL91:
	# $25.0 @s32 = $02.0
	.loc 1 52 0
	# $26.0 @s32 = 400
	mov eax, 400
	# $27.0 @s32 = add @s32 $25.0, 400
	mov r10d, ecx
	add r10d, 400
	mov eax, r10d
	# $28.0 @bool = status overflow $27.0
	seto cl
	# if $28.0 then L94 else L95
	test cl, cl
	jnz .LL94
	jmp .LL95
.LL95:
	# $01.0 @s32 = $27.0
	.loc 1 52 0
	# $01.2 @s32 = $01.0
	# goto L71
	jmp .LL71
.LL71:
	# $29.0 @s32 = $01.2
	# ret $29.0
	ret
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL89:
	# $21.0 @s32 = $02.0
	.loc 1 51 0
	# $22.0 @s32 = 200
	mov eax, 200
	# $23.0 @s32 = add @s32 $21.0, 200
	mov r10d, ecx
	add r10d, 200
	mov eax, r10d
	# $24.0 @bool = status overflow $23.0
	seto cl
	# if $24.0 then L92 else L93
	test cl, cl
	jnz .LL92
	jmp .LL93
.LL93:
	# $01.1 @s32 = $23.0
	.loc 1 51 0
	# $01.2 @s32 = $01.1
	# goto L71
	jmp .LL71
.LL92:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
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
	.Ltext0: .string	"arkoi_language/e2e/programs/constant_conditions.ark:24:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/constant_conditions.ark:18:13: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/constant_conditions.ark:41:13: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/constant_conditions.ark:52:20: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/constant_conditions.ark:51:24: The sum doesn't fit into @s32\012"
