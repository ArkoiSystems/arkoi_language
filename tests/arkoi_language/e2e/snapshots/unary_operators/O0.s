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
	# $03.0 @s32 = 0
	.loc 1 2 0
	mov ecx, 0
	# $04.0 @bool = neq @s32 $02.0, 0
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
	# $07.0 @s32 = 0
	.loc 1 4 0
	mov ecx, 0
	# $08.0 @bool = neq @s32 $06.0, 0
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
	# $18.0 @s32 = 0
	.loc 1 10 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $19.0 @s32 = $01.4
	# ret $19.0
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
	# $03.0 @s32 = 5
	.loc 1 13 0
	mov eax, 5
	# $02.0 @s32 = 5
	mov eax, 5
	# $04.0 @s32 = 5
	.loc 1 14 0
	mov ecx, 5
	# $05.0 @s32 = sub @s32 0, 5
	mov r10d, 0
	sub r10d, 5
	mov edx, r10d
	# $06.0 @s32 = -5
	mov ecx, -5
	# $07.0 @bool = neq @s32 $05.0, -5
	cmp edx, -5
	setne cl
	# if $07.0 then L16 else L17
	test cl, cl
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $09.0 @s32 = $02.0
	.loc 1 16 0
	# $10.0 @s32 = sub @s32 0, $09.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $11.0 @s32 = sub @s32 0, $10.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $12.0 @s32 = 5
	mov ecx, 5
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
	# $16.0 @s64 = -9000000000
	.loc 1 18 0
	mov rax, -9000000000
	# $15.0 @s64 = -9000000000
	mov rax, -9000000000
	# $17.0 @s64 = -9000000000
	.loc 1 19 0
	mov rax, -9000000000
	# $18.0 @s64 = sub @s64 0, -9000000000
	mov r10, 0
	mov r11, -9000000000
	sub r10, r11
	mov rax, r10
	# $19.0 @s64 = 9000000000
	mov rcx, 9000000000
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
	# $23.0 @u8 = 200
	.loc 1 22 0
	mov al, 200
	# $22.0 @u8 = 200
	mov al, 200
	# $24.0 @u8 = 200
	.loc 1 23 0
	mov al, 200
	# $25.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx eax, r10b
	# $26.0 @s32 = sub @s32 0, $25.0
	mov r10d, 0
	sub r10d, eax
	mov ecx, r10d
	# $27.0 @s32 = -200
	mov eax, -200
	# $28.0 @bool = neq @s32 $26.0, -200
	cmp ecx, -200
	setne al
	# if $28.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $30.0 @bool = 1
	.loc 1 25 0
	mov al, 1
	# $31.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov eax, r10d
	# $32.0 @s32 = sub @s32 0, $31.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $33.0 @s32 = -1
	mov ecx, -1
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
	# $37.0 @u32 = 1
	.loc 1 28 0
	mov eax, 1
	# $36.0 @u32 = 1
	mov eax, 1
	# $38.0 @u32 = 1
	.loc 1 29 0
	mov eax, 1
	# $39.0 @u32 = sub @u32 0, 1
	mov r10d, 0
	sub r10d, 1
	mov eax, r10d
	# $40.0 @u32 = 4294967295
	mov ecx, 4294967295
	# $41.0 @bool = neq @u32 $39.0, 4294967295
	cmp eax, 4294967295
	setne al
	# if $41.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $43.0 @s32 = 0
	.loc 1 31 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# $44.0 @s32 = $01.6
	# ret $44.0
	ret
.LL31:
	# $42.0 @s32 = 6
	.loc 1 30 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL28:
	# $35.0 @s32 = 5
	.loc 1 26 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL25:
	# $29.0 @s32 = 4
	.loc 1 24 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L15
	jmp .LL15
.LL22:
	# $21.0 @s32 = 3
	.loc 1 20 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L15
	jmp .LL15
.LL19:
	# $14.0 @s32 = 2
	.loc 1 17 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L15
	jmp .LL15
.LL16:
	# $08.0 @s32 = 1
	.loc 1 15 0
	mov eax, 1
	# $01.7 @s32 = 1
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L15
	jmp .LL15
.size "arkoi_integers", .-"arkoi_integers"

.global "arkoi_floats"
.type "arkoi_floats", @function
"arkoi_floats":
	# $03.0 @f64 = 1.5
	.loc 1 34 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $02.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $04.0 @f64 = 1.5
	.loc 1 35 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $05.0 @f64 = sub @f64 -0, 1.5
	movsd xmm10, QWORD PTR [rip + .Lfloat3]
	subsd xmm10, QWORD PTR [rip + .Lfloat4]
	movsd xmm9, xmm10
	# $06.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# $07.0 @bool = neq @f64 $05.0, -1.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat6]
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
	# $10.0 @f32 = 0.25
	.loc 1 37 0
	movss xmm8, DWORD PTR [rip + .Lfloat7]
	# $09.0 @f32 = 0.25
	movss xmm8, DWORD PTR [rip + .Lfloat8]
	# $11.0 @f32 = 0.25
	.loc 1 38 0
	movss xmm8, DWORD PTR [rip + .Lfloat9]
	# $12.0 @f32 = sub @f32 -0, 0.25
	movss xmm10, DWORD PTR [rip + .Lfloat10]
	subss xmm10, DWORD PTR [rip + .Lfloat11]
	movss xmm8, xmm10
	# $13.0 @f32 = -0.25
	movss xmm9, DWORD PTR [rip + .Lfloat12]
	# $14.0 @bool = neq @f32 $12.0, -0.25
	ucomiss xmm8, DWORD PTR [rip + .Lfloat13]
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
	# $17.0 @f64 = 0
	.loc 1 41 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $16.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat15]
	# $18.0 @f64 = 1
	.loc 1 42 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $19.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat17]
	# $20.0 @f64 = sub @f64 -0, 0
	movsd xmm10, QWORD PTR [rip + .Lfloat18]
	subsd xmm10, QWORD PTR [rip + .Lfloat19]
	movsd xmm8, xmm10
	# $21.0 @f64 = div @f64 1, $20.0
	movsd xmm10, QWORD PTR [rip + .Lfloat20]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $22.0 @f64 = 0
	movsd xmm9, QWORD PTR [rip + .Lfloat21]
	# $23.0 @bool = gth @f64 $21.0, 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat22]
	seta al
	# if $23.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# $25.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L35
	jmp .LL35
.LL35:
	# $26.0 @s32 = $01.3
	# ret $26.0
	ret
.LL42:
	# $24.0 @s32 = 9
	.loc 1 43 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L35
	jmp .LL35
.LL39:
	# $15.0 @s32 = 8
	.loc 1 39 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L35
	jmp .LL35
.LL36:
	# $08.0 @s32 = 7
	.loc 1 36 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L35
	jmp .LL35
.size "arkoi_floats", .-"arkoi_floats"

.global "arkoi_precedence"
.type "arkoi_precedence", @function
"arkoi_precedence":
	# $03.0 @s32 = 3
	.loc 1 47 0
	mov eax, 3
	# $02.0 @s32 = 3
	mov ecx, 3
	# $04.0 @s32 = 3
	.loc 1 49 0
	mov eax, 3
	# $05.0 @s32 = sub @s32 0, 3
	mov r10d, 0
	sub r10d, 3
	mov eax, r10d
	# $06.0 @s32 = 2
	mov edx, 2
	# $07.0 @s32 = mul @s32 $05.0, 2
	mov r10d, eax
	imul r10d, 2
	mov edx, r10d
	# $08.0 @s32 = -6
	mov eax, -6
	# $09.0 @bool = neq @s32 $07.0, -6
	cmp edx, -6
	setne al
	# if $09.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $11.0 @s32 = 2
	.loc 1 51 0
	mov eax, 2
	# $12.0 @s32 = $02.0
	mov eax, ecx
	# $13.0 @s32 = sub @s32 0, $12.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $14.0 @s32 = mul @s32 2, $13.0
	mov r10d, 2
	imul r10d, eax
	mov edx, r10d
	# $15.0 @s32 = -6
	mov eax, -6
	# $16.0 @bool = neq @s32 $14.0, -6
	cmp edx, -6
	setne al
	# if $16.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $18.0 @s32 = $02.0
	.loc 1 53 0
	mov eax, ecx
	# $19.0 @s32 = 1
	mov edx, 1
	# $20.0 @s32 = add @s32 $18.0, 1
	add eax, 1
	# $21.0 @s32 = sub @s32 0, $20.0
	mov r10d, 0
	sub r10d, eax
	mov edx, r10d
	# $22.0 @s32 = -4
	mov eax, -4
	# $23.0 @bool = neq @s32 $21.0, -4
	cmp edx, -4
	setne al
	# if $23.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $25.0 @s32 = 10
	.loc 1 55 0
	mov eax, 10
	# $26.0 @s32 = $02.0
	mov eax, ecx
	# $27.0 @s32 = sub @s32 0, $26.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $28.0 @s32 = sub @s32 10, $27.0
	mov r10d, 10
	sub r10d, eax
	mov ecx, r10d
	# $29.0 @s32 = 13
	mov eax, 13
	# $30.0 @bool = neq @s32 $28.0, 13
	cmp ecx, 13
	setne al
	# if $30.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $32.0 @s8 = 5
	.loc 1 58 0
	mov al, 5
	# $33.0 @s32 = cast @s8 5
	mov r10b, 5
	movsx eax, r10b
	# $34.0 @s32 = sub @s32 0, $33.0
	mov r10d, 0
	sub r10d, eax
	mov ecx, r10d
	# $35.0 @s8 = -5
	mov al, -5
	# $36.0 @s32 = cast @s8 -5
	mov r10b, -5
	movsx eax, r10b
	# $37.0 @bool = neq @s32 $34.0, $36.0
	cmp ecx, eax
	setne al
	# if $37.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $39.0 @s32 = 0
	.loc 1 60 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L46
	jmp .LL46
.LL46:
	# $40.0 @s32 = $01.5
	# ret $40.0
	ret
.LL59:
	# $38.0 @s32 = 14
	.loc 1 59 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.5 @s32 = $01.1
	# goto L46
	jmp .LL46
.LL56:
	# $31.0 @s32 = 13
	.loc 1 56 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.5 @s32 = $01.2
	# goto L46
	jmp .LL46
.LL53:
	# $24.0 @s32 = 12
	.loc 1 54 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.5 @s32 = $01.3
	# goto L46
	jmp .LL46
.LL50:
	# $17.0 @s32 = 11
	.loc 1 52 0
	mov eax, 11
	# $01.4 @s32 = 11
	mov eax, 11
	# $01.5 @s32 = $01.4
	# goto L46
	jmp .LL46
.LL47:
	# $10.0 @s32 = 10
	.loc 1 50 0
	mov eax, 10
	# $01.6 @s32 = 10
	mov eax, 10
	# $01.5 @s32 = $01.6
	# goto L46
	jmp .LL46
.size "arkoi_precedence", .-"arkoi_precedence"

.global "arkoi_plus"
.type "arkoi_plus", @function
"arkoi_plus":
	# $03.0 @s32 = -5
	.loc 1 63 0
	mov eax, -5
	# $02.0 @s32 = -5
	mov ecx, -5
	# $04.0 @s32 = -5
	.loc 1 64 0
	mov eax, -5
	# $05.0 @s32 = -5
	mov eax, -5
	# $06.0 @bool = neq @s32 -5, -5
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
	# $09.0 @u8 = 200
	.loc 1 67 0
	mov al, 200
	# $08.0 @u8 = 200
	mov al, 200
	# $10.0 @u8 = 200
	.loc 1 68 0
	mov al, 200
	# $11.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx eax, r10b
	# $12.0 @s32 = 100
	mov edx, 100
	# $13.0 @s32 = add @s32 $11.0, 100
	add eax, 100
	# $14.0 @s32 = 300
	mov edx, 300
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
	# $18.0 @f64 = -1.5
	.loc 1 70 0
	movsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $17.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $19.0 @f64 = -1.5
	.loc 1 71 0
	movsd xmm8, QWORD PTR [rip + .Lfloat25]
	# $20.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# $21.0 @bool = neq @f64 -1.5, -1.5
	movsd xmm10, QWORD PTR [rip + .Lfloat27]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat28]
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
	# $23.0 @s32 = $02.0
	.loc 1 73 0
	mov eax, ecx
	# $24.0 @s32 = sub @s32 0, $23.0
	mov r10d, 0
	sub r10d, eax
	mov eax, r10d
	# $25.0 @s32 = 5
	mov ecx, 5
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
	# $28.0 @s8 = 5
	.loc 1 75 0
	mov al, 5
	# $29.0 @s32 = cast @s8 5
	mov r10b, 5
	movsx eax, r10b
	# $30.0 @s8 = 5
	mov cl, 5
	# $31.0 @s32 = cast @s8 5
	mov r10b, 5
	movsx ecx, r10b
	# $32.0 @bool = neq @s32 $29.0, $31.0
	cmp eax, ecx
	setne al
	# if $32.0 then L76 else L77
	test al, al
	jnz .LL76
	jmp .LL77
.LL77:
	# $34.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L63
	jmp .LL63
.LL63:
	# $35.0 @s32 = $01.5
	# ret $35.0
	ret
.LL76:
	# $33.0 @s32 = 19
	.loc 1 76 0
	mov eax, 19
	# $01.1 @s32 = 19
	mov eax, 19
	# $01.5 @s32 = $01.1
	# goto L63
	jmp .LL63
.LL73:
	# $27.0 @s32 = 18
	.loc 1 74 0
	mov eax, 18
	# $01.2 @s32 = 18
	mov eax, 18
	# $01.5 @s32 = $01.2
	# goto L63
	jmp .LL63
.LL70:
	# $22.0 @s32 = 17
	.loc 1 72 0
	mov eax, 17
	# $01.3 @s32 = 17
	mov eax, 17
	# $01.5 @s32 = $01.3
	# goto L63
	jmp .LL63
.LL67:
	# $16.0 @s32 = 16
	.loc 1 69 0
	mov eax, 16
	# $01.4 @s32 = 16
	mov eax, 16
	# $01.5 @s32 = $01.4
	# goto L63
	jmp .LL63
.LL64:
	# $07.0 @s32 = 15
	.loc 1 65 0
	mov eax, 15
	# $01.6 @s32 = 15
	mov eax, 15
	# $01.5 @s32 = $01.6
	# goto L63
	jmp .LL63
.size "arkoi_plus", .-"arkoi_plus"

.section .data
	.Lfloat0: .double	1.5
	.Lfloat1: .double	1.5
	.Lfloat2: .double	1.5
	.Lfloat3: .double	-0
	.Lfloat4: .double	1.5
	.Lfloat5: .double	-1.5
	.Lfloat6: .double	-1.5
	.Lfloat7: .float	0.25
	.Lfloat8: .float	0.25
	.Lfloat9: .float	0.25
	.Lfloat10: .float	-0
	.Lfloat11: .float	0.25
	.Lfloat12: .float	-0.25
	.Lfloat13: .float	-0.25
	.Lfloat14: .double	0
	.Lfloat15: .double	0
	.Lfloat16: .double	1
	.Lfloat17: .double	0
	.Lfloat18: .double	-0
	.Lfloat19: .double	0
	.Lfloat20: .double	1
	.Lfloat21: .double	0
	.Lfloat22: .double	0
	.Lfloat23: .double	-1.5
	.Lfloat24: .double	-1.5
	.Lfloat25: .double	-1.5
	.Lfloat26: .double	-1.5
	.Lfloat27: .double	-1.5
	.Lfloat28: .double	-1.5
