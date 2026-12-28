.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/signed_with_u64.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s64 -9223372036854775808
	# arg @u64 0
	# $06.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 4 0
	mov rdi, -9223372036854775808
	mov rsi, 0
	call "arkoi_mask_s64_u64"
	# $08.0 @bool = neq @s32 $06.0, 35
	.loc 1 4 0
	cmp eax, 35
	# if $08.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s64 -1
	# arg @u64 18446744073709551615
	# $14.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 6 0
	mov rdi, -1
	mov rsi, 18446744073709551615
	call "arkoi_mask_s64_u64"
	# $16.0 @bool = neq @s32 $14.0, 35
	.loc 1 6 0
	cmp eax, 35
	# if $16.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s64 0
	# arg @u64 0
	# $22.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 8 0
	mov rdi, 0
	mov rsi, 0
	call "arkoi_mask_s64_u64"
	# $24.0 @bool = neq @s32 $22.0, 26
	.loc 1 8 0
	cmp eax, 26
	# if $24.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s64 9223372036854775807
	# arg @u64 9223372036854775807
	# $30.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 10 0
	mov rdi, 9223372036854775807
	mov rsi, 9223372036854775807
	call "arkoi_mask_s64_u64"
	# $32.0 @bool = neq @s32 $30.0, 26
	.loc 1 10 0
	cmp eax, 26
	# if $32.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s64 9223372036854775807
	# arg @u64 9223372036854775808
	# $38.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 12 0
	mov rdi, 9223372036854775807
	mov rsi, 9223372036854775808
	call "arkoi_mask_s64_u64"
	# $40.0 @bool = neq @s32 $38.0, 35
	.loc 1 12 0
	cmp eax, 35
	# if $40.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s64 5
	# arg @u64 3
	# $46.0 @s32 = call[arkoi] mask_s64_u64, 2
	.loc 1 14 0
	mov rdi, 5
	mov rsi, 3
	call "arkoi_mask_s64_u64"
	# $48.0 @bool = neq @s32 $46.0, 44
	.loc 1 14 0
	cmp eax, 44
	# if $48.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @u64 18446744073709551615
	# arg @s64 -1
	# $54.0 @s32 = call[arkoi] mask_u64_s64, 2
	.loc 1 16 0
	mov rdi, 18446744073709551615
	mov rsi, -1
	call "arkoi_mask_u64_s64"
	# $56.0 @bool = neq @s32 $54.0, 44
	.loc 1 16 0
	cmp eax, 44
	# if $56.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @u64 0
	# arg @s64 -9223372036854775808
	# $62.0 @s32 = call[arkoi] mask_u64_s64, 2
	.loc 1 18 0
	mov rdi, 0
	mov rsi, -9223372036854775808
	call "arkoi_mask_u64_s64"
	# $64.0 @bool = neq @s32 $62.0, 44
	.loc 1 18 0
	cmp eax, 44
	# if $64.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @u64 9223372036854775808
	# arg @s64 9223372036854775807
	# $70.0 @s32 = call[arkoi] mask_u64_s64, 2
	.loc 1 20 0
	mov rdi, 9223372036854775808
	mov rsi, 9223372036854775807
	call "arkoi_mask_u64_s64"
	# $72.0 @bool = neq @s32 $70.0, 44
	.loc 1 20 0
	cmp eax, 44
	# if $72.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @u64 7
	# arg @s64 7
	# $78.0 @s32 = call[arkoi] mask_u64_s64, 2
	.loc 1 22 0
	mov rdi, 7
	mov rsi, 7
	call "arkoi_mask_u64_s64"
	# $80.0 @bool = neq @s32 $78.0, 26
	.loc 1 22 0
	cmp eax, 26
	# if $80.0 then L29 else L30
	jne .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# arg @u64 3
	# arg @s64 5
	# $86.0 @s32 = call[arkoi] mask_u64_s64, 2
	.loc 1 24 0
	mov rdi, 3
	mov rsi, 5
	call "arkoi_mask_u64_s64"
	# $88.0 @bool = neq @s32 $86.0, 35
	.loc 1 24 0
	cmp eax, 35
	# if $88.0 then L32 else L33
	jne .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# arg @s32 -1
	# arg @u64 255
	# $94.0 @s32 = call[arkoi] mask_s8_u64, 2
	.loc 1 26 0
	mov dil, -1
	mov rsi, 255
	call "arkoi_mask_s8_u64"
	# $96.0 @bool = neq @s32 $94.0, 35
	.loc 1 26 0
	cmp eax, 35
	# if $96.0 then L35 else L36
	jne .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# arg @s32 -128
	# arg @u64 0
	# $102.0 @s32 = call[arkoi] mask_s8_u64, 2
	.loc 1 28 0
	mov dil, -128
	mov rsi, 0
	call "arkoi_mask_s8_u64"
	# $104.0 @bool = neq @s32 $102.0, 35
	.loc 1 28 0
	cmp eax, 35
	# if $104.0 then L38 else L39
	jne .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# arg @s32 127
	# arg @u64 127
	# $110.0 @s32 = call[arkoi] mask_s8_u64, 2
	.loc 1 30 0
	mov dil, 127
	mov rsi, 127
	call "arkoi_mask_s8_u64"
	# $112.0 @bool = neq @s32 $110.0, 26
	.loc 1 30 0
	cmp eax, 26
	# if $112.0 then L41 else L42
	jne .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# arg @s32 127
	# arg @u64 18446744073709551615
	# $118.0 @s32 = call[arkoi] mask_s8_u64, 2
	.loc 1 32 0
	mov dil, 127
	mov rsi, 18446744073709551615
	call "arkoi_mask_s8_u64"
	# $120.0 @bool = neq @s32 $118.0, 35
	.loc 1 32 0
	cmp eax, 35
	# if $120.0 then L44 else L45
	jne .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# arg @s32 -1
	# arg @u64 4294967295
	# $126.0 @s32 = call[arkoi] mask_s32_u64, 2
	.loc 1 34 0
	mov edi, -1
	mov rsi, 4294967295
	call "arkoi_mask_s32_u64"
	# $128.0 @bool = neq @s32 $126.0, 35
	.loc 1 34 0
	cmp eax, 35
	# if $128.0 then L47 else L48
	jne .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# arg @s32 2147483647
	# arg @u64 2147483647
	# $134.0 @s32 = call[arkoi] mask_s32_u64, 2
	.loc 1 36 0
	mov edi, 2147483647
	mov rsi, 2147483647
	call "arkoi_mask_s32_u64"
	# $136.0 @bool = neq @s32 $134.0, 26
	.loc 1 36 0
	cmp eax, 26
	# if $136.0 then L50 else L51
	jne .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# arg @s32 2147483647
	# arg @u64 0
	# $142.0 @s32 = call[arkoi] mask_s32_u64, 2
	.loc 1 38 0
	mov edi, 2147483647
	mov rsi, 0
	call "arkoi_mask_s32_u64"
	# $144.0 @bool = neq @s32 $142.0, 44
	.loc 1 38 0
	cmp eax, 44
	# if $144.0 then L53 else L54
	jne .LL53
	jmp .LL54
.LL54:
	# $01.0 @s32 = 0
	.loc 1 40 0
	mov eax, 0
	# $01.18 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.18
	leave
	ret
.LL53:
	# $01.1 @s32 = 18
	.loc 1 39 0
	mov eax, 18
	# $01.18 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL50:
	# $01.2 @s32 = 17
	.loc 1 37 0
	mov eax, 17
	# $01.18 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL47:
	# $01.3 @s32 = 16
	.loc 1 35 0
	mov eax, 16
	# $01.18 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL44:
	# $01.4 @s32 = 15
	.loc 1 33 0
	mov eax, 15
	# $01.18 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL41:
	# $01.5 @s32 = 14
	.loc 1 31 0
	mov eax, 14
	# $01.18 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL38:
	# $01.6 @s32 = 13
	.loc 1 29 0
	mov eax, 13
	# $01.18 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL35:
	# $01.7 @s32 = 12
	.loc 1 27 0
	mov eax, 12
	# $01.18 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL32:
	# $01.8 @s32 = 11
	.loc 1 25 0
	mov eax, 11
	# $01.18 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL29:
	# $01.9 @s32 = 10
	.loc 1 23 0
	mov eax, 10
	# $01.18 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL26:
	# $01.10 @s32 = 9
	.loc 1 21 0
	mov eax, 9
	# $01.18 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL23:
	# $01.11 @s32 = 8
	.loc 1 19 0
	mov eax, 8
	# $01.18 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL20:
	# $01.12 @s32 = 7
	.loc 1 17 0
	mov eax, 7
	# $01.18 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL17:
	# $01.13 @s32 = 6
	.loc 1 15 0
	mov eax, 6
	# $01.18 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL14:
	# $01.14 @s32 = 5
	.loc 1 13 0
	mov eax, 5
	# $01.18 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL11:
	# $01.15 @s32 = 4
	.loc 1 11 0
	mov eax, 4
	# $01.18 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL8:
	# $01.16 @s32 = 3
	.loc 1 9 0
	mov eax, 3
	# $01.18 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL5:
	# $01.17 @s32 = 2
	.loc 1 7 0
	mov eax, 2
	# $01.18 @s32 = $01.17
	# goto L1
	jmp .LL1
.LL2:
	# $01.19 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.18 @s32 = $01.19
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_mask_s64_u64"
.type "arkoi_mask_s64_u64", @function
"arkoi_mask_s64_u64":
	# $02.0 @s64 = $a.0
	mov rdx, rdi
	# $03.0 @u64 = $b.0
	# $04.0 @s32 = 0
	.loc 1 43 0
	mov eax, 0
	# $09.0 @bool = lth @s64 $02.0, 0
	.loc 1 44 0
	cmp rdx, 0
	# if $09.0 then L61 else L62
	jl .LL61
	jmp .LL62
.LL62:
	# $10.0 @u64 = cast @s64 $02.0
	.loc 1 44 0
	mov r10, rdx
	mov rcx, r10
	# $11.0 @bool = lth @u64 $10.0, $03.0
	cmp rcx, rsi
	setb cl
	# $08.1 @bool = $11.0
	# goto L63
	jmp .LL63
.LL63:
	# if $08.1 then L58 else L59
	.loc 1 44 0
	test cl, cl
	jne .LL58
	jmp .LL59
.LL59:
	# $04.1 @s32 = $04.0
	mov ecx, eax
	# goto L60
	jmp .LL60
.LL60:
	# $20.0 @bool = lth @s64 $02.0, 0
	.loc 1 46 0
	cmp rdx, 0
	# if $20.0 then L69 else L70
	jl .LL69
	jmp .LL70
.LL70:
	# $21.0 @u64 = cast @s64 $02.0
	.loc 1 46 0
	mov r10, rdx
	mov rax, r10
	# $22.0 @bool = loe @u64 $21.0, $03.0
	cmp rax, rsi
	setbe al
	# $19.1 @bool = $22.0
	# goto L71
	jmp .LL71
.LL71:
	# if $19.1 then L66 else L67
	.loc 1 46 0
	test al, al
	jne .LL66
	jmp .LL67
.LL67:
	# $04.2 @s32 = $04.1
	# goto L68
	jmp .LL68
.LL68:
	# $31.0 @bool = lth @s64 $02.0, 0
	.loc 1 48 0
	cmp rdx, 0
	# if $31.0 then L77 else L78
	jl .LL77
	jmp .LL78
.LL78:
	# $32.0 @u64 = cast @s64 $02.0
	.loc 1 48 0
	mov r10, rdx
	mov rax, r10
	# $33.0 @bool = gth @u64 $32.0, $03.0
	cmp rax, rsi
	seta al
	# $30.1 @bool = $33.0
	# goto L79
	jmp .LL79
.LL79:
	# if $30.1 then L74 else L75
	.loc 1 48 0
	test al, al
	jne .LL74
	jmp .LL75
.LL75:
	# $04.3 @s32 = $04.2
	# goto L76
	jmp .LL76
.LL76:
	# $42.0 @bool = lth @s64 $02.0, 0
	.loc 1 50 0
	cmp rdx, 0
	# if $42.0 then L85 else L86
	jl .LL85
	jmp .LL86
.LL86:
	# $43.0 @u64 = cast @s64 $02.0
	.loc 1 50 0
	mov r10, rdx
	mov rax, r10
	# $44.0 @bool = goe @u64 $43.0, $03.0
	cmp rax, rsi
	setae al
	# $41.1 @bool = $44.0
	# goto L87
	jmp .LL87
.LL87:
	# if $41.1 then L82 else L83
	.loc 1 50 0
	test al, al
	jne .LL82
	jmp .LL83
.LL83:
	# $04.4 @s32 = $04.3
	# goto L84
	jmp .LL84
.LL84:
	# $53.0 @bool = lth @s64 $02.0, 0
	.loc 1 52 0
	cmp rdx, 0
	# if $53.0 then L93 else L94
	jl .LL93
	jmp .LL94
.LL94:
	# $54.0 @u64 = cast @s64 $02.0
	.loc 1 52 0
	mov r10, rdx
	mov rax, r10
	# $55.0 @bool = equ @u64 $54.0, $03.0
	cmp rax, rsi
	sete al
	# $52.1 @bool = $55.0
	# goto L95
	jmp .LL95
.LL95:
	# if $52.1 then L90 else L91
	.loc 1 52 0
	test al, al
	jne .LL90
	jmp .LL91
.LL91:
	# $04.5 @s32 = $04.4
	# goto L92
	jmp .LL92
.LL92:
	# $64.0 @bool = lth @s64 $02.0, 0
	.loc 1 54 0
	cmp rdx, 0
	# if $64.0 then L101 else L102
	jl .LL101
	jmp .LL102
.LL102:
	# $65.0 @u64 = cast @s64 $02.0
	.loc 1 54 0
	mov r10, rdx
	mov rax, r10
	# $66.0 @bool = neq @u64 $65.0, $03.0
	cmp rax, rsi
	setne al
	# $63.1 @bool = $66.0
	# goto L103
	jmp .LL103
.LL103:
	# if $63.1 then L98 else L99
	.loc 1 54 0
	test al, al
	jne .LL98
	jmp .LL99
.LL99:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L100
	jmp .LL100
.LL100:
	# ret $04.6
	ret
.LL98:
	# $70.0 @s32 = add @s32 $04.5, 32
	.loc 1 55 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L104 else L105
	jo .LL104
	jmp .LL105
.LL105:
	# $04.7 @s32 = $70.0
	.loc 1 55 0
	# $04.6 @s32 = $04.7
	# goto L100
	jmp .LL100
.LL104:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 85
	jmp .Lstop
.LL101:
	# $63.2 @bool = 1
	.loc 1 54 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L103
	jmp .LL103
.LL90:
	# $59.0 @s32 = add @s32 $04.4, 16
	.loc 1 53 0
	add ecx, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L96 else L97
	jo .LL96
	jmp .LL97
.LL97:
	# $04.8 @s32 = $59.0
	.loc 1 53 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L92
	jmp .LL92
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 85
	jmp .Lstop
.LL93:
	# $52.2 @bool = 0
	.loc 1 52 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L95
	jmp .LL95
.LL82:
	# $48.0 @s32 = add @s32 $04.3, 8
	.loc 1 51 0
	add ecx, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L88 else L89
	jo .LL88
	jmp .LL89
.LL89:
	# $04.9 @s32 = $48.0
	.loc 1 51 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L84
	jmp .LL84
.LL88:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 85
	jmp .Lstop
.LL85:
	# $41.2 @bool = 0
	.loc 1 50 0
	mov al, 0
	# $41.1 @bool = $41.2
	# goto L87
	jmp .LL87
.LL74:
	# $37.0 @s32 = add @s32 $04.2, 4
	.loc 1 49 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L80 else L81
	jo .LL80
	jmp .LL81
.LL81:
	# $04.10 @s32 = $37.0
	.loc 1 49 0
	# $04.3 @s32 = $04.10
	mov ecx, eax
	# goto L76
	jmp .LL76
.LL80:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 85
	jmp .Lstop
.LL77:
	# $30.2 @bool = 0
	.loc 1 48 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L79
	jmp .LL79
.LL66:
	# $26.0 @s32 = add @s32 $04.1, 2
	.loc 1 47 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L72 else L73
	jo .LL72
	jmp .LL73
.LL73:
	# $04.11 @s32 = $26.0
	.loc 1 47 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L68
	jmp .LL68
.LL72:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 85
	jmp .Lstop
.LL69:
	# $19.2 @bool = 1
	.loc 1 46 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L71
	jmp .LL71
.LL58:
	# $15.0 @s32 = add @s32 0, 1
	.loc 1 45 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L64 else L65
	jo .LL64
	jmp .LL65
.LL65:
	# $04.12 @s32 = $15.0
	.loc 1 45 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L60
	jmp .LL60
.LL64:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.LL61:
	# $08.2 @bool = 1
	.loc 1 44 0
	mov cl, 1
	# $08.1 @bool = $08.2
	# goto L63
	jmp .LL63
.size "arkoi_mask_s64_u64", .-"arkoi_mask_s64_u64"

.global "arkoi_mask_u64_s64"
.type "arkoi_mask_u64_s64", @function
"arkoi_mask_u64_s64":
	# $02.0 @u64 = $a.0
	mov rdx, rdi
	# $03.0 @s64 = $b.0
	# $04.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $09.0 @bool = lth @s64 $03.0, 0
	.loc 1 60 0
	cmp rsi, 0
	# if $09.0 then L111 else L112
	jl .LL111
	jmp .LL112
.LL112:
	# $10.0 @u64 = cast @s64 $03.0
	.loc 1 60 0
	mov r10, rsi
	mov rcx, r10
	# $11.0 @bool = gth @u64 $10.0, $02.0
	cmp rcx, rdx
	seta cl
	# $08.1 @bool = $11.0
	# goto L113
	jmp .LL113
.LL113:
	# if $08.1 then L108 else L109
	.loc 1 60 0
	test cl, cl
	jne .LL108
	jmp .LL109
.LL109:
	# $04.1 @s32 = $04.0
	mov ecx, eax
	# goto L110
	jmp .LL110
.LL110:
	# $20.0 @bool = lth @s64 $03.0, 0
	.loc 1 62 0
	cmp rsi, 0
	# if $20.0 then L119 else L120
	jl .LL119
	jmp .LL120
.LL120:
	# $21.0 @u64 = cast @s64 $03.0
	.loc 1 62 0
	mov r10, rsi
	mov rax, r10
	# $22.0 @bool = goe @u64 $21.0, $02.0
	cmp rax, rdx
	setae al
	# $19.1 @bool = $22.0
	# goto L121
	jmp .LL121
.LL121:
	# if $19.1 then L116 else L117
	.loc 1 62 0
	test al, al
	jne .LL116
	jmp .LL117
.LL117:
	# $04.2 @s32 = $04.1
	# goto L118
	jmp .LL118
.LL118:
	# $31.0 @bool = lth @s64 $03.0, 0
	.loc 1 64 0
	cmp rsi, 0
	# if $31.0 then L127 else L128
	jl .LL127
	jmp .LL128
.LL128:
	# $32.0 @u64 = cast @s64 $03.0
	.loc 1 64 0
	mov r10, rsi
	mov rax, r10
	# $33.0 @bool = lth @u64 $32.0, $02.0
	cmp rax, rdx
	setb al
	# $30.1 @bool = $33.0
	# goto L129
	jmp .LL129
.LL129:
	# if $30.1 then L124 else L125
	.loc 1 64 0
	test al, al
	jne .LL124
	jmp .LL125
.LL125:
	# $04.3 @s32 = $04.2
	# goto L126
	jmp .LL126
.LL126:
	# $42.0 @bool = lth @s64 $03.0, 0
	.loc 1 66 0
	cmp rsi, 0
	# if $42.0 then L135 else L136
	jl .LL135
	jmp .LL136
.LL136:
	# $43.0 @u64 = cast @s64 $03.0
	.loc 1 66 0
	mov r10, rsi
	mov rax, r10
	# $44.0 @bool = loe @u64 $43.0, $02.0
	cmp rax, rdx
	setbe al
	# $41.1 @bool = $44.0
	# goto L137
	jmp .LL137
.LL137:
	# if $41.1 then L132 else L133
	.loc 1 66 0
	test al, al
	jne .LL132
	jmp .LL133
.LL133:
	# $04.4 @s32 = $04.3
	# goto L134
	jmp .LL134
.LL134:
	# $53.0 @bool = lth @s64 $03.0, 0
	.loc 1 68 0
	cmp rsi, 0
	# if $53.0 then L143 else L144
	jl .LL143
	jmp .LL144
.LL144:
	# $54.0 @u64 = cast @s64 $03.0
	.loc 1 68 0
	mov r10, rsi
	mov rax, r10
	# $55.0 @bool = equ @u64 $54.0, $02.0
	cmp rax, rdx
	sete al
	# $52.1 @bool = $55.0
	# goto L145
	jmp .LL145
.LL145:
	# if $52.1 then L140 else L141
	.loc 1 68 0
	test al, al
	jne .LL140
	jmp .LL141
.LL141:
	# $04.5 @s32 = $04.4
	# goto L142
	jmp .LL142
.LL142:
	# $64.0 @bool = lth @s64 $03.0, 0
	.loc 1 70 0
	cmp rsi, 0
	# if $64.0 then L151 else L152
	jl .LL151
	jmp .LL152
.LL152:
	# $65.0 @u64 = cast @s64 $03.0
	.loc 1 70 0
	mov r10, rsi
	mov rax, r10
	# $66.0 @bool = neq @u64 $65.0, $02.0
	cmp rax, rdx
	setne al
	# $63.1 @bool = $66.0
	# goto L153
	jmp .LL153
.LL153:
	# if $63.1 then L148 else L149
	.loc 1 70 0
	test al, al
	jne .LL148
	jmp .LL149
.LL149:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L150
	jmp .LL150
.LL150:
	# ret $04.6
	ret
.LL148:
	# $70.0 @s32 = add @s32 $04.5, 32
	.loc 1 71 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L154 else L155
	jo .LL154
	jmp .LL155
.LL155:
	# $04.7 @s32 = $70.0
	.loc 1 71 0
	# $04.6 @s32 = $04.7
	# goto L150
	jmp .LL150
.LL154:
	# stop "The sum doesn't fit into @s32"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 85
	jmp .Lstop
.LL151:
	# $63.2 @bool = 1
	.loc 1 70 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L153
	jmp .LL153
.LL140:
	# $59.0 @s32 = add @s32 $04.4, 16
	.loc 1 69 0
	add ecx, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L146 else L147
	jo .LL146
	jmp .LL147
.LL147:
	# $04.8 @s32 = $59.0
	.loc 1 69 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L142
	jmp .LL142
.LL146:
	# stop "The sum doesn't fit into @s32"
	.loc 1 69 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 85
	jmp .Lstop
.LL143:
	# $52.2 @bool = 0
	.loc 1 68 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L145
	jmp .LL145
.LL132:
	# $48.0 @s32 = add @s32 $04.3, 8
	.loc 1 67 0
	add ecx, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L138 else L139
	jo .LL138
	jmp .LL139
.LL139:
	# $04.9 @s32 = $48.0
	.loc 1 67 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L134
	jmp .LL134
.LL138:
	# stop "The sum doesn't fit into @s32"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL135:
	# $41.2 @bool = 1
	.loc 1 66 0
	mov al, 1
	# $41.1 @bool = $41.2
	# goto L137
	jmp .LL137
.LL124:
	# $37.0 @s32 = add @s32 $04.2, 4
	.loc 1 65 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L130 else L131
	jo .LL130
	jmp .LL131
.LL131:
	# $04.10 @s32 = $37.0
	.loc 1 65 0
	# $04.3 @s32 = $04.10
	mov ecx, eax
	# goto L126
	jmp .LL126
.LL130:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL127:
	# $30.2 @bool = 1
	.loc 1 64 0
	mov al, 1
	# $30.1 @bool = $30.2
	# goto L129
	jmp .LL129
.LL116:
	# $26.0 @s32 = add @s32 $04.1, 2
	.loc 1 63 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L122 else L123
	jo .LL122
	jmp .LL123
.LL123:
	# $04.11 @s32 = $26.0
	.loc 1 63 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L118
	jmp .LL118
.LL122:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 85
	jmp .Lstop
.LL119:
	# $19.2 @bool = 0
	.loc 1 62 0
	mov al, 0
	# $19.1 @bool = $19.2
	# goto L121
	jmp .LL121
.LL108:
	# $15.0 @s32 = add @s32 0, 1
	.loc 1 61 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L114 else L115
	jo .LL114
	jmp .LL115
.LL115:
	# $04.12 @s32 = $15.0
	.loc 1 61 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L110
	jmp .LL110
.LL114:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 85
	jmp .Lstop
.LL111:
	# $08.2 @bool = 0
	.loc 1 60 0
	mov cl, 0
	# $08.1 @bool = $08.2
	# goto L113
	jmp .LL113
.size "arkoi_mask_u64_s64", .-"arkoi_mask_u64_s64"

.global "arkoi_mask_s8_u64"
.type "arkoi_mask_s8_u64", @function
"arkoi_mask_s8_u64":
	# $02.0 @s8 = $a.0
	mov dl, dil
	# $03.0 @u64 = $b.0
	# $04.0 @s32 = 0
	.loc 1 75 0
	mov eax, 0
	# $09.0 @bool = lth @s8 $02.0, 0
	.loc 1 76 0
	cmp dl, 0
	# if $09.0 then L161 else L162
	jl .LL161
	jmp .LL162
.LL162:
	# $10.0 @u64 = cast @s8 $02.0
	.loc 1 76 0
	movsx rcx, dl
	# $11.0 @bool = lth @u64 $10.0, $03.0
	cmp rcx, rsi
	setb cl
	# $08.1 @bool = $11.0
	# goto L163
	jmp .LL163
.LL163:
	# if $08.1 then L158 else L159
	.loc 1 76 0
	test cl, cl
	jne .LL158
	jmp .LL159
.LL159:
	# $04.1 @s32 = $04.0
	mov ecx, eax
	# goto L160
	jmp .LL160
.LL160:
	# $20.0 @bool = lth @s8 $02.0, 0
	.loc 1 78 0
	cmp dl, 0
	# if $20.0 then L169 else L170
	jl .LL169
	jmp .LL170
.LL170:
	# $21.0 @u64 = cast @s8 $02.0
	.loc 1 78 0
	movsx rax, dl
	# $22.0 @bool = loe @u64 $21.0, $03.0
	cmp rax, rsi
	setbe al
	# $19.1 @bool = $22.0
	# goto L171
	jmp .LL171
.LL171:
	# if $19.1 then L166 else L167
	.loc 1 78 0
	test al, al
	jne .LL166
	jmp .LL167
.LL167:
	# $04.2 @s32 = $04.1
	# goto L168
	jmp .LL168
.LL168:
	# $31.0 @bool = lth @s8 $02.0, 0
	.loc 1 80 0
	cmp dl, 0
	# if $31.0 then L177 else L178
	jl .LL177
	jmp .LL178
.LL178:
	# $32.0 @u64 = cast @s8 $02.0
	.loc 1 80 0
	movsx rax, dl
	# $33.0 @bool = gth @u64 $32.0, $03.0
	cmp rax, rsi
	seta al
	# $30.1 @bool = $33.0
	# goto L179
	jmp .LL179
.LL179:
	# if $30.1 then L174 else L175
	.loc 1 80 0
	test al, al
	jne .LL174
	jmp .LL175
.LL175:
	# $04.3 @s32 = $04.2
	# goto L176
	jmp .LL176
.LL176:
	# $42.0 @bool = lth @s8 $02.0, 0
	.loc 1 82 0
	cmp dl, 0
	# if $42.0 then L185 else L186
	jl .LL185
	jmp .LL186
.LL186:
	# $43.0 @u64 = cast @s8 $02.0
	.loc 1 82 0
	movsx rax, dl
	# $44.0 @bool = goe @u64 $43.0, $03.0
	cmp rax, rsi
	setae al
	# $41.1 @bool = $44.0
	# goto L187
	jmp .LL187
.LL187:
	# if $41.1 then L182 else L183
	.loc 1 82 0
	test al, al
	jne .LL182
	jmp .LL183
.LL183:
	# $04.4 @s32 = $04.3
	# goto L184
	jmp .LL184
.LL184:
	# $53.0 @bool = lth @s8 $02.0, 0
	.loc 1 84 0
	cmp dl, 0
	# if $53.0 then L193 else L194
	jl .LL193
	jmp .LL194
.LL194:
	# $54.0 @u64 = cast @s8 $02.0
	.loc 1 84 0
	movsx rax, dl
	# $55.0 @bool = equ @u64 $54.0, $03.0
	cmp rax, rsi
	sete al
	# $52.1 @bool = $55.0
	# goto L195
	jmp .LL195
.LL195:
	# if $52.1 then L190 else L191
	.loc 1 84 0
	test al, al
	jne .LL190
	jmp .LL191
.LL191:
	# $04.5 @s32 = $04.4
	# goto L192
	jmp .LL192
.LL192:
	# $64.0 @bool = lth @s8 $02.0, 0
	.loc 1 86 0
	cmp dl, 0
	# if $64.0 then L201 else L202
	jl .LL201
	jmp .LL202
.LL202:
	# $65.0 @u64 = cast @s8 $02.0
	.loc 1 86 0
	movsx rax, dl
	# $66.0 @bool = neq @u64 $65.0, $03.0
	cmp rax, rsi
	setne al
	# $63.1 @bool = $66.0
	# goto L203
	jmp .LL203
.LL203:
	# if $63.1 then L198 else L199
	.loc 1 86 0
	test al, al
	jne .LL198
	jmp .LL199
.LL199:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L200
	jmp .LL200
.LL200:
	# ret $04.6
	ret
.LL198:
	# $70.0 @s32 = add @s32 $04.5, 32
	.loc 1 87 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L204 else L205
	jo .LL204
	jmp .LL205
.LL205:
	# $04.7 @s32 = $70.0
	.loc 1 87 0
	# $04.6 @s32 = $04.7
	# goto L200
	jmp .LL200
.LL204:
	# stop "The sum doesn't fit into @s32"
	.loc 1 87 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL201:
	# $63.2 @bool = 1
	.loc 1 86 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L203
	jmp .LL203
.LL190:
	# $59.0 @s32 = add @s32 $04.4, 16
	.loc 1 85 0
	add ecx, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L196 else L197
	jo .LL196
	jmp .LL197
.LL197:
	# $04.8 @s32 = $59.0
	.loc 1 85 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L192
	jmp .LL192
.LL196:
	# stop "The sum doesn't fit into @s32"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL193:
	# $52.2 @bool = 0
	.loc 1 84 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L195
	jmp .LL195
.LL182:
	# $48.0 @s32 = add @s32 $04.3, 8
	.loc 1 83 0
	add ecx, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L188 else L189
	jo .LL188
	jmp .LL189
.LL189:
	# $04.9 @s32 = $48.0
	.loc 1 83 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L184
	jmp .LL184
.LL188:
	# stop "The sum doesn't fit into @s32"
	.loc 1 83 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL185:
	# $41.2 @bool = 0
	.loc 1 82 0
	mov al, 0
	# $41.1 @bool = $41.2
	# goto L187
	jmp .LL187
.LL174:
	# $37.0 @s32 = add @s32 $04.2, 4
	.loc 1 81 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L180 else L181
	jo .LL180
	jmp .LL181
.LL181:
	# $04.10 @s32 = $37.0
	.loc 1 81 0
	# $04.3 @s32 = $04.10
	mov ecx, eax
	# goto L176
	jmp .LL176
.LL180:
	# stop "The sum doesn't fit into @s32"
	.loc 1 81 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL177:
	# $30.2 @bool = 0
	.loc 1 80 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L179
	jmp .LL179
.LL166:
	# $26.0 @s32 = add @s32 $04.1, 2
	.loc 1 79 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L172 else L173
	jo .LL172
	jmp .LL173
.LL173:
	# $04.11 @s32 = $26.0
	.loc 1 79 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L168
	jmp .LL168
.LL172:
	# stop "The sum doesn't fit into @s32"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 85
	jmp .Lstop
.LL169:
	# $19.2 @bool = 1
	.loc 1 78 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L171
	jmp .LL171
.LL158:
	# $15.0 @s32 = add @s32 0, 1
	.loc 1 77 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L164 else L165
	jo .LL164
	jmp .LL165
.LL165:
	# $04.12 @s32 = $15.0
	.loc 1 77 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L160
	jmp .LL160
.LL164:
	# stop "The sum doesn't fit into @s32"
	.loc 1 77 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 85
	jmp .Lstop
.LL161:
	# $08.2 @bool = 1
	.loc 1 76 0
	mov cl, 1
	# $08.1 @bool = $08.2
	# goto L163
	jmp .LL163
.size "arkoi_mask_s8_u64", .-"arkoi_mask_s8_u64"

.global "arkoi_mask_s32_u64"
.type "arkoi_mask_s32_u64", @function
"arkoi_mask_s32_u64":
	# $02.0 @s32 = $a.0
	mov edx, edi
	# $03.0 @u64 = $b.0
	# $04.0 @s32 = 0
	.loc 1 91 0
	mov eax, 0
	# $09.0 @bool = lth @s32 $02.0, 0
	.loc 1 92 0
	cmp edx, 0
	# if $09.0 then L211 else L212
	jl .LL211
	jmp .LL212
.LL212:
	# $10.0 @u64 = cast @s32 $02.0
	.loc 1 92 0
	movsxd rcx, edx
	# $11.0 @bool = lth @u64 $10.0, $03.0
	cmp rcx, rsi
	setb cl
	# $08.1 @bool = $11.0
	# goto L213
	jmp .LL213
.LL213:
	# if $08.1 then L208 else L209
	.loc 1 92 0
	test cl, cl
	jne .LL208
	jmp .LL209
.LL209:
	# $04.1 @s32 = $04.0
	mov ecx, eax
	# goto L210
	jmp .LL210
.LL210:
	# $20.0 @bool = lth @s32 $02.0, 0
	.loc 1 94 0
	cmp edx, 0
	# if $20.0 then L219 else L220
	jl .LL219
	jmp .LL220
.LL220:
	# $21.0 @u64 = cast @s32 $02.0
	.loc 1 94 0
	movsxd rax, edx
	# $22.0 @bool = loe @u64 $21.0, $03.0
	cmp rax, rsi
	setbe al
	# $19.1 @bool = $22.0
	# goto L221
	jmp .LL221
.LL221:
	# if $19.1 then L216 else L217
	.loc 1 94 0
	test al, al
	jne .LL216
	jmp .LL217
.LL217:
	# $04.2 @s32 = $04.1
	# goto L218
	jmp .LL218
.LL218:
	# $31.0 @bool = lth @s32 $02.0, 0
	.loc 1 96 0
	cmp edx, 0
	# if $31.0 then L227 else L228
	jl .LL227
	jmp .LL228
.LL228:
	# $32.0 @u64 = cast @s32 $02.0
	.loc 1 96 0
	movsxd rax, edx
	# $33.0 @bool = gth @u64 $32.0, $03.0
	cmp rax, rsi
	seta al
	# $30.1 @bool = $33.0
	# goto L229
	jmp .LL229
.LL229:
	# if $30.1 then L224 else L225
	.loc 1 96 0
	test al, al
	jne .LL224
	jmp .LL225
.LL225:
	# $04.3 @s32 = $04.2
	# goto L226
	jmp .LL226
.LL226:
	# $42.0 @bool = lth @s32 $02.0, 0
	.loc 1 98 0
	cmp edx, 0
	# if $42.0 then L235 else L236
	jl .LL235
	jmp .LL236
.LL236:
	# $43.0 @u64 = cast @s32 $02.0
	.loc 1 98 0
	movsxd rax, edx
	# $44.0 @bool = goe @u64 $43.0, $03.0
	cmp rax, rsi
	setae al
	# $41.1 @bool = $44.0
	# goto L237
	jmp .LL237
.LL237:
	# if $41.1 then L232 else L233
	.loc 1 98 0
	test al, al
	jne .LL232
	jmp .LL233
.LL233:
	# $04.4 @s32 = $04.3
	# goto L234
	jmp .LL234
.LL234:
	# $53.0 @bool = lth @s32 $02.0, 0
	.loc 1 100 0
	cmp edx, 0
	# if $53.0 then L243 else L244
	jl .LL243
	jmp .LL244
.LL244:
	# $54.0 @u64 = cast @s32 $02.0
	.loc 1 100 0
	movsxd rax, edx
	# $55.0 @bool = equ @u64 $54.0, $03.0
	cmp rax, rsi
	sete al
	# $52.1 @bool = $55.0
	# goto L245
	jmp .LL245
.LL245:
	# if $52.1 then L240 else L241
	.loc 1 100 0
	test al, al
	jne .LL240
	jmp .LL241
.LL241:
	# $04.5 @s32 = $04.4
	# goto L242
	jmp .LL242
.LL242:
	# $64.0 @bool = lth @s32 $02.0, 0
	.loc 1 102 0
	cmp edx, 0
	# if $64.0 then L251 else L252
	jl .LL251
	jmp .LL252
.LL252:
	# $65.0 @u64 = cast @s32 $02.0
	.loc 1 102 0
	movsxd rax, edx
	# $66.0 @bool = neq @u64 $65.0, $03.0
	cmp rax, rsi
	setne al
	# $63.1 @bool = $66.0
	# goto L253
	jmp .LL253
.LL253:
	# if $63.1 then L248 else L249
	.loc 1 102 0
	test al, al
	jne .LL248
	jmp .LL249
.LL249:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L250
	jmp .LL250
.LL250:
	# ret $04.6
	ret
.LL248:
	# $70.0 @s32 = add @s32 $04.5, 32
	.loc 1 103 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L254 else L255
	jo .LL254
	jmp .LL255
.LL255:
	# $04.7 @s32 = $70.0
	.loc 1 103 0
	# $04.6 @s32 = $04.7
	# goto L250
	jmp .LL250
.LL254:
	# stop "The sum doesn't fit into @s32"
	.loc 1 103 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 86
	jmp .Lstop
.LL251:
	# $63.2 @bool = 1
	.loc 1 102 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L253
	jmp .LL253
.LL240:
	# $59.0 @s32 = add @s32 $04.4, 16
	.loc 1 101 0
	add ecx, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L246 else L247
	jo .LL246
	jmp .LL247
.LL247:
	# $04.8 @s32 = $59.0
	.loc 1 101 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L242
	jmp .LL242
.LL246:
	# stop "The sum doesn't fit into @s32"
	.loc 1 101 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 86
	jmp .Lstop
.LL243:
	# $52.2 @bool = 0
	.loc 1 100 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L245
	jmp .LL245
.LL232:
	# $48.0 @s32 = add @s32 $04.3, 8
	.loc 1 99 0
	add ecx, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L238 else L239
	jo .LL238
	jmp .LL239
.LL239:
	# $04.9 @s32 = $48.0
	.loc 1 99 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L234
	jmp .LL234
.LL238:
	# stop "The sum doesn't fit into @s32"
	.loc 1 99 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 85
	jmp .Lstop
.LL235:
	# $41.2 @bool = 0
	.loc 1 98 0
	mov al, 0
	# $41.1 @bool = $41.2
	# goto L237
	jmp .LL237
.LL224:
	# $37.0 @s32 = add @s32 $04.2, 4
	.loc 1 97 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L230 else L231
	jo .LL230
	jmp .LL231
.LL231:
	# $04.10 @s32 = $37.0
	.loc 1 97 0
	# $04.3 @s32 = $04.10
	mov ecx, eax
	# goto L226
	jmp .LL226
.LL230:
	# stop "The sum doesn't fit into @s32"
	.loc 1 97 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 85
	jmp .Lstop
.LL227:
	# $30.2 @bool = 0
	.loc 1 96 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L229
	jmp .LL229
.LL216:
	# $26.0 @s32 = add @s32 $04.1, 2
	.loc 1 95 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L222 else L223
	jo .LL222
	jmp .LL223
.LL223:
	# $04.11 @s32 = $26.0
	.loc 1 95 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L218
	jmp .LL218
.LL222:
	# stop "The sum doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL219:
	# $19.2 @bool = 1
	.loc 1 94 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L221
	jmp .LL221
.LL208:
	# $15.0 @s32 = add @s32 0, 1
	.loc 1 93 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L214 else L215
	jo .LL214
	jmp .LL215
.LL215:
	# $04.12 @s32 = $15.0
	.loc 1 93 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L210
	jmp .LL210
.LL214:
	# stop "The sum doesn't fit into @s32"
	.loc 1 93 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 85
	jmp .Lstop
.LL211:
	# $08.2 @bool = 1
	.loc 1 92 0
	mov cl, 1
	# $08.1 @bool = $08.2
	# goto L213
	jmp .LL213
.size "arkoi_mask_s32_u64", .-"arkoi_mask_s32_u64"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:55:16: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:53:16: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:51:16: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:49:16: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:47:16: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:45:16: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:71:16: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:69:16: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:67:16: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:65:16: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:63:16: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:61:16: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:87:16: The sum doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:85:16: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:83:16: The sum doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:81:16: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:79:16: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:77:16: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:103:16: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:101:16: The sum doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:99:16: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:97:16: The sum doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:95:16: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:93:16: The sum doesn't fit into @s32\012"
