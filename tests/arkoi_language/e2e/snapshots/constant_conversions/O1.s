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
	# $06.0 @s32 = call[arkoi] widened_unsigned, 0
	.loc 1 4 0
	call "arkoi_widened_unsigned"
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
	# $10.0 @s32 = call[arkoi] narrowed, 0
	.loc 1 6 0
	call "arkoi_narrowed"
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
	# $14.0 @s32 = call[arkoi] written, 0
	.loc 1 8 0
	call "arkoi_written"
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
	# $15.0 @bool = neq @s16 -1, -1
	.loc 1 18 0
	mov r10w, -1
	cmp r10w, -1
	setne al
	# if $15.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $19.0 @bool = neq @s32 -1, -1
	.loc 1 20 0
	mov r10d, -1
	cmp r10d, -1
	setne al
	# if $19.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $23.0 @bool = neq @s64 -1, -1
	.loc 1 22 0
	mov r10, -1
	cmp r10, -1
	setne al
	# if $23.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $27.0 @bool = goe @s64 -1, 0
	.loc 1 24 0
	mov r10, -1
	cmp r10, 0
	setge al
	# if $27.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $34.0 @bool = neq @f64 -1, -1
	.loc 1 27 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $34.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $01.0 @s32 = 0
	.loc 1 29 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# ret $01.5
	ret
.LL28:
	# $01.1 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL25:
	# $01.2 @s32 = 4
	.loc 1 25 0
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL22:
	# $01.3 @s32 = 3
	.loc 1 23 0
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L15
	jmp .LL15
.LL19:
	# $01.4 @s32 = 2
	.loc 1 21 0
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L15
	jmp .LL15
.LL16:
	# $01.6 @s32 = 1
	.loc 1 19 0
	mov eax, 1
	# $01.5 @s32 = $01.6
	# goto L15
	jmp .LL15
.size "arkoi_widened_sign", .-"arkoi_widened_sign"

.global "arkoi_widened_unsigned"
.type "arkoi_widened_unsigned", @function
"arkoi_widened_unsigned":
	# $09.0 @bool = neq @s32 200, 200
	.loc 1 35 0
	mov r10d, 200
	cmp r10d, 200
	setne al
	# if $09.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $18.0 @bool = neq @u64 4000000000, 4000000000
	.loc 1 39 0
	mov r10, 4000000000
	mov r11, 4000000000
	cmp r10, r11
	setne al
	# if $18.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $24.0 @bool = lth @s32 2000000000, 0
	.loc 1 42 0
	mov r10d, 2000000000
	cmp r10d, 0
	setl al
	# if $24.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $28.0 @bool = neq @u64 2000000000, 2000000000
	.loc 1 43 0
	mov r10, 2000000000
	cmp r10, 2000000000
	setne al
	# if $28.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $01.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# ret $01.3
	ret
.LL41:
	# $01.1 @s32 = 8
	.loc 1 44 0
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
	# $01.2 @s32 = 7
	.loc 1 40 0
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L32
	jmp .LL32
.LL33:
	# $01.4 @s32 = 6
	.loc 1 36 0
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L32
	jmp .LL32
.size "arkoi_widened_unsigned", .-"arkoi_widened_unsigned"

.global "arkoi_narrowed"
.type "arkoi_narrowed", @function
"arkoi_narrowed":
	# $06.0 @bool = lth @s32 200, 0
	.loc 1 50 0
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
	# $11.0 @bool = neq @u8 200, 200
	.loc 1 51 0
	mov r10b, 200
	cmp r10b, 200
	setne al
	# if $11.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# goto L51
	jmp .LL51
.LL51:
	# $17.0 @bool = lth @s32 -56, -128
	.loc 1 54 0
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
	# $25.0 @bool = neq @s64 -56, -56
	.loc 1 56 0
	mov r10, -56
	cmp r10, -56
	setne al
	# if $25.0 then L55 else L56
	test al, al
	jnz .LL55
	jmp .LL56
.LL56:
	# $01.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L45
	jmp .LL45
.LL45:
	# ret $01.2
	ret
.LL55:
	# $01.1 @s32 = 10
	.loc 1 57 0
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
	# $01.3 @s32 = 9
	.loc 1 52 0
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
	# $05.0 @bool = lth @f64 2.9, 2147483648
	.loc 1 63 0
	movsd xmm10, QWORD PTR [rip + .Lfloat6]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat5]
	seta al
	# if $05.0 then L64 else L63
	test al, al
	jnz .LL64
	jmp .LL63
.LL63:
	# stop "The value doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 91
	jmp .Lstop
.LL64:
	# $06.0 @bool = gth @f64 2.9, -2147483649
	.loc 1 63 0
	movsd xmm10, QWORD PTR [rip + .Lfloat8]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat9]
	seta al
	# if $06.0 then L65 else L63
	test al, al
	jnz .LL65
	jmp .LL63
.LL65:
	# $09.0 @bool = neq @s32 2, 2
	.loc 1 63 0
	mov r10d, 2
	cmp r10d, 2
	setne al
	# if $09.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# goto L62
	jmp .LL62
.LL62:
	# $14.0 @bool = lth @s32 200, 0
	.loc 1 66 0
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
	# $18.0 @bool = neq @u8 200, 200
	.loc 1 66 0
	mov r10b, 200
	cmp r10b, 200
	setne al
	# if $18.0 then L66 else L67
	test al, al
	jnz .LL66
	jmp .LL67
.LL67:
	# goto L68
	jmp .LL68
.LL68:
	# $21.0 @bool = lth @s32 200, 0
	.loc 1 68 0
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
	# $26.0 @s32 = add @s32 200, 1
	.loc 1 68 0
	mov r10d, 200
	add r10d, 1
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	seto cl
	# if $27.0 then L78 else L79
	test cl, cl
	jnz .LL78
	jmp .LL79
.LL79:
	# $29.0 @bool = neq @s32 $26.0, 201
	.loc 1 68 0
	cmp eax, 201
	setne al
	# if $29.0 then L72 else L73
	test al, al
	jnz .LL72
	jmp .LL73
.LL73:
	# goto L74
	jmp .LL74
.LL74:
	# $32.0 @bool = lth @f64 2.9, 2147483648
	.loc 1 70 0
	movsd xmm10, QWORD PTR [rip + .Lfloat11]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat10]
	seta al
	# if $32.0 then L84 else L83
	test al, al
	jnz .LL84
	jmp .LL83
.LL83:
	# stop "The value doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 92
	jmp .Lstop
.LL84:
	# $33.0 @bool = gth @f64 2.9, -2147483649
	.loc 1 70 0
	movsd xmm10, QWORD PTR [rip + .Lfloat13]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat14]
	seta al
	# if $33.0 then L85 else L83
	test al, al
	jnz .LL85
	jmp .LL83
.LL85:
	# $37.0 @f64 = div @f64 2, 4
	.loc 1 70 0
	movsd xmm10, QWORD PTR [rip + .Lfloat15]
	divsd xmm10, QWORD PTR [rip + .Lfloat16]
	movsd xmm8, xmm10
	# $39.0 @bool = neq @f64 $37.0, 0.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat17]
	setne al
	setp r10b
	or al, r10b
	# if $39.0 then L80 else L81
	test al, al
	jnz .LL80
	jmp .LL81
.LL81:
	# $01.0 @s32 = 0
	.loc 1 72 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L59
	jmp .LL59
.LL59:
	# ret $01.4
	ret
.LL80:
	# $01.1 @s32 = 14
	.loc 1 71 0
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L59
	jmp .LL59
.LL72:
	# $01.2 @s32 = 13
	.loc 1 69 0
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L59
	jmp .LL59
.LL78:
	# stop "The sum doesn't fit into @s32"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 89
	jmp .Lstop
.LL75:
	# stop "The value doesn't fit into @u8"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 91
	jmp .Lstop
.LL66:
	# $01.3 @s32 = 12
	.loc 1 67 0
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L59
	jmp .LL59
.LL69:
	# stop "The value doesn't fit into @u8"
	.loc 1 66 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 90
	jmp .Lstop
.LL60:
	# $01.5 @s32 = 11
	.loc 1 64 0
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
	.Lfloat6: .double	2147483648
	.Lfloat8: .double	2.9
	.Lfloat9: .double	-2147483649
	.Lfloat10: .double	2.9
	.Lfloat11: .double	2147483648
	.Lfloat13: .double	2.9
	.Lfloat14: .double	-2147483649
	.Lfloat15: .double	2
	.Lfloat16: .double	4
	.Lfloat17: .double	0.5
.section .rodata
	.Ltext2: .string	"arkoi_language/e2e/programs/constant_conversions.ark:42:14: The value doesn't fit into @u64\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/constant_conversions.ark:54:13: The value doesn't fit into @s8\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/constant_conversions.ark:50:13: The value doesn't fit into @u8\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/constant_conversions.ark:63:8: The value doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/constant_conversions.ark:70:13: The value doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/constant_conversions.ark:68:8: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/constant_conversions.ark:68:13: The value doesn't fit into @u8\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/constant_conversions.ark:66:8: The value doesn't fit into @u8\012"
