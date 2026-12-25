.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/unary_operators.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] integers, 0
	.loc 1 2 0
	call "arkoi_integers"
	# $04.0 @bool = neq @s32 $02.0, 0
	.loc 1 2 0
	cmp eax, 0
	setne al
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s32 = call[arkoi] floats, 0
	.loc 1 4 0
	call "arkoi_floats"
	# $08.0 @bool = neq @s32 $06.0, 0
	.loc 1 4 0
	cmp eax, 0
	setne al
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s32 = call[arkoi] precedence, 0
	.loc 1 6 0
	call "arkoi_precedence"
	# $12.0 @bool = neq @s32 $10.0, 0
	.loc 1 6 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @s32 = call[arkoi] plus, 0
	.loc 1 8 0
	call "arkoi_plus"
	# $16.0 @bool = neq @s32 $14.0, 0
	.loc 1 8 0
	cmp eax, 0
	setne al
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $18.0 @s32 = call[arkoi] logical_not, 0
	.loc 1 10 0
	call "arkoi_logical_not"
	# $20.0 @bool = neq @s32 $18.0, 0
	.loc 1 10 0
	cmp eax, 0
	setne al
	# if $20.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $01.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.5
	leave
	ret
.LL14:
	# $21.0 @s32 = call[arkoi] logical_not, 0
	.loc 1 11 0
	call "arkoi_logical_not"
	# $01.1 @s32 = $21.0
	.loc 1 11 0
	# $01.5 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL11:
	# $17.0 @s32 = call[arkoi] plus, 0
	.loc 1 9 0
	call "arkoi_plus"
	# $01.2 @s32 = $17.0
	.loc 1 9 0
	# $01.5 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] precedence, 0
	.loc 1 7 0
	call "arkoi_precedence"
	# $01.3 @s32 = $13.0
	.loc 1 7 0
	# $01.5 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] floats, 0
	.loc 1 5 0
	call "arkoi_floats"
	# $01.4 @s32 = $09.0
	.loc 1 5 0
	# $01.5 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] integers, 0
	.loc 1 3 0
	call "arkoi_integers"
	# $01.6 @s32 = $05.0
	.loc 1 3 0
	# $01.5 @s32 = $01.6
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_integers"
.type "arkoi_integers", @function
"arkoi_integers":
	# $05.0 @s32 = sub @s32 0, 5
	.loc 1 16 0
	mov r10d, 0
	sub r10d, 5
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	seto cl
	# if $06.0 then L22 else L23
	test cl, cl
	jnz .LL22
	jmp .LL23
.LL23:
	# $08.0 @bool = neq @s32 $05.0, -5
	.loc 1 16 0
	cmp eax, -5
	setne al
	# if $08.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $11.0 @s32 = sub @s32 0, 5
	.loc 1 18 0
	mov r10d, 0
	sub r10d, 5
	mov eax, r10d
	# $12.0 @bool = status overflow $11.0
	seto cl
	# if $12.0 then L27 else L28
	test cl, cl
	jnz .LL27
	jmp .LL28
.LL28:
	# $13.0 @s32 = sub @s32 0, $11.0
	.loc 1 18 0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L29 else L30
	test cl, cl
	jnz .LL29
	jmp .LL30
.LL30:
	# $16.0 @bool = neq @s32 $13.0, 5
	.loc 1 18 0
	cmp eax, 5
	setne al
	# if $16.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# goto L26
	jmp .LL26
.LL26:
	# $21.0 @s64 = sub @s64 0, -9000000000
	.loc 1 21 0
	mov r10, 0
	mov r11, -9000000000
	sub r10, r11
	mov rax, r10
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L34 else L35
	test cl, cl
	jnz .LL34
	jmp .LL35
.LL35:
	# $24.0 @bool = neq @s64 $21.0, 9000000000
	.loc 1 21 0
	mov r11, 9000000000
	cmp rax, r11
	setne al
	# if $24.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $30.0 @s32 = sub @s32 0, 200
	.loc 1 25 0
	mov r10d, 0
	sub r10d, 200
	mov eax, r10d
	# $31.0 @bool = status overflow $30.0
	seto cl
	# if $31.0 then L39 else L40
	test cl, cl
	jnz .LL39
	jmp .LL40
.LL40:
	# $33.0 @bool = neq @s32 $30.0, -200
	.loc 1 25 0
	cmp eax, -200
	setne al
	# if $33.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $37.0 @s32 = sub @s32 0, 1
	.loc 1 27 0
	mov r10d, 0
	sub r10d, 1
	mov ecx, r10d
	# $38.0 @bool = status overflow $37.0
	seto al
	# if $38.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $40.0 @bool = neq @s32 $37.0, -1
	.loc 1 27 0
	cmp ecx, -1
	setne al
	# if $40.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $45.0 @s32 = sub @s32 0, 2147483647
	.loc 1 31 0
	mov r10d, 0
	sub r10d, 2147483647
	mov eax, r10d
	# $46.0 @bool = status overflow $45.0
	seto cl
	# if $46.0 then L49 else L50
	test cl, cl
	jnz .LL49
	jmp .LL50
.LL50:
	# $48.0 @bool = neq @s32 $45.0, -2147483647
	.loc 1 31 0
	cmp eax, -2147483647
	setne al
	# if $48.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $01.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L18
	jmp .LL18
.LL18:
	# ret $01.6
	ret
.LL46:
	# $01.1 @s32 = 6
	.loc 1 32 0
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L18
	jmp .LL18
.LL49:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 31 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 94
	jmp .Lstop
.LL41:
	# $01.2 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L18
	jmp .LL18
.LL44:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 94
	jmp .Lstop
.LL36:
	# $01.3 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L18
	jmp .LL18
.LL39:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 94
	jmp .Lstop
.LL31:
	# $01.4 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L18
	jmp .LL18
.LL34:
	# stop "The negated value doesn't fit into @s64"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 94
	jmp .Lstop
.LL24:
	# $01.5 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L18
	jmp .LL18
.LL29:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 94
	jmp .Lstop
.LL27:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 94
	jmp .Lstop
.LL19:
	# $01.7 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L18
	jmp .LL18
.LL22:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 16 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 94
	jmp .Lstop
.size "arkoi_integers", .-"arkoi_integers"

.global "arkoi_floats"
.type "arkoi_floats", @function
"arkoi_floats":
	# $05.0 @f64 = sub @f64 -0, 1.5
	.loc 1 37 0
	movsd xmm10, QWORD PTR [rip + .Lfloat7]
	subsd xmm10, QWORD PTR [rip + .Lfloat8]
	movsd xmm8, xmm10
	# $07.0 @bool = neq @f64 $05.0, -1.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $07.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $12.0 @f32 = sub @f32 -0, 0.25
	.loc 1 40 0
	movss xmm10, DWORD PTR [rip + .Lfloat10]
	subss xmm10, DWORD PTR [rip + .Lfloat11]
	movss xmm8, xmm10
	# $14.0 @bool = neq @f32 $12.0, -0.25
	ucomiss xmm8, DWORD PTR [rip + .Lfloat12]
	setne al
	setp r10b
	or al, r10b
	# if $14.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $20.0 @f64 = sub @f64 -0, 0
	.loc 1 44 0
	movsd xmm10, QWORD PTR [rip + .Lfloat13]
	subsd xmm10, QWORD PTR [rip + .Lfloat14]
	movsd xmm8, xmm10
	# $21.0 @f64 = div @f64 1, $20.0
	movsd xmm10, QWORD PTR [rip + .Lfloat15]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $23.0 @bool = gth @f64 $21.0, 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat16]
	seta al
	# if $23.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $01.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L52
	jmp .LL52
.LL52:
	# ret $01.3
	ret
.LL59:
	# $01.1 @s32 = 9
	.loc 1 45 0
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L52
	jmp .LL52
.LL56:
	# $01.2 @s32 = 8
	.loc 1 41 0
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L52
	jmp .LL52
.LL53:
	# $01.4 @s32 = 7
	.loc 1 38 0
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L52
	jmp .LL52
.size "arkoi_floats", .-"arkoi_floats"

.global "arkoi_precedence"
.type "arkoi_precedence", @function
"arkoi_precedence":
	# $05.0 @s32 = sub @s32 0, 3
	.loc 1 51 0
	mov r10d, 0
	sub r10d, 3
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	seto cl
	# if $06.0 then L67 else L68
	test cl, cl
	jnz .LL67
	jmp .LL68
.LL68:
	# $08.0 @s32 = mul @s32 $05.0, 2
	.loc 1 51 0
	imul eax, 2
	# $10.0 @bool = neq @s32 $08.0, -6
	cmp eax, -6
	setne al
	# if $10.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $14.0 @s32 = sub @s32 0, 3
	.loc 1 53 0
	mov r10d, 0
	sub r10d, 3
	mov ecx, r10d
	# $15.0 @bool = status overflow $14.0
	seto al
	# if $15.0 then L72 else L73
	test al, al
	jnz .LL72
	jmp .LL73
.LL73:
	# $16.0 @s32 = mul @s32 2, $14.0
	.loc 1 53 0
	mov r10d, 2
	imul r10d, ecx
	mov eax, r10d
	# $18.0 @bool = neq @s32 $16.0, -6
	cmp eax, -6
	setne al
	# if $18.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL70:
	# goto L71
	jmp .LL71
.LL71:
	# $22.0 @s32 = add @s32 3, 1
	.loc 1 55 0
	mov r10d, 3
	add r10d, 1
	mov ecx, r10d
	# $23.0 @bool = status overflow $22.0
	seto al
	# if $23.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# $24.0 @s32 = sub @s32 0, $22.0
	.loc 1 55 0
	mov r10d, 0
	sub r10d, ecx
	mov eax, r10d
	# $25.0 @bool = status overflow $24.0
	seto cl
	# if $25.0 then L79 else L80
	test cl, cl
	jnz .LL79
	jmp .LL80
.LL80:
	# $27.0 @bool = neq @s32 $24.0, -4
	.loc 1 55 0
	cmp eax, -4
	setne al
	# if $27.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# goto L76
	jmp .LL76
.LL76:
	# $31.0 @s32 = sub @s32 0, 3
	.loc 1 57 0
	mov r10d, 0
	sub r10d, 3
	mov eax, r10d
	# $32.0 @bool = status overflow $31.0
	seto cl
	# if $32.0 then L84 else L85
	test cl, cl
	jnz .LL84
	jmp .LL85
.LL85:
	# $33.0 @s32 = sub @s32 10, $31.0
	.loc 1 57 0
	mov r10d, 10
	sub r10d, eax
	mov eax, r10d
	# $34.0 @bool = status overflow $33.0
	seto cl
	# if $34.0 then L86 else L87
	test cl, cl
	jnz .LL86
	jmp .LL87
.LL87:
	# $36.0 @bool = neq @s32 $33.0, 13
	.loc 1 57 0
	cmp eax, 13
	setne al
	# if $36.0 then L81 else L82
	test al, al
	jnz .LL81
	jmp .LL82
.LL82:
	# goto L83
	jmp .LL83
.LL83:
	# $39.0 @s32 = sub @s32 0, 5
	.loc 1 60 0
	mov r10d, 0
	sub r10d, 5
	mov eax, r10d
	# $40.0 @bool = status overflow $39.0
	seto cl
	# if $40.0 then L91 else L92
	test cl, cl
	jnz .LL91
	jmp .LL92
.LL92:
	# $42.0 @bool = neq @s32 $39.0, -5
	.loc 1 60 0
	cmp eax, -5
	setne al
	# if $42.0 then L88 else L89
	test al, al
	jnz .LL88
	jmp .LL89
.LL89:
	# $01.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L63
	jmp .LL63
.LL63:
	# ret $01.5
	ret
.LL88:
	# $01.1 @s32 = 14
	.loc 1 61 0
	mov eax, 14
	# $01.5 @s32 = $01.1
	# goto L63
	jmp .LL63
.LL91:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 60 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 94
	jmp .Lstop
.LL81:
	# $01.2 @s32 = 13
	.loc 1 58 0
	mov eax, 13
	# $01.5 @s32 = $01.2
	# goto L63
	jmp .LL63
.LL86:
	# stop "The difference doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 91
	jmp .Lstop
.LL84:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 95
	jmp .Lstop
.LL74:
	# $01.3 @s32 = 12
	.loc 1 56 0
	mov eax, 12
	# $01.5 @s32 = $01.3
	# goto L63
	jmp .LL63
.LL79:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 94
	jmp .Lstop
.LL77:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 85
	jmp .Lstop
.LL69:
	# $01.4 @s32 = 11
	.loc 1 54 0
	mov eax, 11
	# $01.5 @s32 = $01.4
	# goto L63
	jmp .LL63
.LL72:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 95
	jmp .Lstop
.LL64:
	# $01.6 @s32 = 10
	.loc 1 52 0
	mov eax, 10
	# $01.5 @s32 = $01.6
	# goto L63
	jmp .LL63
.LL67:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 94
	jmp .Lstop
.size "arkoi_precedence", .-"arkoi_precedence"

.global "arkoi_plus"
.type "arkoi_plus", @function
"arkoi_plus":
	# $06.0 @bool = neq @s32 -5, -5
	.loc 1 66 0
	mov r10d, -5
	cmp r10d, -5
	setne al
	# if $06.0 then L95 else L96
	test al, al
	jnz .LL95
	jmp .LL96
.LL96:
	# goto L97
	jmp .LL97
.LL97:
	# $13.0 @s32 = add @s32 200, 100
	.loc 1 70 0
	mov r10d, 200
	add r10d, 100
	mov ecx, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L101 else L102
	test al, al
	jnz .LL101
	jmp .LL102
.LL102:
	# $16.0 @bool = neq @s32 $13.0, 300
	.loc 1 70 0
	cmp ecx, 300
	setne al
	# if $16.0 then L98 else L99
	test al, al
	jnz .LL98
	jmp .LL99
.LL99:
	# goto L100
	jmp .LL100
.LL100:
	# $22.0 @bool = neq @f64 -1.5, -1.5
	.loc 1 73 0
	movsd xmm10, QWORD PTR [rip + .Lfloat24]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat25]
	setne al
	setp r10b
	or al, r10b
	# if $22.0 then L103 else L104
	test al, al
	jnz .LL103
	jmp .LL104
.LL104:
	# goto L105
	jmp .LL105
.LL105:
	# $25.0 @s32 = sub @s32 0, -5
	.loc 1 75 0
	mov r10d, 0
	sub r10d, -5
	mov ecx, r10d
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L109 else L110
	test al, al
	jnz .LL109
	jmp .LL110
.LL110:
	# $28.0 @bool = neq @s32 $25.0, 5
	.loc 1 75 0
	cmp ecx, 5
	setne al
	# if $28.0 then L106 else L107
	test al, al
	jnz .LL106
	jmp .LL107
.LL107:
	# goto L108
	jmp .LL108
.LL108:
	# $32.0 @bool = neq @s32 5, 5
	.loc 1 77 0
	mov r10d, 5
	cmp r10d, 5
	setne al
	# if $32.0 then L111 else L112
	test al, al
	jnz .LL111
	jmp .LL112
.LL112:
	# $01.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L94
	jmp .LL94
.LL94:
	# ret $01.5
	ret
.LL111:
	# $01.1 @s32 = 19
	.loc 1 78 0
	mov eax, 19
	# $01.5 @s32 = $01.1
	# goto L94
	jmp .LL94
.LL106:
	# $01.2 @s32 = 18
	.loc 1 76 0
	mov eax, 18
	# $01.5 @s32 = $01.2
	# goto L94
	jmp .LL94
.LL109:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 94
	jmp .Lstop
.LL103:
	# $01.3 @s32 = 17
	.loc 1 74 0
	mov eax, 17
	# $01.5 @s32 = $01.3
	# goto L94
	jmp .LL94
.LL98:
	# $01.4 @s32 = 16
	.loc 1 71 0
	mov eax, 16
	# $01.5 @s32 = $01.4
	# goto L94
	jmp .LL94
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 84
	jmp .Lstop
.LL95:
	# $01.6 @s32 = 15
	.loc 1 67 0
	mov eax, 15
	# $01.5 @s32 = $01.6
	# goto L94
	jmp .LL94
.size "arkoi_plus", .-"arkoi_plus"

.global "arkoi_logical_not"
.type "arkoi_logical_not", @function
"arkoi_logical_not":
	# $06.0 @bool = equ @bool 0, 0
	.loc 1 83 0
	mov r10b, 0
	cmp r10b, 0
	sete al
	# $09.0 @bool = neq @bool $06.0, 1
	.loc 1 84 0
	cmp al, 1
	setne al
	# if $09.0 then L116 else L117
	test al, al
	jnz .LL116
	jmp .LL117
.LL117:
	# goto L118
	jmp .LL118
.LL118:
	# $12.0 @bool = equ @bool 0, 0
	.loc 1 86 0
	mov r10b, 0
	cmp r10b, 0
	sete al
	# $13.0 @bool = equ @bool $12.0, 0
	cmp al, 0
	sete al
	# if $13.0 then L119 else L120
	test al, al
	jnz .LL119
	jmp .LL120
.LL120:
	# goto L121
	jmp .LL121
.LL121:
	# $20.0 @bool = equ @bool 0, 0
	.loc 1 90 0
	mov r10b, 0
	cmp r10b, 0
	sete al
	# $23.0 @bool = neq @bool $20.0, 1
	.loc 1 91 0
	cmp al, 1
	setne al
	# if $23.0 then L122 else L123
	test al, al
	jnz .LL122
	jmp .LL123
.LL123:
	# goto L124
	jmp .LL124
.LL124:
	# $28.0 @bool = equ @bool 1, 0
	.loc 1 94 0
	mov r10b, 1
	cmp r10b, 0
	sete al
	# if $28.0 then L125 else L126
	test al, al
	jnz .LL125
	jmp .LL126
.LL126:
	# goto L127
	jmp .LL127
.LL127:
	# $34.0 @bool = equ @bool 0, 0
	.loc 1 97 0
	mov r10b, 0
	cmp r10b, 0
	sete al
	# $35.0 @bool = equ @bool $34.0, 0
	cmp al, 0
	sete al
	# if $35.0 then L128 else L129
	test al, al
	jnz .LL128
	jmp .LL129
.LL129:
	# goto L130
	jmp .LL130
.LL130:
	# $42.0 @bool = equ @s32 5, 1
	.loc 1 101 0
	mov r10d, 5
	cmp r10d, 1
	sete al
	# $43.0 @bool = equ @bool $42.0, 0
	cmp al, 0
	sete al
	# $46.0 @bool = neq @bool $43.0, 1
	.loc 1 102 0
	cmp al, 1
	setne al
	# if $46.0 then L131 else L132
	test al, al
	jnz .LL131
	jmp .LL132
.LL132:
	# goto L133
	jmp .LL133
.LL133:
	# $53.0 @bool = 0
	.loc 1 107 0
	mov cl, 0
	# $55.0 @bool = equ @bool 1, 0
	mov r10b, 1
	cmp r10b, 0
	sete dl
	# $53.1 @bool = $53.0
	mov al, cl
	# if $55.0 then L135 else L136
	test dl, dl
	jnz .LL135
	jmp .LL136
.LL136:
	# if $53.1 then L137 else L138
	.loc 1 108 0
	test al, al
	jnz .LL137
	jmp .LL138
.LL138:
	# $01.0 @s32 = 0
	.loc 1 110 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L115
	jmp .LL115
.LL115:
	# ret $01.7
	ret
.LL137:
	# $01.1 @s32 = 26
	.loc 1 109 0
	mov eax, 26
	# $01.7 @s32 = $01.1
	# goto L115
	jmp .LL115
.LL135:
	# $53.1 @bool = $53.0
	mov al, cl
	# goto L136
	.loc 1 107 0
	jmp .LL136
.LL131:
	# $01.2 @s32 = 25
	.loc 1 103 0
	mov eax, 25
	# $01.7 @s32 = $01.2
	# goto L115
	jmp .LL115
.LL128:
	# $01.3 @s32 = 24
	.loc 1 98 0
	mov eax, 24
	# $01.7 @s32 = $01.3
	# goto L115
	jmp .LL115
.LL125:
	# $01.4 @s32 = 23
	.loc 1 95 0
	mov eax, 23
	# $01.7 @s32 = $01.4
	# goto L115
	jmp .LL115
.LL122:
	# $01.5 @s32 = 22
	.loc 1 92 0
	mov eax, 22
	# $01.7 @s32 = $01.5
	# goto L115
	jmp .LL115
.LL119:
	# $01.6 @s32 = 21
	.loc 1 87 0
	mov eax, 21
	# $01.7 @s32 = $01.6
	# goto L115
	jmp .LL115
.LL116:
	# $01.8 @s32 = 20
	.loc 1 85 0
	mov eax, 20
	# $01.7 @s32 = $01.8
	# goto L115
	jmp .LL115
.size "arkoi_logical_not", .-"arkoi_logical_not"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat7: .double	-0
	.Lfloat8: .double	1.5
	.Lfloat9: .double	-1.5
	.Lfloat10: .float	-0
	.Lfloat11: .float	0.25
	.Lfloat12: .float	-0.25
	.Lfloat13: .double	-0
	.Lfloat14: .double	0
	.Lfloat15: .double	1
	.Lfloat16: .double	0
	.Lfloat24: .double	-1.5
	.Lfloat25: .double	-1.5
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/unary_operators.ark:31:8: The negated value doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/unary_operators.ark:27:8: The negated value doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/unary_operators.ark:25:8: The negated value doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/unary_operators.ark:21:8: The negated value doesn't fit into @s64\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/unary_operators.ark:18:8: The negated value doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/unary_operators.ark:18:9: The negated value doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/unary_operators.ark:16:8: The negated value doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/unary_operators.ark:60:8: The negated value doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/unary_operators.ark:57:8: The difference doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/unary_operators.ark:57:13: The negated value doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/unary_operators.ark:55:8: The negated value doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/unary_operators.ark:55:10: The sum doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/unary_operators.ark:53:12: The negated value doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/unary_operators.ark:51:8: The negated value doesn't fit into @s32\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/unary_operators.ark:75:8: The negated value doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/unary_operators.ark:70:8: The sum doesn't fit into @s32\012"
