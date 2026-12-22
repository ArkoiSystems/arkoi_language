.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/block_endings.ark"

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
	mov ecx, eax
	# $05.0 @s32 = 5
	.loc 1 2 0
	mov eax, 5
	# $06.0 @bool = neq @s32 $04.0, 5
	cmp ecx, 5
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $08.0 @s32 = 20
	.loc 1 4 0
	mov eax, 20
	# arg @s32 20
	# $10.0 @s32 = call[arkoi] return_in_loop, 1
	mov edi, 20
	call "arkoi_return_in_loop"
	# $11.0 @s32 = 99
	.loc 1 4 0
	mov ecx, 99
	# $12.0 @bool = neq @s32 $10.0, 99
	cmp eax, 99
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
	# $16.0 @s32 = call[arkoi] return_after_loop_body, 1
	mov edi, 5
	call "arkoi_return_after_loop_body"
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
	# $20.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# arg @s32 0
	# $22.0 @s32 = call[arkoi] loop_in_branches, 1
	mov edi, 0
	call "arkoi_loop_in_branches"
	mov ecx, eax
	# $23.0 @s32 = 10
	.loc 1 8 0
	mov eax, 10
	# $24.0 @bool = neq @s32 $22.0, 10
	cmp ecx, 10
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
	# $28.0 @s32 = call[arkoi] loop_in_branches, 1
	mov edi, 1
	call "arkoi_loop_in_branches"
	mov ecx, eax
	# $29.0 @s32 = 20
	.loc 1 10 0
	mov eax, 20
	# $30.0 @bool = neq @s32 $28.0, 20
	cmp ecx, 20
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $32.0 @s32 = 2
	.loc 1 12 0
	mov eax, 2
	# arg @s32 2
	# $34.0 @s32 = call[arkoi] loop_in_branches, 1
	mov edi, 2
	call "arkoi_loop_in_branches"
	# $35.0 @s32 = 2
	.loc 1 12 0
	mov ecx, 2
	# $36.0 @bool = neq @s32 $34.0, 2
	cmp eax, 2
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $38.0 @s32 = 10
	.loc 1 14 0
	mov eax, 10
	# arg @s32 10
	# $40.0 @s32 = call[arkoi] branch_ends_loop, 1
	mov edi, 10
	call "arkoi_branch_ends_loop"
	# $41.0 @s32 = 5
	.loc 1 14 0
	mov ecx, 5
	# $42.0 @bool = neq @s32 $40.0, 5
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
	# $44.0 @s32 = 4
	.loc 1 16 0
	mov eax, 4
	# arg @s32 4
	# $46.0 @s32 = call[arkoi] nested_loops, 1
	mov edi, 4
	call "arkoi_nested_loops"
	# $47.0 @s32 = 12
	.loc 1 16 0
	mov ecx, 12
	# $48.0 @bool = neq @s32 $46.0, 12
	cmp eax, 12
	setne al
	# if $48.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $50.0 @s32 = 1
	.loc 1 18 0
	mov eax, 1
	# arg @s32 1
	# $52.0 @s32 = call[arkoi] unreachable_code, 1
	mov edi, 1
	call "arkoi_unreachable_code"
	mov ecx, eax
	# $53.0 @s32 = 10
	.loc 1 18 0
	mov eax, 10
	# $54.0 @bool = neq @s32 $52.0, 10
	cmp ecx, 10
	setne al
	# if $54.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $56.0 @s32 = 2
	.loc 1 20 0
	mov eax, 2
	# arg @s32 2
	# $58.0 @s32 = call[arkoi] unreachable_code, 1
	mov edi, 2
	call "arkoi_unreachable_code"
	# $59.0 @s32 = 20
	.loc 1 20 0
	mov ecx, 20
	# $60.0 @bool = neq @s32 $58.0, 20
	cmp eax, 20
	setne al
	# if $60.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $62.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $63.0 @s32 = $01.10
	# ret $63.0
	leave
	ret
.LL29:
	# $61.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $55.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.2 @s32 = 9
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $49.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.3 @s32 = 8
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $43.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.5 @s32 = 6
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.6 @s32 = 5
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.7 @s32 = 4
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.8 @s32 = 3
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.9 @s32 = 2
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.11 @s32 = 1
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_return_in_loop"
.type "arkoi_return_in_loop", @function
"arkoi_return_in_loop":
	# $02.0 @s32 = $n.0
	mov edx, edi
	# goto L34
	jmp .LL34
.LL34:
	# $03.0 @s32 = $02.0
	.loc 1 26 0
	mov ecx, edx
	# $04.0 @s32 = 10
	mov eax, 10
	# $05.0 @bool = lth @s32 $03.0, 10
	cmp ecx, 10
	setl al
	# if $05.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $07.0 @s32 = 99
	.loc 1 28 0
	mov eax, 99
	# $01.0 @s32 = 99
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L33
	jmp .LL33
.LL33:
	# $08.0 @s32 = $01.1
	# ret $08.0
	ret
.LL35:
	# $06.0 @s32 = $02.0
	.loc 1 27 0
	mov eax, edx
	# $01.2 @s32 = $06.0
	# $01.1 @s32 = $01.2
	# goto L33
	jmp .LL33
.size "arkoi_return_in_loop", .-"arkoi_return_in_loop"

.global "arkoi_return_after_loop_body"
.type "arkoi_return_after_loop_body", @function
"arkoi_return_after_loop_body":
	# $02.0 @s32 = $n.0
	mov edx, edi
	# goto L39
	jmp .LL39
.LL39:
	# $03.0 @s32 = $02.0
	.loc 1 31 0
	mov ecx, edx
	# $04.0 @s32 = 10
	mov eax, 10
	# $05.0 @bool = lth @s32 $03.0, 10
	cmp ecx, 10
	setl al
	# if $05.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# $10.0 @s32 = 99
	.loc 1 34 0
	mov eax, 99
	# $01.0 @s32 = 99
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# $11.0 @s32 = $01.1
	# ret $11.0
	ret
.LL40:
	# $06.0 @s32 = $02.0
	.loc 1 32 0
	mov ecx, edx
	# $07.0 @s32 = 1
	mov eax, 1
	# $08.0 @s32 = add @s32 $06.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $02.1 @s32 = $08.0
	# $09.0 @s32 = $02.1
	.loc 1 33 0
	# $01.2 @s32 = $09.0
	# $01.1 @s32 = $01.2
	# goto L38
	jmp .LL38
.size "arkoi_return_after_loop_body", .-"arkoi_return_after_loop_body"

.global "arkoi_loop_in_branches"
.type "arkoi_loop_in_branches", @function
"arkoi_loop_in_branches":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $04.0 @s32 = $02.0
	.loc 1 38 0
	mov eax, ecx
	# $03.0 @s32 = $04.0
	mov edx, eax
	# $05.0 @s32 = $02.0
	.loc 1 39 0
	mov esi, ecx
	# $06.0 @s32 = 0
	mov eax, 0
	# $07.0 @bool = equ @s32 $05.0, 0
	cmp esi, 0
	sete al
	# if $07.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $14.0 @s32 = $02.0
	.loc 1 42 0
	# $15.0 @s32 = 1
	mov eax, 1
	# $16.0 @bool = equ @s32 $14.0, 1
	cmp ecx, 1
	sete al
	# if $16.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $03.1 @s32 = $03.0
	mov eax, edx
	# goto L52
	jmp .LL52
.LL52:
	# $03.4 @s32 = $03.1
	# goto L46
	jmp .LL46
.LL46:
	# $23.0 @s32 = $03.4
	.loc 1 45 0
	# $01.0 @s32 = $23.0
	# $24.0 @s32 = $01.0
	# ret $24.0
	ret
.LL50:
	# $03.2 @s32 = $03.0
	# goto L53
	jmp .LL53
.LL53:
	# $17.0 @s32 = $03.2
	.loc 1 43 0
	mov ecx, edx
	# $18.0 @s32 = 20
	mov eax, 20
	# $19.0 @bool = lth @s32 $17.0, 20
	cmp ecx, 20
	setl al
	# if $19.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $03.1 @s32 = $03.2
	mov eax, edx
	# goto L52
	jmp .LL52
.LL54:
	# $20.0 @s32 = $03.2
	.loc 1 44 0
	mov ecx, edx
	# $21.0 @s32 = 1
	mov eax, 1
	# $22.0 @s32 = add @s32 $20.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $03.3 @s32 = $22.0
	# $03.2 @s32 = $03.3
	mov edx, eax
	# goto L53
	jmp .LL53
.LL44:
	# $03.5 @s32 = $03.0
	mov ecx, edx
	# goto L47
	jmp .LL47
.LL47:
	# $08.0 @s32 = $03.5
	.loc 1 40 0
	mov eax, ecx
	# $09.0 @s32 = 10
	mov edx, 10
	# $10.0 @bool = lth @s32 $08.0, 10
	cmp eax, 10
	setl al
	# if $10.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# $03.4 @s32 = $03.5
	mov eax, ecx
	# goto L46
	jmp .LL46
.LL48:
	# $11.0 @s32 = $03.5
	.loc 1 41 0
	mov eax, ecx
	# $12.0 @s32 = 1
	mov ecx, 1
	# $13.0 @s32 = add @s32 $11.0, 1
	add eax, 1
	# $03.6 @s32 = $13.0
	# $03.5 @s32 = $03.6
	mov ecx, eax
	# goto L47
	jmp .LL47
.size "arkoi_loop_in_branches", .-"arkoi_loop_in_branches"

.global "arkoi_branch_ends_loop"
.type "arkoi_branch_ends_loop", @function
"arkoi_branch_ends_loop":
	# $02.0 @s32 = $limit.0
	mov edx, edi
	# $04.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov ecx, 0
	# $06.0 @s32 = 0
	.loc 1 50 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov esi, eax
	# $03.1 @s32 = $03.0
	# goto L58
	jmp .LL58
.LL58:
	# $07.0 @s32 = $05.1
	.loc 1 51 0
	mov edi, esi
	# $08.0 @s32 = $02.0
	mov eax, edx
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp edi, eax
	setl al
	# if $09.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $23.0 @s32 = $03.1
	.loc 1 55 0
	mov eax, ecx
	# $01.0 @s32 = $23.0
	# $24.0 @s32 = $01.0
	# ret $24.0
	ret
.LL59:
	# $10.0 @s32 = $05.1
	.loc 1 52 0
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	mov r10d, esi
	add r10d, 1
	mov eax, r10d
	# $05.2 @s32 = $12.0
	mov esi, eax
	# $13.0 @s32 = $05.2
	.loc 1 53 0
	mov edi, esi
	# $14.0 @s32 = 2
	mov eax, 2
	# $15.0 @s32 = div @s32 $13.0, 2
	mov r10, rax
	mov r11, rdx
	mov eax, edi
	cdq
	idiv DWORD PTR [rip + .Lint0]
	mov rdx, r11
	# $16.0 @s32 = 2
	mov edi, 2
	# $17.0 @s32 = mul @s32 $15.0, 2
	imul eax, 2
	# $18.0 @s32 = $05.2
	mov edi, esi
	# $19.0 @bool = equ @s32 $17.0, $18.0
	cmp eax, edi
	sete al
	# if $19.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $03.2 @s32 = $03.1
	mov eax, ecx
	# goto L63
	jmp .LL63
.LL63:
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	mov ecx, eax
	# goto L58
	jmp .LL58
.LL61:
	# $20.0 @s32 = $03.1
	.loc 1 54 0
	# $21.0 @s32 = 1
	mov eax, 1
	# $22.0 @s32 = add @s32 $20.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $03.3 @s32 = $22.0
	# $03.2 @s32 = $03.3
	# goto L63
	jmp .LL63
.size "arkoi_branch_ends_loop", .-"arkoi_branch_ends_loop"

.global "arkoi_nested_loops"
.type "arkoi_nested_loops", @function
"arkoi_nested_loops":
	# $02.0 @s32 = $n.0
	mov edx, edi
	# $04.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov esi, 0
	# $06.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov ecx, eax
	# $03.1 @s32 = $03.0
	mov edi, esi
	# goto L66
	jmp .LL66
.LL66:
	# $07.0 @s32 = $05.1
	.loc 1 60 0
	mov esi, ecx
	# $08.0 @s32 = $02.0
	mov eax, edx
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp esi, eax
	setl al
	# if $09.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# $24.0 @s32 = $03.1
	.loc 1 66 0
	mov eax, edi
	# $01.0 @s32 = $24.0
	# $25.0 @s32 = $01.0
	# ret $25.0
	ret
.LL67:
	# $10.0 @s32 = $05.1
	.loc 1 61 0
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $05.2 @s32 = $12.0
	mov esi, eax
	# $14.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $13.0 @s32 = 0
	mov eax, 0
	# $13.1 @s32 = $13.0
	mov ecx, eax
	# $03.2 @s32 = $03.1
	# goto L69
	jmp .LL69
.LL69:
	# $15.0 @s32 = $13.1
	.loc 1 63 0
	mov eax, ecx
	# $16.0 @s32 = 3
	mov r8d, 3
	# $17.0 @bool = lth @s32 $15.0, 3
	cmp eax, 3
	setl al
	# if $17.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# $05.1 @s32 = $05.2
	mov ecx, esi
	# $03.1 @s32 = $03.2
	# goto L66
	jmp .LL66
.LL70:
	# $18.0 @s32 = $13.1
	.loc 1 64 0
	mov eax, ecx
	# $19.0 @s32 = 1
	mov ecx, 1
	# $20.0 @s32 = add @s32 $18.0, 1
	add eax, 1
	# $13.2 @s32 = $20.0
	mov ecx, eax
	# $21.0 @s32 = $03.2
	.loc 1 65 0
	# $22.0 @s32 = 1
	mov eax, 1
	# $23.0 @s32 = add @s32 $21.0, 1
	mov r10d, edi
	add r10d, 1
	mov eax, r10d
	# $03.3 @s32 = $23.0
	# $13.1 @s32 = $13.2
	# $03.2 @s32 = $03.3
	mov edi, eax
	# goto L69
	jmp .LL69
.size "arkoi_nested_loops", .-"arkoi_nested_loops"

.global "arkoi_unreachable_code"
.type "arkoi_unreachable_code", @function
"arkoi_unreachable_code":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 70 0
	mov ecx, eax
	# $04.0 @s32 = 1
	mov eax, 1
	# $05.0 @bool = equ @s32 $03.0, 1
	cmp ecx, 1
	sete al
	# if $05.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# $07.0 @s32 = 20
	.loc 1 73 0
	mov eax, 20
	# $01.0 @s32 = 20
	mov eax, 20
	# $01.1 @s32 = $01.0
	# goto L73
	jmp .LL73
.LL73:
	# $08.0 @s32 = $01.1
	# ret $08.0
	ret
.LL74:
	# $06.0 @s32 = 10
	.loc 1 71 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L73
	jmp .LL73
.size "arkoi_unreachable_code", .-"arkoi_unreachable_code"

.section .data
	.Lint0: .long	2
