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
	# $01.0 @s32 = 0
	.loc 1 10 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.4
	leave
	ret
.LL11:
	# $17.0 @s32 = call[arkoi] plus, 0
	.loc 1 9 0
	call "arkoi_plus"
	# $01.1 @s32 = $17.0
	.loc 1 9 0
	# $01.4 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] precedence, 0
	.loc 1 7 0
	call "arkoi_precedence"
	# $01.2 @s32 = $13.0
	.loc 1 7 0
	# $01.4 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] floats, 0
	.loc 1 5 0
	call "arkoi_floats"
	# $01.3 @s32 = $09.0
	.loc 1 5 0
	# $01.4 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] integers, 0
	.loc 1 3 0
	call "arkoi_integers"
	# $01.5 @s32 = $05.0
	.loc 1 3 0
	# $01.4 @s32 = $01.5
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_integers"
.type "arkoi_integers", @function
"arkoi_integers":
	# $02.0 @s32 = 5
	.loc 1 13 0
	mov ecx, 5
	# $05.0 @s32 = sub @s32 0, 5
	.loc 1 14 0
	mov r10d, 0
	sub r10d, 5
	mov eax, r10d
	# $07.0 @bool = neq @s32 $05.0, -5
	cmp eax, -5
	setne al
	# if $07.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $10.0 @s32 = sub @s32 0, $02.0
	.loc 1 16 0
	mov r10d, 0
	sub r10d, ecx
	mov eax, r10d
	# $11.0 @s32 = sub @s32 0, $10.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $13.0 @bool = neq @s32 $11.0, 5
	cmp eax, 5
	setne al
	# if $13.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $18.0 @s64 = sub @s64 0, -9000000000
	.loc 1 19 0
	mov r10, 0
	mov r11, -9000000000
	sub r10, r11
	mov rax, r10
	# $20.0 @bool = neq @s64 $18.0, 9000000000
	mov r11, 9000000000
	cmp rax, r11
	setne al
	# if $20.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $26.0 @s32 = sub @s32 0, 200
	.loc 1 23 0
	mov r10d, 0
	sub r10d, 200
	mov eax, r10d
	# $28.0 @bool = neq @s32 $26.0, -200
	cmp eax, -200
	setne al
	# if $28.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $32.0 @s32 = sub @s32 0, 1
	.loc 1 25 0
	mov r10d, 0
	sub r10d, 1
	mov eax, r10d
	# $34.0 @bool = neq @s32 $32.0, -1
	cmp eax, -1
	setne al
	# if $34.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $39.0 @u32 = sub @u32 0, 1
	.loc 1 29 0
	mov r10d, 0
	sub r10d, 1
	mov eax, r10d
	# $41.0 @bool = neq @u32 $39.0, 4294967295
	cmp eax, 4294967295
	setne al
	# if $41.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $01.0 @s32 = 0
	.loc 1 31 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# ret $01.6
	ret
.LL31:
	# $01.1 @s32 = 6
	.loc 1 30 0
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL28:
	# $01.2 @s32 = 5
	.loc 1 26 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL25:
	# $01.3 @s32 = 4
	.loc 1 24 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L15
	jmp .LL15
.LL22:
	# $01.4 @s32 = 3
	.loc 1 20 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L15
	jmp .LL15
.LL19:
	# $01.5 @s32 = 2
	.loc 1 17 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L15
	jmp .LL15
.LL16:
	# $01.7 @s32 = 1
	.loc 1 15 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L15
	jmp .LL15
.size "arkoi_integers", .-"arkoi_integers"

.global "arkoi_floats"
.type "arkoi_floats", @function
"arkoi_floats":
	# $05.0 @f64 = sub @f64 -0, 1.5
	.loc 1 35 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	subsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $07.0 @bool = neq @f64 $05.0, -1.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	setne al
	setp r10b
	or al, r10b
	# if $07.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $12.0 @f32 = sub @f32 -0, 0.25
	.loc 1 38 0
	movss xmm10, DWORD PTR [rip + .Lfloat3]
	subss xmm10, DWORD PTR [rip + .Lfloat4]
	movss xmm8, xmm10
	# $14.0 @bool = neq @f32 $12.0, -0.25
	ucomiss xmm8, DWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $14.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# goto L41
	jmp .LL41
.LL41:
	# $20.0 @f64 = sub @f64 -0, 0
	.loc 1 42 0
	movsd xmm10, QWORD PTR [rip + .Lfloat6]
	subsd xmm10, QWORD PTR [rip + .Lfloat7]
	movsd xmm8, xmm10
	# $21.0 @f64 = div @f64 1, $20.0
	movsd xmm10, QWORD PTR [rip + .Lfloat8]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $23.0 @bool = gth @f64 $21.0, 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	seta al
	# if $23.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# $01.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L35
	jmp .LL35
.LL35:
	# ret $01.3
	ret
.LL42:
	# $01.1 @s32 = 9
	.loc 1 43 0
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L35
	jmp .LL35
.LL39:
	# $01.2 @s32 = 8
	.loc 1 39 0
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L35
	jmp .LL35
.LL36:
	# $01.4 @s32 = 7
	.loc 1 36 0
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L35
	jmp .LL35
.size "arkoi_floats", .-"arkoi_floats"

.global "arkoi_precedence"
.type "arkoi_precedence", @function
"arkoi_precedence":
	# $02.0 @s32 = 3
	.loc 1 47 0
	mov ecx, 3
	# $05.0 @s32 = sub @s32 0, 3
	.loc 1 49 0
	mov r10d, 0
	sub r10d, 3
	mov eax, r10d
	# $07.0 @s32 = mul @s32 $05.0, 2
	imul eax, 2
	# $09.0 @bool = neq @s32 $07.0, -6
	cmp eax, -6
	setne al
	# if $09.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $13.0 @s32 = sub @s32 0, $02.0
	.loc 1 51 0
	mov r10d, 0
	sub r10d, ecx
	mov eax, r10d
	# $14.0 @s32 = mul @s32 2, $13.0
	mov r10d, 2
	imul r10d, eax
	mov eax, r10d
	# $16.0 @bool = neq @s32 $14.0, -6
	cmp eax, -6
	setne al
	# if $16.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $20.0 @s32 = add @s32 $02.0, 1
	.loc 1 53 0
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $21.0 @s32 = sub @s32 0, $20.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $23.0 @bool = neq @s32 $21.0, -4
	cmp eax, -4
	setne al
	# if $23.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $27.0 @s32 = sub @s32 0, $02.0
	.loc 1 55 0
	mov r10d, 0
	sub r10d, ecx
	mov eax, r10d
	# $28.0 @s32 = sub @s32 10, $27.0
	mov r10d, 10
	sub r10d, eax
	mov eax, r10d
	# $30.0 @bool = neq @s32 $28.0, 13
	cmp eax, 13
	setne al
	# if $30.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $34.0 @s32 = sub @s32 0, 5
	.loc 1 58 0
	mov r10d, 0
	sub r10d, 5
	mov eax, r10d
	# $37.0 @bool = neq @s32 $34.0, -5
	cmp eax, -5
	setne al
	# if $37.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $01.0 @s32 = 0
	.loc 1 60 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L46
	jmp .LL46
.LL46:
	# ret $01.5
	ret
.LL59:
	# $01.1 @s32 = 14
	.loc 1 59 0
	mov eax, 14
	# $01.5 @s32 = $01.1
	# goto L46
	jmp .LL46
.LL56:
	# $01.2 @s32 = 13
	.loc 1 56 0
	mov eax, 13
	# $01.5 @s32 = $01.2
	# goto L46
	jmp .LL46
.LL53:
	# $01.3 @s32 = 12
	.loc 1 54 0
	mov eax, 12
	# $01.5 @s32 = $01.3
	# goto L46
	jmp .LL46
.LL50:
	# $01.4 @s32 = 11
	.loc 1 52 0
	mov eax, 11
	# $01.5 @s32 = $01.4
	# goto L46
	jmp .LL46
.LL47:
	# $01.6 @s32 = 10
	.loc 1 50 0
	mov eax, 10
	# $01.5 @s32 = $01.6
	# goto L46
	jmp .LL46
.size "arkoi_precedence", .-"arkoi_precedence"

.global "arkoi_plus"
.type "arkoi_plus", @function
"arkoi_plus":
	# $02.0 @s32 = -5
	.loc 1 63 0
	mov ecx, -5
	# $06.0 @bool = neq @s32 -5, -5
	.loc 1 64 0
	mov r10d, -5
	cmp r10d, -5
	setne al
	# if $06.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $13.0 @s32 = add @s32 200, 100
	.loc 1 68 0
	mov r10d, 200
	add r10d, 100
	mov eax, r10d
	# $15.0 @bool = neq @s32 $13.0, 300
	cmp eax, 300
	setne al
	# if $15.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# goto L69
	jmp .LL69
.LL69:
	# $21.0 @bool = neq @f64 -1.5, -1.5
	.loc 1 71 0
	movsd xmm10, QWORD PTR [rip + .Lfloat10]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat11]
	setne al
	setp r10b
	or al, r10b
	# if $21.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# goto L72
	jmp .LL72
.LL72:
	# $24.0 @s32 = sub @s32 0, $02.0
	.loc 1 73 0
	mov r10d, 0
	sub r10d, ecx
	mov eax, r10d
	# $26.0 @bool = neq @s32 $24.0, 5
	cmp eax, 5
	setne al
	# if $26.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# goto L75
	jmp .LL75
.LL75:
	# $32.0 @bool = neq @s32 5, 5
	.loc 1 75 0
	mov r10d, 5
	cmp r10d, 5
	setne al
	# if $32.0 then L76 else L77
	test al, al
	jnz .LL76
	jmp .LL77
.LL77:
	# $01.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L63
	jmp .LL63
.LL63:
	# ret $01.5
	ret
.LL76:
	# $01.1 @s32 = 19
	.loc 1 76 0
	mov eax, 19
	# $01.5 @s32 = $01.1
	# goto L63
	jmp .LL63
.LL73:
	# $01.2 @s32 = 18
	.loc 1 74 0
	mov eax, 18
	# $01.5 @s32 = $01.2
	# goto L63
	jmp .LL63
.LL70:
	# $01.3 @s32 = 17
	.loc 1 72 0
	mov eax, 17
	# $01.5 @s32 = $01.3
	# goto L63
	jmp .LL63
.LL67:
	# $01.4 @s32 = 16
	.loc 1 69 0
	mov eax, 16
	# $01.5 @s32 = $01.4
	# goto L63
	jmp .LL63
.LL64:
	# $01.6 @s32 = 15
	.loc 1 65 0
	mov eax, 15
	# $01.5 @s32 = $01.6
	# goto L63
	jmp .LL63
.size "arkoi_plus", .-"arkoi_plus"

.section .data
	.Lfloat0: .double	-0
	.Lfloat1: .double	1.5
	.Lfloat2: .double	-1.5
	.Lfloat3: .float	-0
	.Lfloat4: .float	0.25
	.Lfloat5: .float	-0.25
	.Lfloat6: .double	-0
	.Lfloat7: .double	0
	.Lfloat8: .double	1
	.Lfloat9: .double	0
	.Lfloat10: .double	-1.5
	.Lfloat11: .double	-1.5
