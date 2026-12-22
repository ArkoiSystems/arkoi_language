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
	mov eax, edi
	# $03.0 @bool = 1
	.loc 1 17 0
	mov cl, 1
	# $04.0 @s32 = $02.0
	.loc 1 18 0
	# $05.0 @s32 = 1
	mov ecx, 1
	# $06.0 @s32 = add @s32 $04.0, 1
	add eax, 1
	# $02.6 @s32 = $06.0
	# $02.2 @s32 = $02.6
	mov ecx, eax
	# $10.0 @bool = 0
	.loc 1 21 0
	mov al, 0
	# $14.0 @s32 = $02.2
	.loc 1 24 0
	mov eax, ecx
	# $15.0 @s32 = 10
	mov ecx, 10
	# $16.0 @s32 = add @s32 $14.0, 10
	add eax, 10
	# $02.3 @s32 = $16.0
	# $02.4 @s32 = $02.3
	# $17.0 @s32 = $02.4
	.loc 1 25 0
	# $01.0 @s32 = $17.0
	# $18.0 @s32 = $01.0
	# ret $18.0
	ret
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
	# $07.0 @s32 = $02.1
	.loc 1 30 0
	mov eax, ecx
	# $01.0 @s32 = $07.0
	# $08.0 @s32 = $01.0
	# ret $08.0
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
	# goto L44
	jmp .LL44
.LL44:
	# $15.0 @bool = 0
	.loc 1 38 0
	mov sil, 0
	# $16.0 @s32 = $02.0
	mov eax, ecx
	# $17.0 @s32 = 2
	mov edx, 2
	# $18.0 @bool = lth @s32 $16.0, 2
	cmp eax, 2
	setl dl
	# $15.1 @bool = $15.0
	mov al, sil
	# if $18.0 then L48 else L49
	test dl, dl
	jnz .LL48
	jmp .LL49
.LL49:
	# $22.0 @bool = $15.1
	.loc 1 38 0
	# if $22.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# goto L37
	jmp .LL37
.LL37:
	# $02.1 @s32 = $02.0
	# $24.0 @bool = 0
	.loc 1 40 0
	mov dl, 0
	# $25.0 @s32 = $02.1
	mov esi, ecx
	# $26.0 @s32 = 4
	mov eax, 4
	# $27.0 @bool = gth @s32 $25.0, 4
	cmp esi, 4
	setg al
	# if $27.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $28.0 @s32 = $02.1
	.loc 1 40 0
	mov eax, ecx
	# $29.0 @s32 = 2
	mov esi, 2
	# $30.0 @bool = equ @s32 $28.0, 2
	cmp eax, 2
	sete sil
	# $24.1 @bool = $24.0
	mov al, dl
	# if $30.0 then L53 else L55
	test sil, sil
	jnz .LL53
	jmp .LL55
.LL55:
	# $31.0 @bool = $24.1
	.loc 1 40 0
	# if $31.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $02.2 @s32 = $02.1
	mov eax, ecx
	# goto L52
	jmp .LL52
.LL52:
	# $35.0 @s32 = $02.2
	.loc 1 42 0
	# $01.1 @s32 = $35.0
	# $01.2 @s32 = $01.1
	# goto L34
	jmp .LL34
.LL34:
	# $36.0 @s32 = $01.2
	# ret $36.0
	ret
.LL50:
	# $32.0 @s32 = $02.1
	.loc 1 41 0
	# $33.0 @s32 = 1
	mov eax, 1
	# $34.0 @s32 = add @s32 $32.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $02.3 @s32 = $34.0
	# $02.2 @s32 = $02.3
	# goto L52
	jmp .LL52
.LL53:
	# $24.2 @bool = 1
	.loc 1 40 0
	mov al, 1
	# $24.1 @bool = $24.2
	# goto L55
	jmp .LL55
.LL45:
	# $23.0 @s32 = $02.0
	.loc 1 39 0
	mov eax, ecx
	# $01.0 @s32 = $23.0
	# $01.2 @s32 = $01.0
	# goto L34
	jmp .LL34
.LL48:
	# $19.0 @s32 = $02.0
	.loc 1 38 0
	mov edx, ecx
	# $20.0 @s32 = 3
	mov eax, 3
	# $21.0 @bool = neq @s32 $19.0, 3
	cmp edx, 3
	setne dl
	# $15.1 @bool = $15.0
	mov al, sil
	# if $21.0 then L47 else L49
	test dl, dl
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
	# $03.0 @bool = 1
	.loc 1 45 0
	mov al, 1
	# $04.0 @bool = 0
	.loc 1 46 0
	mov al, 0
	# $16.0 @bool = 1
	.loc 1 49 0
	mov al, 1
	# goto L71
	jmp .LL71
.LL71:
	# $17.0 @s32 = $02.0
	.loc 1 50 0
	mov eax, ecx
	# $18.0 @s32 = 6
	mov edx, 6
	# $19.0 @bool = gth @s32 $17.0, 6
	cmp eax, 6
	setg al
	# if $19.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# $23.0 @s32 = $02.0
	.loc 1 52 0
	mov eax, ecx
	# $24.0 @s32 = 400
	mov ecx, 400
	# $25.0 @s32 = add @s32 $23.0, 400
	add eax, 400
	# $01.0 @s32 = $25.0
	# $01.2 @s32 = $01.0
	# goto L57
	jmp .LL57
.LL57:
	# $26.0 @s32 = $01.2
	# ret $26.0
	ret
.LL73:
	# $20.0 @s32 = $02.0
	.loc 1 51 0
	mov eax, ecx
	# $21.0 @s32 = 200
	mov ecx, 200
	# $22.0 @s32 = add @s32 $20.0, 200
	add eax, 200
	# $01.1 @s32 = $22.0
	# $01.2 @s32 = $01.1
	# goto L57
	jmp .LL57
.size "arkoi_removed_loop", .-"arkoi_removed_loop"

.section .data
