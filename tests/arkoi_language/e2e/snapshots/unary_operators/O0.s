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
	mov ecx, eax
	# $03.0 @s32 = 0
	.loc 1 2 0
	mov eax, 0
	# $04.0 @bool = neq @s32 $02.0, 0
	cmp ecx, 0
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
	mov ecx, eax
	# $07.0 @s32 = 0
	.loc 1 4 0
	mov eax, 0
	# $08.0 @bool = neq @s32 $06.0, 0
	cmp ecx, 0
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
	# $11.0 @s32 = 0
	.loc 1 6 0
	mov ecx, 0
	# $12.0 @bool = neq @s32 $10.0, 0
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
	# $15.0 @s32 = 0
	.loc 1 8 0
	mov ecx, 0
	# $16.0 @bool = neq @s32 $14.0, 0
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
	mov ecx, eax
	# $19.0 @s32 = 0
	.loc 1 10 0
	mov eax, 0
	# $20.0 @bool = neq @s32 $18.0, 0
	cmp ecx, 0
	setne al
	# if $20.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $22.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $23.0 @s32 = $01.5
	# ret $23.0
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
	# $03.0 @s32 = 5
	.loc 1 15 0
	mov eax, 5
	# $02.0 @s32 = 5
	mov eax, 5
	# $04.0 @s32 = 5
	.loc 1 16 0
	mov eax, 5
	# $05.0 @s32 = sub @s32 0, 5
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
	# $07.0 @s32 = -5
	.loc 1 16 0
	mov ecx, -5
	# $08.0 @bool = neq @s32 $05.0, -5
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
	# $10.0 @s32 = 5
	.loc 1 18 0
	mov eax, 5
	# $11.0 @s32 = sub @s32 0, 5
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
	# $15.0 @s32 = 5
	.loc 1 18 0
	mov ecx, 5
	# $16.0 @bool = neq @s32 $13.0, 5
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
	# $19.0 @s64 = -9000000000
	.loc 1 20 0
	mov rax, -9000000000
	# $18.0 @s64 = -9000000000
	mov rax, -9000000000
	# $20.0 @s64 = -9000000000
	.loc 1 21 0
	mov rax, -9000000000
	# $21.0 @s64 = sub @s64 0, -9000000000
	mov r10, 0
	mov r11, -9000000000
	sub r10, r11
	mov rcx, r10
	# $22.0 @bool = status overflow $21.0
	seto al
	# if $22.0 then L34 else L35
	test al, al
	jnz .LL34
	jmp .LL35
.LL35:
	# $23.0 @s64 = 9000000000
	.loc 1 21 0
	mov rax, 9000000000
	# $24.0 @bool = neq @s64 $21.0, 9000000000
	mov r11, 9000000000
	cmp rcx, r11
	setne al
	# if $24.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $27.0 @u8 = 200
	.loc 1 24 0
	mov al, 200
	# $26.0 @u8 = 200
	mov al, 200
	# $28.0 @u8 = 200
	.loc 1 25 0
	mov al, 200
	# $29.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx eax, r10b
	# $30.0 @s32 = sub @s32 0, $29.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $31.0 @bool = status overflow $30.0
	seto cl
	# if $31.0 then L39 else L40
	test cl, cl
	jnz .LL39
	jmp .LL40
.LL40:
	# $32.0 @s32 = -200
	.loc 1 25 0
	mov ecx, -200
	# $33.0 @bool = neq @s32 $30.0, -200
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
	# $35.0 @bool = 1
	.loc 1 27 0
	mov al, 1
	# $36.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov eax, r10d
	# $37.0 @s32 = sub @s32 0, $36.0
	mov r10d, 0
	sub r10d, eax
	mov ecx, r10d
	# $38.0 @bool = status overflow $37.0
	seto al
	# if $38.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $39.0 @s32 = -1
	.loc 1 27 0
	mov eax, -1
	# $40.0 @bool = neq @s32 $37.0, -1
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
	# $43.0 @s32 = 2147483647
	.loc 1 30 0
	mov eax, 2147483647
	# $42.0 @s32 = 2147483647
	mov eax, 2147483647
	# $44.0 @s32 = 2147483647
	.loc 1 31 0
	mov eax, 2147483647
	# $45.0 @s32 = sub @s32 0, 2147483647
	mov r10d, 0
	sub r10d, 2147483647
	mov ecx, r10d
	# $46.0 @bool = status overflow $45.0
	seto al
	# if $46.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# $47.0 @s32 = -2147483647
	.loc 1 31 0
	mov eax, -2147483647
	# $48.0 @bool = neq @s32 $45.0, -2147483647
	cmp ecx, -2147483647
	setne al
	# if $48.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $50.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L18
	jmp .LL18
.LL18:
	# $51.0 @s32 = $01.6
	# ret $51.0
	ret
.LL46:
	# $49.0 @s32 = 6
	.loc 1 32 0
	mov eax, 6
	# $01.1 @s32 = 6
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
	# $41.0 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.2 @s32 = 5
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
	# $34.0 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.3 @s32 = 4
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
	# $25.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.4 @s32 = 3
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
	# $17.0 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.5 @s32 = 2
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
	# $09.0 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# $01.7 @s32 = 1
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
	# $03.0 @f64 = 1.5
	.loc 1 36 0
	movsd xmm8, QWORD PTR [rip + .Lfloat7]
	# $02.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $04.0 @f64 = 1.5
	.loc 1 37 0
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# $05.0 @f64 = sub @f64 -0, 1.5
	movsd xmm10, QWORD PTR [rip + .Lfloat10]
	subsd xmm10, QWORD PTR [rip + .Lfloat11]
	movsd xmm9, xmm10
	# $06.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# $07.0 @bool = neq @f64 $05.0, -1.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat13]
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
	# $10.0 @f32 = 0.25
	.loc 1 39 0
	movss xmm8, DWORD PTR [rip + .Lfloat14]
	# $09.0 @f32 = 0.25
	movss xmm8, DWORD PTR [rip + .Lfloat15]
	# $11.0 @f32 = 0.25
	.loc 1 40 0
	movss xmm8, DWORD PTR [rip + .Lfloat16]
	# $12.0 @f32 = sub @f32 -0, 0.25
	movss xmm10, DWORD PTR [rip + .Lfloat17]
	subss xmm10, DWORD PTR [rip + .Lfloat18]
	movss xmm8, xmm10
	# $13.0 @f32 = -0.25
	movss xmm9, DWORD PTR [rip + .Lfloat19]
	# $14.0 @bool = neq @f32 $12.0, -0.25
	ucomiss xmm8, DWORD PTR [rip + .Lfloat20]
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
	# $17.0 @f64 = 0
	.loc 1 43 0
	movsd xmm8, QWORD PTR [rip + .Lfloat21]
	# $16.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat22]
	# $18.0 @f64 = 1
	.loc 1 44 0
	movsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $19.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $20.0 @f64 = sub @f64 -0, 0
	movsd xmm10, QWORD PTR [rip + .Lfloat25]
	subsd xmm10, QWORD PTR [rip + .Lfloat26]
	movsd xmm8, xmm10
	# $21.0 @f64 = div @f64 1, $20.0
	movsd xmm10, QWORD PTR [rip + .Lfloat27]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $22.0 @f64 = 0
	movsd xmm9, QWORD PTR [rip + .Lfloat28]
	# $23.0 @bool = gth @f64 $21.0, 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat29]
	seta al
	# if $23.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $25.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L52
	jmp .LL52
.LL52:
	# $26.0 @s32 = $01.3
	# ret $26.0
	ret
.LL59:
	# $24.0 @s32 = 9
	.loc 1 45 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L52
	jmp .LL52
.LL56:
	# $15.0 @s32 = 8
	.loc 1 41 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L52
	jmp .LL52
.LL53:
	# $08.0 @s32 = 7
	.loc 1 38 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L52
	jmp .LL52
.size "arkoi_floats", .-"arkoi_floats"

.global "arkoi_precedence"
.type "arkoi_precedence", @function
"arkoi_precedence":
	# $03.0 @s32 = 3
	.loc 1 49 0
	mov eax, 3
	# $02.0 @s32 = 3
	mov eax, 3
	# $04.0 @s32 = 3
	.loc 1 51 0
	mov eax, 3
	# $05.0 @s32 = sub @s32 0, 3
	mov r10d, 0
	sub r10d, 3
	mov ecx, r10d
	# $06.0 @bool = status overflow $05.0
	seto al
	# if $06.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# $07.0 @s32 = 2
	.loc 1 51 0
	mov eax, 2
	# $08.0 @s32 = mul @s32 $05.0, 2
	imul ecx, 2
	# $09.0 @s32 = -6
	mov eax, -6
	# $10.0 @bool = neq @s32 $08.0, -6
	cmp ecx, -6
	setne al
	# if $10.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $12.0 @s32 = 2
	.loc 1 53 0
	mov eax, 2
	# $13.0 @s32 = 3
	mov eax, 3
	# $14.0 @s32 = sub @s32 0, 3
	mov r10d, 0
	sub r10d, 3
	mov eax, r10d
	# $15.0 @bool = status overflow $14.0
	seto cl
	# if $15.0 then L72 else L73
	test cl, cl
	jnz .LL72
	jmp .LL73
.LL73:
	# $16.0 @s32 = mul @s32 2, $14.0
	.loc 1 53 0
	mov r10d, 2
	imul r10d, eax
	mov eax, r10d
	# $17.0 @s32 = -6
	mov ecx, -6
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
	# $20.0 @s32 = 3
	.loc 1 55 0
	mov eax, 3
	# $21.0 @s32 = 1
	mov eax, 1
	# $22.0 @s32 = add @s32 3, 1
	mov r10d, 3
	add r10d, 1
	mov eax, r10d
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L77 else L78
	test cl, cl
	jnz .LL77
	jmp .LL78
.LL78:
	# $24.0 @s32 = sub @s32 0, $22.0
	.loc 1 55 0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $25.0 @bool = status overflow $24.0
	seto cl
	# if $25.0 then L79 else L80
	test cl, cl
	jnz .LL79
	jmp .LL80
.LL80:
	# $26.0 @s32 = -4
	.loc 1 55 0
	mov ecx, -4
	# $27.0 @bool = neq @s32 $24.0, -4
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
	# $29.0 @s32 = 10
	.loc 1 57 0
	mov eax, 10
	# $30.0 @s32 = 3
	mov eax, 3
	# $31.0 @s32 = sub @s32 0, 3
	mov r10d, 0
	sub r10d, 3
	mov ecx, r10d
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# $33.0 @s32 = sub @s32 10, $31.0
	.loc 1 57 0
	mov r10d, 10
	sub r10d, ecx
	mov ecx, r10d
	# $34.0 @bool = status overflow $33.0
	seto al
	# if $34.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $35.0 @s32 = 13
	.loc 1 57 0
	mov eax, 13
	# $36.0 @bool = neq @s32 $33.0, 13
	cmp ecx, 13
	setne al
	# if $36.0 then L81 else L82
	test al, al
	jnz .LL81
	jmp .LL82
.LL82:
	# goto L83
	jmp .LL83
.LL83:
	# $38.0 @s32 = 5
	.loc 1 60 0
	mov eax, 5
	# $39.0 @s32 = sub @s32 0, 5
	mov r10d, 0
	sub r10d, 5
	mov ecx, r10d
	# $40.0 @bool = status overflow $39.0
	seto al
	# if $40.0 then L91 else L92
	test al, al
	jnz .LL91
	jmp .LL92
.LL92:
	# $41.0 @s32 = -5
	.loc 1 60 0
	mov eax, -5
	# $42.0 @bool = neq @s32 $39.0, -5
	cmp ecx, -5
	setne al
	# if $42.0 then L88 else L89
	test al, al
	jnz .LL88
	jmp .LL89
.LL89:
	# $44.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L63
	jmp .LL63
.LL63:
	# $45.0 @s32 = $01.5
	# ret $45.0
	ret
.LL88:
	# $43.0 @s32 = 14
	.loc 1 61 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.5 @s32 = $01.1
	# goto L63
	jmp .LL63
.LL91:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 60 0
	lea rsi, QWORD PTR [rip + .Ltext30]
	mov rdx, 94
	jmp .Lstop
.LL81:
	# $37.0 @s32 = 13
	.loc 1 58 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.5 @s32 = $01.2
	# goto L63
	jmp .LL63
.LL86:
	# stop "The difference doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext31]
	mov rdx, 91
	jmp .Lstop
.LL84:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 95
	jmp .Lstop
.LL74:
	# $28.0 @s32 = 12
	.loc 1 56 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.5 @s32 = $01.3
	# goto L63
	jmp .LL63
.LL79:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext33]
	mov rdx, 94
	jmp .Lstop
.LL77:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 85
	jmp .Lstop
.LL69:
	# $19.0 @s32 = 11
	.loc 1 54 0
	mov eax, 11
	# $01.4 @s32 = 11
	mov eax, 11
	# $01.5 @s32 = $01.4
	# goto L63
	jmp .LL63
.LL72:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext35]
	mov rdx, 95
	jmp .Lstop
.LL64:
	# $11.0 @s32 = 10
	.loc 1 52 0
	mov eax, 10
	# $01.6 @s32 = 10
	mov eax, 10
	# $01.5 @s32 = $01.6
	# goto L63
	jmp .LL63
.LL67:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext36]
	mov rdx, 94
	jmp .Lstop
.size "arkoi_precedence", .-"arkoi_precedence"

.global "arkoi_plus"
.type "arkoi_plus", @function
"arkoi_plus":
	# $03.0 @s32 = -5
	.loc 1 65 0
	mov eax, -5
	# $02.0 @s32 = -5
	mov eax, -5
	# $04.0 @s32 = -5
	.loc 1 66 0
	mov eax, -5
	# $05.0 @s32 = -5
	mov eax, -5
	# $06.0 @bool = neq @s32 -5, -5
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
	# $09.0 @u8 = 200
	.loc 1 69 0
	mov al, 200
	# $08.0 @u8 = 200
	mov al, 200
	# $10.0 @u8 = 200
	.loc 1 70 0
	mov al, 200
	# $11.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx ecx, r10b
	# $12.0 @s32 = 100
	mov eax, 100
	# $13.0 @s32 = add @s32 $11.0, 100
	add ecx, 100
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L101 else L102
	test al, al
	jnz .LL101
	jmp .LL102
.LL102:
	# $15.0 @s32 = 300
	.loc 1 70 0
	mov eax, 300
	# $16.0 @bool = neq @s32 $13.0, 300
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
	# $19.0 @f64 = -1.5
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rip + .Lfloat37]
	# $18.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat38]
	# $20.0 @f64 = -1.5
	.loc 1 73 0
	movsd xmm8, QWORD PTR [rip + .Lfloat39]
	# $21.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat40]
	# $22.0 @bool = neq @f64 -1.5, -1.5
	movsd xmm10, QWORD PTR [rip + .Lfloat41]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat42]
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
	# $24.0 @s32 = -5
	.loc 1 75 0
	mov eax, -5
	# $25.0 @s32 = sub @s32 0, -5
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
	# $27.0 @s32 = 5
	.loc 1 75 0
	mov eax, 5
	# $28.0 @bool = neq @s32 $25.0, 5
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
	# $30.0 @s32 = 5
	.loc 1 77 0
	mov eax, 5
	# $31.0 @s32 = 5
	mov eax, 5
	# $32.0 @bool = neq @s32 5, 5
	mov r10d, 5
	cmp r10d, 5
	setne al
	# if $32.0 then L111 else L112
	test al, al
	jnz .LL111
	jmp .LL112
.LL112:
	# $34.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L94
	jmp .LL94
.LL94:
	# $35.0 @s32 = $01.5
	# ret $35.0
	ret
.LL111:
	# $33.0 @s32 = 19
	.loc 1 78 0
	mov eax, 19
	# $01.1 @s32 = 19
	mov eax, 19
	# $01.5 @s32 = $01.1
	# goto L94
	jmp .LL94
.LL106:
	# $29.0 @s32 = 18
	.loc 1 76 0
	mov eax, 18
	# $01.2 @s32 = 18
	mov eax, 18
	# $01.5 @s32 = $01.2
	# goto L94
	jmp .LL94
.LL109:
	# stop "The negated value doesn't fit into @s32"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext43]
	mov rdx, 94
	jmp .Lstop
.LL103:
	# $23.0 @s32 = 17
	.loc 1 74 0
	mov eax, 17
	# $01.3 @s32 = 17
	mov eax, 17
	# $01.5 @s32 = $01.3
	# goto L94
	jmp .LL94
.LL98:
	# $17.0 @s32 = 16
	.loc 1 71 0
	mov eax, 16
	# $01.4 @s32 = 16
	mov eax, 16
	# $01.5 @s32 = $01.4
	# goto L94
	jmp .LL94
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext44]
	mov rdx, 84
	jmp .Lstop
.LL95:
	# $07.0 @s32 = 15
	.loc 1 67 0
	mov eax, 15
	# $01.6 @s32 = 15
	mov eax, 15
	# $01.5 @s32 = $01.6
	# goto L94
	jmp .LL94
.size "arkoi_plus", .-"arkoi_plus"

.global "arkoi_logical_not"
.type "arkoi_logical_not", @function
"arkoi_logical_not":
	# $03.0 @bool = 0
	.loc 1 82 0
	mov al, 0
	# $02.0 @bool = 0
	mov al, 0
	# $05.0 @bool = 0
	.loc 1 83 0
	mov al, 0
	# $06.0 @bool = equ @bool 0, 0
	mov r10b, 0
	cmp r10b, 0
	sete al
	# $04.0 @bool = $06.0
	# $07.0 @bool = $04.0
	.loc 1 84 0
	mov cl, al
	# $08.0 @bool = 1
	mov al, 1
	# $09.0 @bool = neq @bool $07.0, 1
	cmp cl, 1
	setne al
	# if $09.0 then L116 else L117
	test al, al
	jnz .LL116
	jmp .LL117
.LL117:
	# goto L118
	jmp .LL118
.LL118:
	# $11.0 @bool = 0
	.loc 1 86 0
	mov al, 0
	# $12.0 @bool = equ @bool 0, 0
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
	# $16.0 @s32 = 0
	.loc 1 89 0
	mov eax, 0
	# $15.0 @s32 = 0
	mov eax, 0
	# $18.0 @s32 = 0
	.loc 1 90 0
	mov eax, 0
	# $19.0 @bool = cast @s32 0
	mov r10d, 0
	cmp r10d, 0
	setne r10b
	mov al, r10b
	# $20.0 @bool = equ @bool $19.0, 0
	cmp al, 0
	sete al
	# $17.0 @bool = $20.0
	# $21.0 @bool = $17.0
	.loc 1 91 0
	# $22.0 @bool = 1
	mov cl, 1
	# $23.0 @bool = neq @bool $21.0, 1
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
	# $25.0 @s32 = 3
	.loc 1 93 0
	mov eax, 3
	# $15.1 @s32 = 3
	mov eax, 3
	# $26.0 @s32 = 3
	.loc 1 94 0
	mov eax, 3
	# $27.0 @bool = cast @s32 3
	mov r10d, 3
	cmp r10d, 0
	setne r10b
	mov al, r10b
	# $28.0 @bool = equ @bool $27.0, 0
	cmp al, 0
	sete al
	# if $28.0 then L125 else L126
	test al, al
	jnz .LL125
	jmp .LL126
.LL126:
	# goto L127
	jmp .LL127
.LL127:
	# $31.0 @f64 = 0
	.loc 1 96 0
	movsd xmm8, QWORD PTR [rip + .Lfloat45]
	# $30.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat46]
	# $32.0 @f64 = 0
	.loc 1 97 0
	movsd xmm8, QWORD PTR [rip + .Lfloat47]
	# $33.0 @bool = cast @f64 0
	xorps xmm11, xmm11
	ucomisd xmm11, QWORD PTR [rip + .Lfloat48]
	setne r10b
	setp r11b
	or r10b, r11b
	mov al, r10b
	# $34.0 @bool = equ @bool $33.0, 0
	cmp al, 0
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
	# $38.0 @s32 = 5
	.loc 1 100 0
	mov eax, 5
	# $37.0 @s32 = 5
	mov eax, 5
	# $40.0 @s32 = 5
	.loc 1 101 0
	mov eax, 5
	# $41.0 @s32 = 1
	mov eax, 1
	# $42.0 @bool = equ @s32 5, 1
	mov r10d, 5
	cmp r10d, 1
	sete al
	# $43.0 @bool = equ @bool $42.0, 0
	cmp al, 0
	sete al
	# $39.0 @bool = $43.0
	# $44.0 @bool = $39.0
	.loc 1 102 0
	# $45.0 @bool = 1
	mov cl, 1
	# $46.0 @bool = neq @bool $44.0, 1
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
	# $49.0 @bool = 1
	.loc 1 105 0
	mov al, 1
	# $48.0 @bool = 1
	mov al, 1
	# $51.0 @bool = 0
	.loc 1 106 0
	mov al, 0
	# $50.0 @bool = 0
	mov al, 0
	# $53.0 @bool = 0
	.loc 1 107 0
	mov al, 0
	# $54.0 @bool = 1
	mov cl, 1
	# $55.0 @bool = equ @bool 1, 0
	mov r10b, 1
	cmp r10b, 0
	sete cl
	# $53.1 @bool = $53.0
	mov dl, al
	# if $55.0 then L135 else L136
	test cl, cl
	jnz .LL135
	jmp .LL136
.LL136:
	# $57.0 @bool = $53.1
	.loc 1 107 0
	mov al, dl
	# $52.0 @bool = $57.0
	# $58.0 @bool = $52.0
	.loc 1 108 0
	# if $58.0 then L137 else L138
	test al, al
	jnz .LL137
	jmp .LL138
.LL138:
	# $60.0 @s32 = 0
	.loc 1 110 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L115
	jmp .LL115
.LL115:
	# $61.0 @s32 = $01.7
	# ret $61.0
	ret
.LL137:
	# $59.0 @s32 = 26
	.loc 1 109 0
	mov eax, 26
	# $01.1 @s32 = 26
	mov eax, 26
	# $01.7 @s32 = $01.1
	# goto L115
	jmp .LL115
.LL135:
	# $56.0 @bool = 0
	.loc 1 107 0
	mov cl, 0
	# $53.1 @bool = $53.0
	mov dl, al
	# goto L136
	jmp .LL136
.LL131:
	# $47.0 @s32 = 25
	.loc 1 103 0
	mov eax, 25
	# $01.2 @s32 = 25
	mov eax, 25
	# $01.7 @s32 = $01.2
	# goto L115
	jmp .LL115
.LL128:
	# $36.0 @s32 = 24
	.loc 1 98 0
	mov eax, 24
	# $01.3 @s32 = 24
	mov eax, 24
	# $01.7 @s32 = $01.3
	# goto L115
	jmp .LL115
.LL125:
	# $29.0 @s32 = 23
	.loc 1 95 0
	mov eax, 23
	# $01.4 @s32 = 23
	mov eax, 23
	# $01.7 @s32 = $01.4
	# goto L115
	jmp .LL115
.LL122:
	# $24.0 @s32 = 22
	.loc 1 92 0
	mov eax, 22
	# $01.5 @s32 = 22
	mov eax, 22
	# $01.7 @s32 = $01.5
	# goto L115
	jmp .LL115
.LL119:
	# $14.0 @s32 = 21
	.loc 1 87 0
	mov eax, 21
	# $01.6 @s32 = 21
	mov eax, 21
	# $01.7 @s32 = $01.6
	# goto L115
	jmp .LL115
.LL116:
	# $10.0 @s32 = 20
	.loc 1 85 0
	mov eax, 20
	# $01.8 @s32 = 20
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
	.Lfloat7: .double	1.5
	.Lfloat8: .double	1.5
	.Lfloat9: .double	1.5
	.Lfloat10: .double	-0
	.Lfloat11: .double	1.5
	.Lfloat12: .double	-1.5
	.Lfloat13: .double	-1.5
	.Lfloat14: .float	0.25
	.Lfloat15: .float	0.25
	.Lfloat16: .float	0.25
	.Lfloat17: .float	-0
	.Lfloat18: .float	0.25
	.Lfloat19: .float	-0.25
	.Lfloat20: .float	-0.25
	.Lfloat21: .double	0
	.Lfloat22: .double	0
	.Lfloat23: .double	1
	.Lfloat24: .double	0
	.Lfloat25: .double	-0
	.Lfloat26: .double	0
	.Lfloat27: .double	1
	.Lfloat28: .double	0
	.Lfloat29: .double	0
	.Lfloat37: .double	-1.5
	.Lfloat38: .double	-1.5
	.Lfloat39: .double	-1.5
	.Lfloat40: .double	-1.5
	.Lfloat41: .double	-1.5
	.Lfloat42: .double	-1.5
	.Lfloat45: .double	0
	.Lfloat46: .double	0
	.Lfloat47: .double	0
	.Lfloat48: .double	0
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/unary_operators.ark:31:8: The negated value doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/unary_operators.ark:27:8: The negated value doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/unary_operators.ark:25:8: The negated value doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/unary_operators.ark:21:8: The negated value doesn't fit into @s64\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/unary_operators.ark:18:8: The negated value doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/unary_operators.ark:18:9: The negated value doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/unary_operators.ark:16:8: The negated value doesn't fit into @s32\012"
	.Ltext30: .string	"arkoi_language/e2e/programs/unary_operators.ark:60:8: The negated value doesn't fit into @s32\012"
	.Ltext31: .string	"arkoi_language/e2e/programs/unary_operators.ark:57:8: The difference doesn't fit into @s32\012"
	.Ltext32: .string	"arkoi_language/e2e/programs/unary_operators.ark:57:13: The negated value doesn't fit into @s32\012"
	.Ltext33: .string	"arkoi_language/e2e/programs/unary_operators.ark:55:8: The negated value doesn't fit into @s32\012"
	.Ltext34: .string	"arkoi_language/e2e/programs/unary_operators.ark:55:10: The sum doesn't fit into @s32\012"
	.Ltext35: .string	"arkoi_language/e2e/programs/unary_operators.ark:53:12: The negated value doesn't fit into @s32\012"
	.Ltext36: .string	"arkoi_language/e2e/programs/unary_operators.ark:51:8: The negated value doesn't fit into @s32\012"
	.Ltext43: .string	"arkoi_language/e2e/programs/unary_operators.ark:75:8: The negated value doesn't fit into @s32\012"
	.Ltext44: .string	"arkoi_language/e2e/programs/unary_operators.ark:70:8: The sum doesn't fit into @s32\012"
