.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/constant_conversions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] widened_sign, 0
	.loc 1 2 0
	call "arkoi_widened_sign"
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
	# $06.0 @s32 = call[arkoi] widened_unsigned, 0
	.loc 1 4 0
	call "arkoi_widened_unsigned"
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
	# $10.0 @s32 = call[arkoi] narrowed, 0
	.loc 1 6 0
	call "arkoi_narrowed"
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
	# $14.0 @s32 = call[arkoi] written, 0
	.loc 1 8 0
	call "arkoi_written"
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
	# $17.0 @s32 = call[arkoi] written, 0
	.loc 1 9 0
	call "arkoi_written"
	# $01.1 @s32 = $17.0
	.loc 1 9 0
	# $01.4 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] narrowed, 0
	.loc 1 7 0
	call "arkoi_narrowed"
	# $01.2 @s32 = $13.0
	.loc 1 7 0
	# $01.4 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] widened_unsigned, 0
	.loc 1 5 0
	call "arkoi_widened_unsigned"
	# $01.3 @s32 = $09.0
	.loc 1 5 0
	# $01.4 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] widened_sign, 0
	.loc 1 3 0
	call "arkoi_widened_sign"
	# $01.5 @s32 = $05.0
	.loc 1 3 0
	# $01.4 @s32 = $01.5
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_widened_sign"
.type "arkoi_widened_sign", @function
"arkoi_widened_sign":
	# $03.0 @s8 = -1
	.loc 1 14 0
	mov al, -1
	# $02.0 @s8 = -1
	mov al, -1
	# $05.0 @s8 = -1
	.loc 1 15 0
	mov al, -1
	# $06.0 @s16 = cast @s8 -1
	mov r10b, -1
	movsx ax, r10b
	# $04.0 @s16 = $06.0
	mov dx, ax
	# $08.0 @s16 = $04.0
	.loc 1 16 0
	mov ax, dx
	# $09.0 @s32 = cast @s16 $08.0
	movsx eax, ax
	# $07.0 @s32 = $09.0
	# $11.0 @s32 = $07.0
	.loc 1 17 0
	mov ecx, eax
	# $12.0 @s64 = cast @s32 $11.0
	movsxd rcx, ecx
	# $10.0 @s64 = $12.0
	mov rsi, rcx
	# $13.0 @s16 = $04.0
	.loc 1 18 0
	mov cx, dx
	# $14.0 @s16 = -1
	mov dx, -1
	# $15.0 @bool = neq @s16 $13.0, -1
	cmp cx, -1
	setne cl
	# if $15.0 then L16 else L17
	test cl, cl
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $17.0 @s32 = $07.0
	.loc 1 20 0
	mov edx, eax
	# $18.0 @s32 = -1
	mov ecx, -1
	# $19.0 @bool = neq @s32 $17.0, -1
	cmp edx, -1
	setne cl
	# if $19.0 then L19 else L20
	test cl, cl
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $21.0 @s64 = $10.0
	.loc 1 22 0
	mov rdx, rsi
	# $22.0 @s64 = -1
	mov rcx, -1
	# $23.0 @bool = neq @s64 $21.0, -1
	cmp rdx, -1
	setne cl
	# if $23.0 then L22 else L23
	test cl, cl
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $25.0 @s64 = $10.0
	.loc 1 24 0
	mov rcx, rsi
	# $26.0 @s64 = 0
	mov rdx, 0
	# $27.0 @bool = goe @s64 $25.0, 0
	cmp rcx, 0
	setge cl
	# if $27.0 then L25 else L26
	test cl, cl
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $30.0 @s32 = $07.0
	.loc 1 26 0
	# $31.0 @f64 = cast @s32 $30.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $29.0 @f64 = $31.0
	# $32.0 @f64 = $29.0
	.loc 1 27 0
	# $33.0 @f64 = -1
	movsd xmm9, QWORD PTR [rip + .Lfloat0]
	# $34.0 @bool = neq @f64 $32.0, -1
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $34.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $36.0 @s32 = 0
	.loc 1 29 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# $37.0 @s32 = $01.5
	# ret $37.0
	ret
.LL28:
	# $35.0 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL25:
	# $28.0 @s32 = 4
	.loc 1 25 0
	mov eax, 4
	# $01.2 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL22:
	# $24.0 @s32 = 3
	.loc 1 23 0
	mov eax, 3
	# $01.3 @s32 = 3
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L15
	jmp .LL15
.LL19:
	# $20.0 @s32 = 2
	.loc 1 21 0
	mov eax, 2
	# $01.4 @s32 = 2
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L15
	jmp .LL15
.LL16:
	# $16.0 @s32 = 1
	.loc 1 19 0
	mov eax, 1
	# $01.6 @s32 = 1
	mov eax, 1
	# $01.5 @s32 = $01.6
	# goto L15
	jmp .LL15
.size "arkoi_widened_sign", .-"arkoi_widened_sign"

.global "arkoi_widened_unsigned"
.type "arkoi_widened_unsigned", @function
"arkoi_widened_unsigned":
	# $03.0 @u8 = 200
	.loc 1 33 0
	mov al, 200
	# $02.0 @u8 = 200
	mov al, 200
	# $05.0 @u8 = 200
	.loc 1 34 0
	mov al, 200
	# $06.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx eax, r10b
	# $04.0 @s32 = $06.0
	# $07.0 @s32 = $04.0
	.loc 1 35 0
	# $08.0 @s32 = 200
	mov ecx, 200
	# $09.0 @bool = neq @s32 $07.0, 200
	cmp eax, 200
	setne al
	# if $09.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $12.0 @u32 = 4000000000
	.loc 1 37 0
	mov eax, 4000000000
	# $11.0 @u32 = 4000000000
	mov eax, 4000000000
	# $14.0 @u32 = 4000000000
	.loc 1 38 0
	mov eax, 4000000000
	# $15.0 @u64 = cast @u32 4000000000
	mov r10d, 4000000000
	mov rax, r10
	# $13.0 @u64 = $15.0
	# $16.0 @u64 = $13.0
	.loc 1 39 0
	mov rcx, rax
	# $17.0 @u64 = 4000000000
	mov rax, 4000000000
	# $18.0 @bool = neq @u64 $16.0, 4000000000
	mov r11, 4000000000
	cmp rcx, r11
	setne al
	# if $18.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $21.0 @s32 = 2000000000
	.loc 1 41 0
	mov eax, 2000000000
	# $20.0 @s32 = 2000000000
	mov eax, 2000000000
	# $23.0 @s32 = 2000000000
	.loc 1 42 0
	mov eax, 2000000000
	# $24.0 @bool = lth @s32 2000000000, 0
	mov r10d, 2000000000
	cmp r10d, 0
	setl al
	# if $24.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $25.0 @u64 = cast @s32 2000000000
	.loc 1 42 0
	mov r10d, 2000000000
	movsxd rax, r10d
	# $22.0 @u64 = $25.0
	# $26.0 @u64 = $22.0
	.loc 1 43 0
	# $27.0 @u64 = 2000000000
	mov rcx, 2000000000
	# $28.0 @bool = neq @u64 $26.0, 2000000000
	cmp rax, 2000000000
	setne al
	# if $28.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $30.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# $31.0 @s32 = $01.3
	# ret $31.0
	ret
.LL41:
	# $29.0 @s32 = 8
	.loc 1 44 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L32
	jmp .LL32
.LL39:
	# stop "The value doesn't fit into @u64"
	.loc 1 42 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 92
	jmp .Lstop
.LL36:
	# $19.0 @s32 = 7
	.loc 1 40 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L32
	jmp .LL32
.LL33:
	# $10.0 @s32 = 6
	.loc 1 36 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L32
	jmp .LL32
.size "arkoi_widened_unsigned", .-"arkoi_widened_unsigned"

.global "arkoi_narrowed"
.type "arkoi_narrowed", @function
"arkoi_narrowed":
	# $03.0 @s32 = 200
	.loc 1 49 0
	mov eax, 200
	# $02.0 @s32 = 200
	mov eax, 200
	# $05.0 @s32 = 200
	.loc 1 50 0
	mov eax, 200
	# $06.0 @bool = lth @s32 200, 0
	mov r10d, 200
	cmp r10d, 0
	setl al
	# if $06.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $07.0 @bool = gth @s32 200, 255
	.loc 1 50 0
	mov r10d, 200
	cmp r10d, 255
	setg al
	# if $07.0 then L46 else L48
	test al, al
	jnz .LL46
	jmp .LL48
.LL48:
	# $08.0 @u8 = cast @s32 200
	.loc 1 50 0
	mov r10d, 200
	mov al, r10b
	# $04.0 @u8 = $08.0
	# $09.0 @u8 = $04.0
	.loc 1 51 0
	mov cl, al
	# $10.0 @u8 = 200
	mov al, 200
	# $11.0 @bool = neq @u8 $09.0, 200
	cmp cl, 200
	setne al
	# if $11.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# goto L51
	jmp .LL51
.LL51:
	# $14.0 @s32 = -56
	.loc 1 53 0
	mov eax, -56
	# $13.0 @s32 = -56
	mov eax, -56
	# $16.0 @s32 = -56
	.loc 1 54 0
	mov eax, -56
	# $17.0 @bool = lth @s32 -56, -128
	mov r10d, -56
	cmp r10d, -128
	setl al
	# if $17.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $18.0 @bool = gth @s32 -56, 127
	.loc 1 54 0
	mov r10d, -56
	cmp r10d, 127
	setg al
	# if $18.0 then L52 else L54
	test al, al
	jnz .LL52
	jmp .LL54
.LL54:
	# $19.0 @s8 = cast @s32 -56
	.loc 1 54 0
	mov r10d, -56
	mov al, r10b
	# $15.0 @s8 = $19.0
	# $21.0 @s8 = $15.0
	.loc 1 55 0
	# $22.0 @s64 = cast @s8 $21.0
	movsx rax, al
	# $20.0 @s64 = $22.0
	# $23.0 @s64 = $20.0
	.loc 1 56 0
	mov rcx, rax
	# $24.0 @s64 = -56
	mov rax, -56
	# $25.0 @bool = neq @s64 $23.0, -56
	cmp rcx, -56
	setne al
	# if $25.0 then L55 else L56
	test al, al
	jnz .LL55
	jmp .LL56
.LL56:
	# $27.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L45
	jmp .LL45
.LL45:
	# $28.0 @s32 = $01.2
	# ret $28.0
	ret
.LL55:
	# $26.0 @s32 = 10
	.loc 1 57 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L45
	jmp .LL45
.LL52:
	# stop "The value doesn't fit into @s8"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 91
	jmp .Lstop
.LL49:
	# $12.0 @s32 = 9
	.loc 1 52 0
	mov eax, 9
	# $01.3 @s32 = 9
	mov eax, 9
	# $01.2 @s32 = $01.3
	# goto L45
	jmp .LL45
.LL46:
	# stop "The value doesn't fit into @u8"
	.loc 1 50 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 91
	jmp .Lstop
.size "arkoi_narrowed", .-"arkoi_narrowed"

.global "arkoi_written"
.type "arkoi_written", @function
"arkoi_written":
	# $03.0 @f64 = 2.9
	.loc 1 62 0
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# $02.0 @f64 = 2.9
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $04.0 @f64 = 2.9
	.loc 1 63 0
	movsd xmm8, QWORD PTR [rip + .Lfloat7]
	# $05.0 @bool = lth @f64 2.9, 2147483648
	movsd xmm10, QWORD PTR [rip + .Lfloat9]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat8]
	seta al
	# if $05.0 then L64 else L63
	test al, al
	jnz .LL64
	jmp .LL63
.LL63:
	# stop "The value doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 91
	jmp .Lstop
.LL64:
	# $06.0 @bool = gth @f64 2.9, -2147483649
	.loc 1 63 0
	movsd xmm10, QWORD PTR [rip + .Lfloat11]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat12]
	seta al
	# if $06.0 then L65 else L63
	test al, al
	jnz .LL65
	jmp .LL63
.LL65:
	# $07.0 @s32 = cast @f64 2.9
	.loc 1 63 0
	cvttsd2si r10d, QWORD PTR [rip + .Lfloat13]
	mov ecx, r10d
	# $08.0 @s32 = 2
	mov eax, 2
	# $09.0 @bool = neq @s32 $07.0, 2
	cmp ecx, 2
	setne al
	# if $09.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# goto L62
	jmp .LL62
.LL62:
	# $12.0 @s32 = 200
	.loc 1 65 0
	mov eax, 200
	# $11.0 @s32 = 200
	mov eax, 200
	# $13.0 @s32 = 200
	.loc 1 66 0
	mov eax, 200
	# $14.0 @bool = lth @s32 200, 0
	mov r10d, 200
	cmp r10d, 0
	setl al
	# if $14.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL70:
	# $15.0 @bool = gth @s32 200, 255
	.loc 1 66 0
	mov r10d, 200
	cmp r10d, 255
	setg al
	# if $15.0 then L69 else L71
	test al, al
	jnz .LL69
	jmp .LL71
.LL71:
	# $16.0 @u8 = cast @s32 200
	.loc 1 66 0
	mov r10d, 200
	mov al, r10b
	# $17.0 @u8 = 200
	mov cl, 200
	# $18.0 @bool = neq @u8 $16.0, 200
	cmp al, 200
	setne al
	# if $18.0 then L66 else L67
	test al, al
	jnz .LL66
	jmp .LL67
.LL67:
	# goto L68
	jmp .LL68
.LL68:
	# $20.0 @s32 = 200
	.loc 1 68 0
	mov eax, 200
	# $21.0 @bool = lth @s32 200, 0
	mov r10d, 200
	cmp r10d, 0
	setl al
	# if $21.0 then L75 else L76
	test al, al
	jnz .LL75
	jmp .LL76
.LL76:
	# $22.0 @bool = gth @s32 200, 255
	.loc 1 68 0
	mov r10d, 200
	cmp r10d, 255
	setg al
	# if $22.0 then L75 else L77
	test al, al
	jnz .LL75
	jmp .LL77
.LL77:
	# $23.0 @u8 = cast @s32 200
	.loc 1 68 0
	mov r10d, 200
	mov al, r10b
	# $24.0 @s32 = cast @u8 $23.0
	movzx eax, al
	# $25.0 @s32 = 1
	mov ecx, 1
	# $26.0 @s32 = add @s32 $24.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $27.0 @bool = status overflow $26.0
	seto al
	# if $27.0 then L78 else L79
	test al, al
	jnz .LL78
	jmp .LL79
.LL79:
	# $28.0 @s32 = 201
	.loc 1 68 0
	mov eax, 201
	# $29.0 @bool = neq @s32 $26.0, 201
	cmp ecx, 201
	setne al
	# if $29.0 then L72 else L73
	test al, al
	jnz .LL72
	jmp .LL73
.LL73:
	# goto L74
	jmp .LL74
.LL74:
	# $31.0 @f64 = 2.9
	.loc 1 70 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $32.0 @bool = lth @f64 2.9, 2147483648
	movsd xmm10, QWORD PTR [rip + .Lfloat16]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat15]
	seta al
	# if $32.0 then L84 else L83
	test al, al
	jnz .LL84
	jmp .LL83
.LL83:
	# stop "The value doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 92
	jmp .Lstop
.LL84:
	# $33.0 @bool = gth @f64 2.9, -2147483649
	.loc 1 70 0
	movsd xmm10, QWORD PTR [rip + .Lfloat18]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat19]
	seta al
	# if $33.0 then L85 else L83
	test al, al
	jnz .LL85
	jmp .LL83
.LL85:
	# $34.0 @s32 = cast @f64 2.9
	.loc 1 70 0
	cvttsd2si r10d, QWORD PTR [rip + .Lfloat20]
	mov eax, r10d
	# $35.0 @f64 = cast @s32 $34.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $36.0 @f64 = 4
	movsd xmm9, QWORD PTR [rip + .Lfloat21]
	# $37.0 @f64 = div @f64 $35.0, 4
	movsd xmm10, xmm8
	divsd xmm10, QWORD PTR [rip + .Lfloat22]
	movsd xmm9, xmm10
	# $38.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $39.0 @bool = neq @f64 $37.0, 0.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat24]
	setne al
	setp r10b
	or al, r10b
	# if $39.0 then L80 else L81
	test al, al
	jnz .LL80
	jmp .LL81
.LL81:
	# $41.0 @s32 = 0
	.loc 1 72 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L59
	jmp .LL59
.LL59:
	# $42.0 @s32 = $01.4
	# ret $42.0
	ret
.LL80:
	# $40.0 @s32 = 14
	.loc 1 71 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L59
	jmp .LL59
.LL72:
	# $30.0 @s32 = 13
	.loc 1 69 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L59
	jmp .LL59
.LL78:
	# stop "The sum doesn't fit into @s32"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 89
	jmp .Lstop
.LL75:
	# stop "The value doesn't fit into @u8"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 91
	jmp .Lstop
.LL66:
	# $19.0 @s32 = 12
	.loc 1 67 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L59
	jmp .LL59
.LL69:
	# stop "The value doesn't fit into @u8"
	.loc 1 66 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 90
	jmp .Lstop
.LL60:
	# $10.0 @s32 = 11
	.loc 1 64 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L59
	jmp .LL59
.size "arkoi_written", .-"arkoi_written"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	-1
	.Lfloat1: .double	-1
	.Lfloat5: .double	2.9
	.Lfloat6: .double	2.9
	.Lfloat7: .double	2.9
	.Lfloat8: .double	2.9
	.Lfloat9: .double	2147483648
	.Lfloat11: .double	2.9
	.Lfloat12: .double	-2147483649
	.Lfloat13: .double	2.9
	.Lfloat14: .double	2.9
	.Lfloat15: .double	2.9
	.Lfloat16: .double	2147483648
	.Lfloat18: .double	2.9
	.Lfloat19: .double	-2147483649
	.Lfloat20: .double	2.9
	.Lfloat21: .double	4
	.Lfloat22: .double	4
	.Lfloat23: .double	0.5
	.Lfloat24: .double	0.5
.section .rodata
	.Ltext2: .string	"arkoi_language/e2e/programs/constant_conversions.ark:42:14: The value doesn't fit into @u64\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/constant_conversions.ark:54:13: The value doesn't fit into @s8\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/constant_conversions.ark:50:13: The value doesn't fit into @u8\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/constant_conversions.ark:63:8: The value doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/constant_conversions.ark:70:13: The value doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/constant_conversions.ark:68:8: The sum doesn't fit into @s32\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/constant_conversions.ark:68:13: The value doesn't fit into @u8\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/constant_conversions.ark:66:8: The value doesn't fit into @u8\012"
