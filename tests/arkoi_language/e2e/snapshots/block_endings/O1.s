.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/block_endings.ark"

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
	# $06.0 @bool = neq @s32 $04.0, 5
	.loc 1 2 0
	cmp eax, 5
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 20
	# $10.0 @s32 = call[arkoi] return_in_loop, 1
	.loc 1 4 0
	mov edi, 20
	call "arkoi_return_in_loop"
	# $12.0 @bool = neq @s32 $10.0, 99
	.loc 1 4 0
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
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] return_after_loop_body, 1
	.loc 1 6 0
	mov edi, 5
	call "arkoi_return_after_loop_body"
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
	# arg @s32 0
	# $22.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 8 0
	mov edi, 0
	call "arkoi_loop_in_branches"
	# $24.0 @bool = neq @s32 $22.0, 10
	.loc 1 8 0
	cmp eax, 10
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
	# $28.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 10 0
	mov edi, 1
	call "arkoi_loop_in_branches"
	# $30.0 @bool = neq @s32 $28.0, 20
	.loc 1 10 0
	cmp eax, 20
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 2
	# $34.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 12 0
	mov edi, 2
	call "arkoi_loop_in_branches"
	# $36.0 @bool = neq @s32 $34.0, 2
	.loc 1 12 0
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
	# arg @s32 10
	# $40.0 @s32 = call[arkoi] branch_ends_loop, 1
	.loc 1 14 0
	mov edi, 10
	call "arkoi_branch_ends_loop"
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
	# arg @s32 4
	# $46.0 @s32 = call[arkoi] nested_loops, 1
	.loc 1 16 0
	mov edi, 4
	call "arkoi_nested_loops"
	# $48.0 @bool = neq @s32 $46.0, 12
	.loc 1 16 0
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
	# arg @s32 1
	# $52.0 @s32 = call[arkoi] unreachable_code, 1
	.loc 1 18 0
	mov edi, 1
	call "arkoi_unreachable_code"
	# $54.0 @bool = neq @s32 $52.0, 10
	.loc 1 18 0
	cmp eax, 10
	setne al
	# if $54.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @s32 2
	# $58.0 @s32 = call[arkoi] unreachable_code, 1
	.loc 1 20 0
	mov edi, 2
	call "arkoi_unreachable_code"
	# $60.0 @bool = neq @s32 $58.0, 20
	.loc 1 20 0
	cmp eax, 20
	setne al
	# if $60.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $01.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.10
	leave
	ret
.LL29:
	# $01.1 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $01.2 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $01.3 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $01.4 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $01.5 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $01.6 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $01.7 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $01.8 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $01.9 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $01.11 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_return_in_loop"
.type "arkoi_return_in_loop", @function
"arkoi_return_in_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L34
	jmp .LL34
.LL34:
	# $05.0 @bool = lth @s32 $02.0, 10
	.loc 1 26 0
	cmp ecx, 10
	setl al
	# if $05.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $01.0 @s32 = 99
	.loc 1 28 0
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L33
	jmp .LL33
.LL33:
	# ret $01.1
	ret
.LL35:
	# $01.2 @s32 = $02.0
	.loc 1 27 0
	mov eax, ecx
	# $01.1 @s32 = $01.2
	# goto L33
	jmp .LL33
.size "arkoi_return_in_loop", .-"arkoi_return_in_loop"

.global "arkoi_return_after_loop_body"
.type "arkoi_return_after_loop_body", @function
"arkoi_return_after_loop_body":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L39
	jmp .LL39
.LL39:
	# $05.0 @bool = lth @s32 $02.0, 10
	.loc 1 31 0
	cmp ecx, 10
	setl al
	# if $05.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# $01.0 @s32 = 99
	.loc 1 34 0
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# ret $01.1
	ret
.LL40:
	# $08.0 @s32 = add @s32 $02.0, 1
	.loc 1 32 0
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $01.2 @s32 = $08.0
	.loc 1 33 0
	# $01.1 @s32 = $01.2
	# goto L38
	jmp .LL38
.size "arkoi_return_after_loop_body", .-"arkoi_return_after_loop_body"

.global "arkoi_loop_in_branches"
.type "arkoi_loop_in_branches", @function
"arkoi_loop_in_branches":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 38 0
	mov edx, eax
	# $07.0 @bool = equ @s32 $02.0, 0
	.loc 1 39 0
	cmp eax, 0
	sete cl
	# if $07.0 then L44 else L45
	test cl, cl
	jnz .LL44
	jmp .LL45
.LL45:
	# $16.0 @bool = equ @s32 $02.0, 1
	.loc 1 42 0
	cmp eax, 1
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
	# ret $03.4
	ret
.LL50:
	# $03.2 @s32 = $03.0
	mov ecx, edx
	# goto L53
	jmp .LL53
.LL53:
	# $19.0 @bool = lth @s32 $03.2, 20
	.loc 1 43 0
	cmp ecx, 20
	setl al
	# if $19.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $03.1 @s32 = $03.2
	mov eax, ecx
	# goto L52
	jmp .LL52
.LL54:
	# $22.0 @s32 = add @s32 $03.2, 1
	.loc 1 44 0
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $03.3 @s32 = $22.0
	# $03.2 @s32 = $03.3
	mov ecx, eax
	# goto L53
	jmp .LL53
.LL44:
	# $03.5 @s32 = $03.0
	mov eax, edx
	# goto L47
	jmp .LL47
.LL47:
	# $10.0 @bool = lth @s32 $03.5, 10
	.loc 1 40 0
	cmp eax, 10
	setl cl
	# if $10.0 then L48 else L49
	test cl, cl
	jnz .LL48
	jmp .LL49
.LL49:
	# $03.4 @s32 = $03.5
	# goto L46
	jmp .LL46
.LL48:
	# $13.0 @s32 = add @s32 $03.5, 1
	.loc 1 41 0
	add eax, 1
	# $03.6 @s32 = $13.0
	# $03.5 @s32 = $03.6
	# goto L47
	jmp .LL47
.size "arkoi_loop_in_branches", .-"arkoi_loop_in_branches"

.global "arkoi_branch_ends_loop"
.type "arkoi_branch_ends_loop", @function
"arkoi_branch_ends_loop":
	# $02.0 @s32 = $limit.0
	mov edx, edi
	# $03.0 @s32 = 0
	.loc 1 49 0
	mov esi, 0
	# $05.0 @s32 = 0
	.loc 1 50 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov ecx, eax
	# $03.1 @s32 = $03.0
	mov edi, esi
	# goto L58
	jmp .LL58
.LL58:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 51 0
	cmp ecx, edx
	setl al
	# if $09.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# ret $03.1
	mov eax, edi
	ret
.LL59:
	# $12.0 @s32 = add @s32 $05.1, 1
	.loc 1 52 0
	add ecx, 1
	# $05.2 @s32 = $12.0
	mov esi, ecx
	# $15.0 @s32 = div @s32 $12.0, 2
	.loc 1 53 0
	mov r10, rax
	mov r11, rdx
	mov eax, ecx
	cdq
	idiv DWORD PTR [rip + .Lint0]
	mov rdx, r11
	# $17.0 @s32 = mul @s32 $15.0, 2
	imul eax, 2
	# $19.0 @bool = equ @s32 $17.0, $12.0
	cmp eax, ecx
	sete al
	# if $19.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $03.2 @s32 = $03.1
	mov eax, edi
	# goto L63
	jmp .LL63
.LL63:
	# $05.1 @s32 = $05.2
	mov ecx, esi
	# $03.1 @s32 = $03.2
	mov edi, eax
	# goto L58
	jmp .LL58
.LL61:
	# $22.0 @s32 = add @s32 $03.1, 1
	.loc 1 54 0
	mov r10d, edi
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
	# $03.0 @s32 = 0
	.loc 1 58 0
	mov ecx, 0
	# $05.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov esi, eax
	# $03.1 @s32 = $03.0
	# goto L66
	jmp .LL66
.LL66:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 60 0
	cmp esi, edx
	setl al
	# if $09.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# ret $03.1
	mov eax, ecx
	ret
.LL67:
	# $12.0 @s32 = add @s32 $05.1, 1
	.loc 1 61 0
	mov r10d, esi
	add r10d, 1
	mov eax, r10d
	# $05.2 @s32 = $12.0
	mov esi, eax
	# $13.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $13.1 @s32 = $13.0
	# $03.2 @s32 = $03.1
	# goto L69
	jmp .LL69
.LL69:
	# $17.0 @bool = lth @s32 $13.1, 3
	.loc 1 63 0
	cmp eax, 3
	setl dil
	# if $17.0 then L70 else L71
	test dil, dil
	jnz .LL70
	jmp .LL71
.LL71:
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	# goto L66
	jmp .LL66
.LL70:
	# $20.0 @s32 = add @s32 $13.1, 1
	.loc 1 64 0
	add eax, 1
	# $13.2 @s32 = $20.0
	# $23.0 @s32 = add @s32 $03.2, 1
	.loc 1 65 0
	add ecx, 1
	# $03.3 @s32 = $23.0
	# $13.1 @s32 = $13.2
	# $03.2 @s32 = $03.3
	# goto L69
	jmp .LL69
.size "arkoi_nested_loops", .-"arkoi_nested_loops"

.global "arkoi_unreachable_code"
.type "arkoi_unreachable_code", @function
"arkoi_unreachable_code":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $05.0 @bool = equ @s32 $02.0, 1
	.loc 1 70 0
	cmp eax, 1
	sete al
	# if $05.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# $01.0 @s32 = 20
	.loc 1 73 0
	mov eax, 20
	# $01.1 @s32 = $01.0
	# goto L73
	jmp .LL73
.LL73:
	# ret $01.1
	ret
.LL74:
	# $01.2 @s32 = 10
	.loc 1 71 0
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L73
	jmp .LL73
.size "arkoi_unreachable_code", .-"arkoi_unreachable_code"

.section .data
	.Lint0: .long	2
