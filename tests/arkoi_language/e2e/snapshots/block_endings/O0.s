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
	mov ecx, edi
	# goto L39
	jmp .LL39
.LL39:
	# $03.0 @s32 = $02.0
	.loc 1 31 0
	mov edx, ecx
	# $04.0 @s32 = 10
	mov eax, 10
	# $05.0 @bool = lth @s32 $03.0, 10
	cmp edx, 10
	setl al
	# if $05.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# $11.0 @s32 = 99
	.loc 1 34 0
	mov eax, 99
	# $01.0 @s32 = 99
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# $12.0 @s32 = $01.1
	# ret $12.0
	ret
.LL40:
	# $06.0 @s32 = $02.0
	.loc 1 32 0
	mov eax, ecx
	# $07.0 @s32 = 1
	mov ecx, 1
	# $08.0 @s32 = add @s32 $06.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $09.0 @bool = status overflow $08.0
	seto al
	# if $09.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# $02.1 @s32 = $08.0
	.loc 1 32 0
	mov eax, ecx
	# $10.0 @s32 = $02.1
	.loc 1 33 0
	# $01.2 @s32 = $10.0
	# $01.1 @s32 = $01.2
	# goto L38
	jmp .LL38
.LL42:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 83
	jmp .Lstop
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
	mov esi, eax
	# $05.0 @s32 = $02.0
	.loc 1 39 0
	mov eax, ecx
	# $06.0 @s32 = 0
	mov edx, 0
	# $07.0 @bool = equ @s32 $05.0, 0
	cmp eax, 0
	sete al
	# if $07.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $15.0 @s32 = $02.0
	.loc 1 42 0
	mov eax, ecx
	# $16.0 @s32 = 1
	mov ecx, 1
	# $17.0 @bool = equ @s32 $15.0, 1
	cmp eax, 1
	sete al
	# if $17.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $03.1 @s32 = $03.0
	mov eax, esi
	# goto L56
	jmp .LL56
.LL56:
	# $03.4 @s32 = $03.1
	# goto L48
	jmp .LL48
.LL48:
	# $25.0 @s32 = $03.4
	.loc 1 45 0
	# $01.0 @s32 = $25.0
	# $26.0 @s32 = $01.0
	# ret $26.0
	ret
.LL54:
	# $03.2 @s32 = $03.0
	mov edx, esi
	# goto L57
	jmp .LL57
.LL57:
	# $18.0 @s32 = $03.2
	.loc 1 43 0
	mov ecx, edx
	# $19.0 @s32 = 20
	mov eax, 20
	# $20.0 @bool = lth @s32 $18.0, 20
	cmp ecx, 20
	setl al
	# if $20.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# $03.1 @s32 = $03.2
	mov eax, edx
	# goto L56
	jmp .LL56
.LL58:
	# $21.0 @s32 = $03.2
	.loc 1 44 0
	mov eax, edx
	# $22.0 @s32 = 1
	mov ecx, 1
	# $23.0 @s32 = add @s32 $21.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $03.3 @s32 = $23.0
	.loc 1 44 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	mov edx, eax
	# goto L57
	jmp .LL57
.LL60:
	# stop "The sum doesn't fit into @s32"
	.loc 1 44 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL46:
	# $03.5 @s32 = $03.0
	mov ecx, esi
	# goto L49
	jmp .LL49
.LL49:
	# $08.0 @s32 = $03.5
	.loc 1 40 0
	mov eax, ecx
	# $09.0 @s32 = 10
	mov edx, 10
	# $10.0 @bool = lth @s32 $08.0, 10
	cmp eax, 10
	setl al
	# if $10.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $03.4 @s32 = $03.5
	mov eax, ecx
	# goto L48
	jmp .LL48
.LL50:
	# $11.0 @s32 = $03.5
	.loc 1 41 0
	mov eax, ecx
	# $12.0 @s32 = 1
	mov ecx, 1
	# $13.0 @s32 = add @s32 $11.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $03.6 @s32 = $13.0
	.loc 1 41 0
	mov eax, ecx
	# $03.5 @s32 = $03.6
	mov ecx, eax
	# goto L49
	jmp .LL49
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 41 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 83
	jmp .Lstop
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
	mov edi, eax
	# $03.1 @s32 = $03.0
	mov esi, ecx
	# goto L64
	jmp .LL64
.LL64:
	# $07.0 @s32 = $05.1
	.loc 1 51 0
	mov ecx, edi
	# $08.0 @s32 = $02.0
	mov eax, edx
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp ecx, eax
	setl al
	# if $09.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# $29.0 @s32 = $03.1
	.loc 1 55 0
	mov eax, esi
	# $01.0 @s32 = $29.0
	# $30.0 @s32 = $01.0
	# ret $30.0
	ret
.LL65:
	# $10.0 @s32 = $05.1
	.loc 1 52 0
	mov ecx, edi
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	add ecx, 1
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# $05.2 @s32 = $12.0
	.loc 1 52 0
	mov edi, ecx
	# $14.0 @s32 = $05.2
	.loc 1 53 0
	mov eax, edi
	# $15.0 @s32 = 2
	mov ecx, 2
	# $16.0 @bool = equ @s32 2, 0
	mov r10d, 2
	cmp r10d, 0
	sete cl
	# if $16.0 then L72 else L73
	test cl, cl
	jnz .LL72
	jmp .LL73
.LL73:
	# $17.0 @bool = equ @s32 2, -1
	.loc 1 53 0
	mov r10d, 2
	cmp r10d, -1
	sete cl
	# if $17.0 then L76 else L75
	test cl, cl
	jnz .LL76
	jmp .LL75
.LL75:
	# $19.0 @s32 = div @s32 $14.0, 2
	.loc 1 53 0
	mov r11, rdx
	cdq
	idiv DWORD PTR [rip + .Lint3]
	mov rdx, r11
	# $20.0 @s32 = 2
	mov ecx, 2
	# $21.0 @s32 = mul @s32 $19.0, 2
	mov r10d, eax
	imul r10d, 2
	mov ecx, r10d
	# $22.0 @bool = status overflow $21.0
	seto al
	# if $22.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# $23.0 @s32 = $05.2
	.loc 1 53 0
	mov eax, edi
	# $24.0 @bool = equ @s32 $21.0, $23.0
	cmp ecx, eax
	sete al
	# if $24.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL70:
	# $03.2 @s32 = $03.1
	mov eax, esi
	# goto L71
	jmp .LL71
.LL71:
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	mov esi, eax
	# goto L64
	jmp .LL64
.LL69:
	# $25.0 @s32 = $03.1
	.loc 1 54 0
	mov ecx, esi
	# $26.0 @s32 = 1
	mov eax, 1
	# $27.0 @s32 = add @s32 $25.0, 1
	add ecx, 1
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L79 else L80
	test al, al
	jnz .LL79
	jmp .LL80
.LL80:
	# $03.3 @s32 = $27.0
	.loc 1 54 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	# goto L71
	jmp .LL71
.LL79:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 83
	jmp .Lstop
.LL77:
	# stop "The product doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 87
	jmp .Lstop
.LL76:
	# $18.0 @bool = equ @s32 $14.0, -2147483648
	.loc 1 53 0
	cmp eax, -2147483648
	sete cl
	# if $18.0 then L74 else L75
	test cl, cl
	jnz .LL74
	jmp .LL75
.LL74:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 88
	jmp .Lstop
.LL72:
	# stop "Division by zero"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 70
	jmp .Lstop
.LL67:
	# stop "The sum doesn't fit into @s32"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_branch_ends_loop", .-"arkoi_branch_ends_loop"

.global "arkoi_nested_loops"
.type "arkoi_nested_loops", @function
"arkoi_nested_loops":
	# $02.0 @s32 = $n.0
	mov esi, edi
	# $04.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov ecx, 0
	# $06.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov edi, eax
	# $03.1 @s32 = $03.0
	# goto L83
	jmp .LL83
.LL83:
	# $07.0 @s32 = $05.1
	.loc 1 60 0
	mov edx, edi
	# $08.0 @s32 = $02.0
	mov eax, esi
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp edx, eax
	setl al
	# if $09.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# $27.0 @s32 = $03.1
	.loc 1 66 0
	mov eax, ecx
	# $01.0 @s32 = $27.0
	# $28.0 @s32 = $01.0
	# ret $28.0
	ret
.LL84:
	# $10.0 @s32 = $05.1
	.loc 1 61 0
	mov edx, edi
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	add edx, 1
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $05.2 @s32 = $12.0
	.loc 1 61 0
	mov eax, edx
	# $15.0 @s32 = 0
	.loc 1 62 0
	mov edx, 0
	# $14.0 @s32 = 0
	mov edx, 0
	# $14.1 @s32 = $14.0
	mov r8d, edx
	# $03.2 @s32 = $03.1
	mov edx, ecx
	# goto L88
	jmp .LL88
.LL88:
	# $16.0 @s32 = $14.1
	.loc 1 63 0
	mov edi, r8d
	# $17.0 @s32 = 3
	mov ecx, 3
	# $18.0 @bool = lth @s32 $16.0, 3
	cmp edi, 3
	setl cl
	# if $18.0 then L89 else L90
	test cl, cl
	jnz .LL89
	jmp .LL90
.LL90:
	# $05.1 @s32 = $05.2
	mov edi, eax
	# $03.1 @s32 = $03.2
	mov ecx, edx
	# goto L83
	jmp .LL83
.LL89:
	# $19.0 @s32 = $14.1
	.loc 1 64 0
	mov ecx, r8d
	# $20.0 @s32 = 1
	mov edi, 1
	# $21.0 @s32 = add @s32 $19.0, 1
	mov r10d, ecx
	add r10d, 1
	mov edi, r10d
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L91 else L92
	test cl, cl
	jnz .LL91
	jmp .LL92
.LL92:
	# $14.2 @s32 = $21.0
	.loc 1 64 0
	mov ecx, edi
	# $23.0 @s32 = $03.2
	.loc 1 65 0
	mov edi, edx
	# $24.0 @s32 = 1
	mov edx, 1
	# $25.0 @s32 = add @s32 $23.0, 1
	add edi, 1
	# $26.0 @bool = status overflow $25.0
	seto dl
	# if $26.0 then L93 else L94
	test dl, dl
	jnz .LL93
	jmp .LL94
.LL94:
	# $03.3 @s32 = $25.0
	.loc 1 65 0
	mov edx, edi
	# $14.1 @s32 = $14.2
	mov r8d, ecx
	# $03.2 @s32 = $03.3
	# goto L88
	jmp .LL88
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 83
	jmp .Lstop
.LL91:
	# stop "The sum doesn't fit into @s32"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 83
	jmp .Lstop
.LL86:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 83
	jmp .Lstop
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
	# if $05.0 then L97 else L98
	test al, al
	jnz .LL97
	jmp .LL98
.LL98:
	# $07.0 @s32 = 20
	.loc 1 73 0
	mov eax, 20
	# $01.0 @s32 = 20
	mov eax, 20
	# $01.1 @s32 = $01.0
	# goto L96
	jmp .LL96
.LL96:
	# $08.0 @s32 = $01.1
	# ret $08.0
	ret
.LL97:
	# $06.0 @s32 = 10
	.loc 1 71 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L96
	jmp .LL96
.size "arkoi_unreachable_code", .-"arkoi_unreachable_code"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint3: .long	2
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/block_endings.ark:32:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/block_endings.ark:44:17: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/block_endings.ark:41:17: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/block_endings.ark:54:21: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: The product doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: The quotient doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: Division by zero\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/block_endings.ark:52:13: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/block_endings.ark:65:21: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/block_endings.ark:64:17: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/block_endings.ark:61:13: The sum doesn't fit into @s32\012"
