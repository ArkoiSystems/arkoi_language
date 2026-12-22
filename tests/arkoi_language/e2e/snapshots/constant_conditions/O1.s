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
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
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
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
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
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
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
	setne al
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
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
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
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
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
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
	# $06.0 @s32 = add @s32 $02.0, 1
	.loc 1 18 0
	add eax, 1
	# $16.0 @s32 = add @s32 $06.0, 10
	.loc 1 24 0
	add eax, 10
	# ret $16.0
	ret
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
	mov edx, edi
	# goto L44
	jmp .LL44
.LL44:
	# $15.0 @bool = 0
	.loc 1 38 0
	mov sil, 0
	# $18.0 @bool = lth @s32 $02.0, 2
	cmp edx, 2
	setl cl
	# $15.1 @bool = $15.0
	mov al, sil
	# if $18.0 then L48 else L49
	test cl, cl
	jnz .LL48
	jmp .LL49
.LL49:
	# if $15.1 then L45 else L46
	.loc 1 38 0
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# goto L37
	jmp .LL37
.LL37:
	# $02.1 @s32 = $02.0
	mov eax, edx
	# $24.0 @bool = 0
	.loc 1 40 0
	mov cl, 0
	# $27.0 @bool = gth @s32 $02.0, 4
	cmp edx, 4
	setg dl
	# if $27.0 then L53 else L54
	test dl, dl
	jnz .LL53
	jmp .LL54
.LL54:
	# $30.0 @bool = equ @s32 $02.1, 2
	.loc 1 40 0
	cmp eax, 2
	sete dl
	# $24.1 @bool = $24.0
	# if $30.0 then L53 else L55
	test dl, dl
	jnz .LL53
	jmp .LL55
.LL55:
	# if $24.1 then L50 else L51
	.loc 1 40 0
	test cl, cl
	jnz .LL50
	jmp .LL51
.LL51:
	# $02.2 @s32 = $02.1
	# goto L52
	jmp .LL52
.LL52:
	# $01.1 @s32 = $02.2
	.loc 1 42 0
	# $01.2 @s32 = $01.1
	# goto L34
	jmp .LL34
.LL34:
	# ret $01.2
	ret
.LL50:
	# $34.0 @s32 = add @s32 $02.1, 1
	.loc 1 41 0
	add eax, 1
	# $02.3 @s32 = $34.0
	# $02.2 @s32 = $02.3
	# goto L52
	jmp .LL52
.LL53:
	# $24.2 @bool = 1
	.loc 1 40 0
	mov cl, 1
	# $24.1 @bool = $24.2
	# goto L55
	jmp .LL55
.LL45:
	# $01.0 @s32 = $02.0
	.loc 1 39 0
	mov eax, edx
	# $01.2 @s32 = $01.0
	# goto L34
	jmp .LL34
.LL48:
	# $21.0 @bool = neq @s32 $02.0, 3
	.loc 1 38 0
	cmp edx, 3
	setne cl
	# $15.1 @bool = $15.0
	mov al, sil
	# if $21.0 then L47 else L49
	test cl, cl
	jnz .LL47
	jmp .LL49
.LL47:
	# $15.2 @bool = 1
	.loc 1 38 0
	mov al, 1
	# $15.1 @bool = $15.2
	# goto L49
	jmp .LL49
.size "arkoi_removed_assignment", .-"arkoi_removed_assignment"

.global "arkoi_removed_loop"
.type "arkoi_removed_loop", @function
"arkoi_removed_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L71
	.loc 1 49 0
	jmp .LL71
.LL71:
	# $19.0 @bool = gth @s32 $02.0, 6
	.loc 1 50 0
	cmp ecx, 6
	setg al
	# if $19.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# $25.0 @s32 = add @s32 $02.0, 400
	.loc 1 52 0
	mov r10d, ecx
	add r10d, 400
	mov eax, r10d
	# $01.0 @s32 = $25.0
	# $01.2 @s32 = $01.0
	# goto L57
	jmp .LL57
.LL57:
	# ret $01.2
	ret
.LL73:
	# $22.0 @s32 = add @s32 $02.0, 200
	.loc 1 51 0
	mov r10d, ecx
	add r10d, 200
	mov eax, r10d
	# $01.1 @s32 = $22.0
	# $01.2 @s32 = $01.1
	# goto L57
	jmp .LL57
.size "arkoi_removed_loop", .-"arkoi_removed_loop"

.section .data
