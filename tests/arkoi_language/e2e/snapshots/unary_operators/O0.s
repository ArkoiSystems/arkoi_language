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
	# if $07.0 then L19 else L20
	test cl, cl
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $09.0 @s32 = $02.0
	.loc 1 18 0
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
	# if $13.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $16.0 @s64 = -9000000000
	.loc 1 20 0
	mov rax, -9000000000
	# $15.0 @s64 = -9000000000
	mov rax, -9000000000
	# $17.0 @s64 = -9000000000
	.loc 1 21 0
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
	# if $20.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $23.0 @u8 = 200
	.loc 1 24 0
	mov al, 200
	# $22.0 @u8 = 200
	mov al, 200
	# $24.0 @u8 = 200
	.loc 1 25 0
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
	# if $28.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $30.0 @bool = 1
	.loc 1 27 0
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
	# if $34.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $37.0 @u32 = 1
	.loc 1 30 0
	mov eax, 1
	# $36.0 @u32 = 1
	mov eax, 1
	# $38.0 @u32 = 1
	.loc 1 31 0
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
	# if $41.0 then L34 else L35
	test al, al
	jnz .LL34
	jmp .LL35
.LL35:
	# $43.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L18
	jmp .LL18
.LL18:
	# $44.0 @s32 = $01.6
	# ret $44.0
	ret
.LL34:
	# $42.0 @s32 = 6
	.loc 1 32 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L18
	jmp .LL18
.LL31:
	# $35.0 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L18
	jmp .LL18
.LL28:
	# $29.0 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L18
	jmp .LL18
.LL25:
	# $21.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L18
	jmp .LL18
.LL22:
	# $14.0 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L18
	jmp .LL18
.LL19:
	# $08.0 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# $01.7 @s32 = 1
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L18
	jmp .LL18
.size "arkoi_integers", .-"arkoi_integers"

.global "arkoi_floats"
.type "arkoi_floats", @function
"arkoi_floats":
	# $03.0 @f64 = 1.5
	.loc 1 36 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $02.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $04.0 @f64 = 1.5
	.loc 1 37 0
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
	# if $07.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# goto L41
	jmp .LL41
.LL41:
	# $10.0 @f32 = 0.25
	.loc 1 39 0
	movss xmm8, DWORD PTR [rip + .Lfloat7]
	# $09.0 @f32 = 0.25
	movss xmm8, DWORD PTR [rip + .Lfloat8]
	# $11.0 @f32 = 0.25
	.loc 1 40 0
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
	# if $14.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# goto L44
	jmp .LL44
.LL44:
	# $17.0 @f64 = 0
	.loc 1 43 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $16.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat15]
	# $18.0 @f64 = 1
	.loc 1 44 0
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
	# if $23.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# $25.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# $26.0 @s32 = $01.3
	# ret $26.0
	ret
.LL45:
	# $24.0 @s32 = 9
	.loc 1 45 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L38
	jmp .LL38
.LL42:
	# $15.0 @s32 = 8
	.loc 1 41 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L38
	jmp .LL38
.LL39:
	# $08.0 @s32 = 7
	.loc 1 38 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L38
	jmp .LL38
.size "arkoi_floats", .-"arkoi_floats"

.global "arkoi_precedence"
.type "arkoi_precedence", @function
"arkoi_precedence":
	# $03.0 @s32 = 3
	.loc 1 49 0
	mov eax, 3
	# $02.0 @s32 = 3
	mov ecx, 3
	# $04.0 @s32 = 3
	.loc 1 51 0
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
	# if $09.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $11.0 @s32 = 2
	.loc 1 53 0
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
	# if $16.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $18.0 @s32 = $02.0
	.loc 1 55 0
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
	# if $23.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $25.0 @s32 = 10
	.loc 1 57 0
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
	# if $30.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# goto L61
	jmp .LL61
.LL61:
	# $32.0 @s8 = 5
	.loc 1 60 0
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
	# if $37.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# $39.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L49
	jmp .LL49
.LL49:
	# $40.0 @s32 = $01.5
	# ret $40.0
	ret
.LL62:
	# $38.0 @s32 = 14
	.loc 1 61 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.5 @s32 = $01.1
	# goto L49
	jmp .LL49
.LL59:
	# $31.0 @s32 = 13
	.loc 1 58 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.5 @s32 = $01.2
	# goto L49
	jmp .LL49
.LL56:
	# $24.0 @s32 = 12
	.loc 1 56 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.5 @s32 = $01.3
	# goto L49
	jmp .LL49
.LL53:
	# $17.0 @s32 = 11
	.loc 1 54 0
	mov eax, 11
	# $01.4 @s32 = 11
	mov eax, 11
	# $01.5 @s32 = $01.4
	# goto L49
	jmp .LL49
.LL50:
	# $10.0 @s32 = 10
	.loc 1 52 0
	mov eax, 10
	# $01.6 @s32 = 10
	mov eax, 10
	# $01.5 @s32 = $01.6
	# goto L49
	jmp .LL49
.size "arkoi_precedence", .-"arkoi_precedence"

.global "arkoi_plus"
.type "arkoi_plus", @function
"arkoi_plus":
	# $03.0 @s32 = -5
	.loc 1 65 0
	mov eax, -5
	# $02.0 @s32 = -5
	mov ecx, -5
	# $04.0 @s32 = -5
	.loc 1 66 0
	mov eax, -5
	# $05.0 @s32 = -5
	mov eax, -5
	# $06.0 @bool = neq @s32 -5, -5
	mov r10d, -5
	cmp r10d, -5
	setne al
	# if $06.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# goto L69
	jmp .LL69
.LL69:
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
	# if $15.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# goto L72
	jmp .LL72
.LL72:
	# $18.0 @f64 = -1.5
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $17.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $19.0 @f64 = -1.5
	.loc 1 73 0
	movsd xmm8, QWORD PTR [rip + .Lfloat25]
	# $20.0 @f64 = -1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# $21.0 @bool = neq @f64 -1.5, -1.5
	movsd xmm10, QWORD PTR [rip + .Lfloat27]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat28]
	setne al
	setp r10b
	or al, r10b
	# if $21.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# goto L75
	jmp .LL75
.LL75:
	# $23.0 @s32 = $02.0
	.loc 1 75 0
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
	# if $26.0 then L76 else L77
	test al, al
	jnz .LL76
	jmp .LL77
.LL77:
	# goto L78
	jmp .LL78
.LL78:
	# $28.0 @s8 = 5
	.loc 1 77 0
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
	# if $32.0 then L79 else L80
	test al, al
	jnz .LL79
	jmp .LL80
.LL80:
	# $34.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L66
	jmp .LL66
.LL66:
	# $35.0 @s32 = $01.5
	# ret $35.0
	ret
.LL79:
	# $33.0 @s32 = 19
	.loc 1 78 0
	mov eax, 19
	# $01.1 @s32 = 19
	mov eax, 19
	# $01.5 @s32 = $01.1
	# goto L66
	jmp .LL66
.LL76:
	# $27.0 @s32 = 18
	.loc 1 76 0
	mov eax, 18
	# $01.2 @s32 = 18
	mov eax, 18
	# $01.5 @s32 = $01.2
	# goto L66
	jmp .LL66
.LL73:
	# $22.0 @s32 = 17
	.loc 1 74 0
	mov eax, 17
	# $01.3 @s32 = 17
	mov eax, 17
	# $01.5 @s32 = $01.3
	# goto L66
	jmp .LL66
.LL70:
	# $16.0 @s32 = 16
	.loc 1 71 0
	mov eax, 16
	# $01.4 @s32 = 16
	mov eax, 16
	# $01.5 @s32 = $01.4
	# goto L66
	jmp .LL66
.LL67:
	# $07.0 @s32 = 15
	.loc 1 67 0
	mov eax, 15
	# $01.6 @s32 = 15
	mov eax, 15
	# $01.5 @s32 = $01.6
	# goto L66
	jmp .LL66
.size "arkoi_plus", .-"arkoi_plus"

.global "arkoi_logical_not"
.type "arkoi_logical_not", @function
"arkoi_logical_not":
	# $03.0 @bool = 0
	.loc 1 82 0
	mov al, 0
	# $02.0 @bool = 0
	mov cl, 0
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
	# $08.0 @s32 = cast @bool $07.0
	movzx r10d, al
	mov edx, r10d
	# $09.0 @bool = 1
	mov al, 1
	# $10.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov eax, r10d
	# $11.0 @bool = neq @s32 $08.0, $10.0
	cmp edx, eax
	setne al
	# if $11.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# goto L86
	jmp .LL86
.LL86:
	# $13.0 @bool = $02.0
	.loc 1 86 0
	mov al, cl
	# $14.0 @bool = equ @bool $13.0, 0
	cmp al, 0
	sete al
	# $15.0 @bool = equ @bool $14.0, 0
	cmp al, 0
	sete al
	# if $15.0 then L87 else L88
	test al, al
	jnz .LL87
	jmp .LL88
.LL88:
	# goto L89
	jmp .LL89
.LL89:
	# $18.0 @s32 = 0
	.loc 1 89 0
	mov eax, 0
	# $17.0 @s32 = 0
	mov eax, 0
	# $20.0 @s32 = 0
	.loc 1 90 0
	mov eax, 0
	# $21.0 @bool = cast @s32 0
	mov r10d, 0
	cmp r10d, 0
	setne r10b
	mov al, r10b
	# $22.0 @bool = equ @bool $21.0, 0
	cmp al, 0
	sete al
	# $19.0 @bool = $22.0
	# $23.0 @bool = $19.0
	.loc 1 91 0
	# $24.0 @s32 = cast @bool $23.0
	movzx r10d, al
	mov ecx, r10d
	# $25.0 @bool = 1
	mov al, 1
	# $26.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov eax, r10d
	# $27.0 @bool = neq @s32 $24.0, $26.0
	cmp ecx, eax
	setne al
	# if $27.0 then L90 else L91
	test al, al
	jnz .LL90
	jmp .LL91
.LL91:
	# goto L92
	jmp .LL92
.LL92:
	# $29.0 @s32 = 3
	.loc 1 93 0
	mov eax, 3
	# $17.1 @s32 = 3
	mov eax, 3
	# $30.0 @s32 = 3
	.loc 1 94 0
	mov eax, 3
	# $31.0 @bool = cast @s32 3
	mov r10d, 3
	cmp r10d, 0
	setne r10b
	mov al, r10b
	# $32.0 @bool = equ @bool $31.0, 0
	cmp al, 0
	sete al
	# if $32.0 then L93 else L94
	test al, al
	jnz .LL93
	jmp .LL94
.LL94:
	# goto L95
	jmp .LL95
.LL95:
	# $35.0 @f64 = 0
	.loc 1 96 0
	movsd xmm8, QWORD PTR [rip + .Lfloat29]
	# $34.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat30]
	# $36.0 @f64 = 0
	.loc 1 97 0
	movsd xmm8, QWORD PTR [rip + .Lfloat31]
	# $37.0 @bool = cast @f64 0
	xorps xmm11, xmm11
	ucomisd xmm11, QWORD PTR [rip + .Lfloat32]
	setne r10b
	setp r11b
	or r10b, r11b
	mov al, r10b
	# $38.0 @bool = equ @bool $37.0, 0
	cmp al, 0
	sete al
	# $39.0 @bool = equ @bool $38.0, 0
	cmp al, 0
	sete al
	# if $39.0 then L96 else L97
	test al, al
	jnz .LL96
	jmp .LL97
.LL97:
	# goto L98
	jmp .LL98
.LL98:
	# $42.0 @s32 = 5
	.loc 1 100 0
	mov eax, 5
	# $41.0 @s32 = 5
	mov eax, 5
	# $44.0 @s32 = 5
	.loc 1 101 0
	mov eax, 5
	# $45.0 @s32 = 1
	mov eax, 1
	# $46.0 @bool = equ @s32 5, 1
	mov r10d, 5
	cmp r10d, 1
	sete al
	# $47.0 @bool = equ @bool $46.0, 0
	cmp al, 0
	sete al
	# $43.0 @bool = $47.0
	# $48.0 @bool = $43.0
	.loc 1 102 0
	# $49.0 @s32 = cast @bool $48.0
	movzx r10d, al
	mov eax, r10d
	# $50.0 @bool = 1
	mov cl, 1
	# $51.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov ecx, r10d
	# $52.0 @bool = neq @s32 $49.0, $51.0
	cmp eax, ecx
	setne al
	# if $52.0 then L99 else L100
	test al, al
	jnz .LL99
	jmp .LL100
.LL100:
	# goto L101
	jmp .LL101
.LL101:
	# $55.0 @bool = 1
	.loc 1 105 0
	mov al, 1
	# $54.0 @bool = 1
	mov al, 1
	# $57.0 @bool = 0
	.loc 1 106 0
	mov al, 0
	# $56.0 @bool = 0
	mov al, 0
	# $59.0 @bool = 0
	.loc 1 107 0
	mov sil, 0
	# $60.0 @bool = 1
	mov cl, 1
	# $61.0 @bool = equ @bool 1, 0
	mov r10b, 1
	cmp r10b, 0
	sete dl
	# $59.1 @bool = $59.0
	mov cl, sil
	# if $61.0 then L103 else L104
	test dl, dl
	jnz .LL103
	jmp .LL104
.LL104:
	# $63.0 @bool = $59.1
	.loc 1 107 0
	mov al, cl
	# $58.0 @bool = $63.0
	# $64.0 @bool = $58.0
	.loc 1 108 0
	# if $64.0 then L105 else L106
	test al, al
	jnz .LL105
	jmp .LL106
.LL106:
	# $66.0 @s32 = 0
	.loc 1 110 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L83
	jmp .LL83
.LL83:
	# $67.0 @s32 = $01.7
	# ret $67.0
	ret
.LL105:
	# $65.0 @s32 = 26
	.loc 1 109 0
	mov eax, 26
	# $01.1 @s32 = 26
	mov eax, 26
	# $01.7 @s32 = $01.1
	# goto L83
	jmp .LL83
.LL103:
	# $62.0 @bool = $56.0
	.loc 1 107 0
	# $59.1 @bool = $59.0
	mov cl, sil
	# if $62.0 then L102 else L104
	test al, al
	jnz .LL102
	jmp .LL104
.LL102:
	# $59.2 @bool = 1
	.loc 1 107 0
	mov al, 1
	# $59.1 @bool = $59.2
	mov cl, al
	# goto L104
	jmp .LL104
.LL99:
	# $53.0 @s32 = 25
	.loc 1 103 0
	mov eax, 25
	# $01.2 @s32 = 25
	mov eax, 25
	# $01.7 @s32 = $01.2
	# goto L83
	jmp .LL83
.LL96:
	# $40.0 @s32 = 24
	.loc 1 98 0
	mov eax, 24
	# $01.3 @s32 = 24
	mov eax, 24
	# $01.7 @s32 = $01.3
	# goto L83
	jmp .LL83
.LL93:
	# $33.0 @s32 = 23
	.loc 1 95 0
	mov eax, 23
	# $01.4 @s32 = 23
	mov eax, 23
	# $01.7 @s32 = $01.4
	# goto L83
	jmp .LL83
.LL90:
	# $28.0 @s32 = 22
	.loc 1 92 0
	mov eax, 22
	# $01.5 @s32 = 22
	mov eax, 22
	# $01.7 @s32 = $01.5
	# goto L83
	jmp .LL83
.LL87:
	# $16.0 @s32 = 21
	.loc 1 87 0
	mov eax, 21
	# $01.6 @s32 = 21
	mov eax, 21
	# $01.7 @s32 = $01.6
	# goto L83
	jmp .LL83
.LL84:
	# $12.0 @s32 = 20
	.loc 1 85 0
	mov eax, 20
	# $01.8 @s32 = 20
	mov eax, 20
	# $01.7 @s32 = $01.8
	# goto L83
	jmp .LL83
.size "arkoi_logical_not", .-"arkoi_logical_not"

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
	.Lfloat29: .double	0
	.Lfloat30: .double	0
	.Lfloat31: .double	0
	.Lfloat32: .double	0
