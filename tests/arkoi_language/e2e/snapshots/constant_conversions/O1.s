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
	# $10.0 @s32 = call[arkoi] truncated, 0
	.loc 1 6 0
	call "arkoi_truncated"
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
	# $13.0 @s32 = call[arkoi] truncated, 0
	.loc 1 7 0
	call "arkoi_truncated"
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
	# $07.0 @s32 = -1
	.loc 1 16 0
	mov edx, -1
	# $10.0 @s64 = -1
	.loc 1 17 0
	mov rcx, -1
	# $17.0 @bool = neq @s32 -1, -1
	.loc 1 18 0
	mov r10d, -1
	cmp r10d, -1
	setne al
	# if $17.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $21.0 @bool = neq @s32 $07.0, -1
	.loc 1 20 0
	cmp edx, -1
	setne al
	# if $21.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $25.0 @bool = neq @s64 $10.0, -1
	.loc 1 22 0
	cmp rcx, -1
	setne al
	# if $25.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $29.0 @bool = goe @s64 $10.0, 0
	.loc 1 24 0
	cmp rcx, 0
	setge al
	# if $29.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $33.0 @f64 = cast @s32 $07.0
	.loc 1 26 0
	cvtsi2sd xmm10, edx
	movsd xmm8, xmm10
	# $36.0 @bool = neq @f64 $33.0, -1
	.loc 1 27 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat0]
	setne al
	setp r10b
	or al, r10b
	# if $36.0 then L28 else L29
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
	# $27.0 @bool = neq @u64 18446744073709551615, 18446744073709551615
	.loc 1 43 0
	mov r10, 18446744073709551615
	cmp r10, 18446744073709551615
	setne al
	# if $27.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $01.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# ret $01.3
	ret
.LL39:
	# $01.1 @s32 = 8
	.loc 1 44 0
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L32
	jmp .LL32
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

.global "arkoi_truncated"
.type "arkoi_truncated", @function
"arkoi_truncated":
	# $02.0 @s32 = 456
	.loc 1 49 0
	mov ecx, 456
	# $11.0 @bool = neq @s32 200, 200
	.loc 1 51 0
	mov r10d, 200
	cmp r10d, 200
	setne al
	# if $11.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $15.0 @s8 = cast @s32 $02.0
	.loc 1 53 0
	mov r10d, ecx
	mov al, r10b
	# $18.0 @s64 = cast @s8 $15.0
	.loc 1 54 0
	movsx rax, al
	# $21.0 @bool = neq @s64 $18.0, -56
	.loc 1 55 0
	cmp rax, -56
	setne al
	# if $21.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $01.0 @s32 = 0
	.loc 1 57 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# ret $01.2
	ret
.LL47:
	# $01.1 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL44:
	# $01.3 @s32 = 9
	.loc 1 52 0
	mov eax, 9
	# $01.2 @s32 = $01.3
	# goto L43
	jmp .LL43
.size "arkoi_truncated", .-"arkoi_truncated"

.global "arkoi_written"
.type "arkoi_written", @function
"arkoi_written":
	# $02.0 @f64 = 2.9
	.loc 1 61 0
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $07.0 @bool = neq @s32 2, 2
	.loc 1 62 0
	mov r10d, 2
	cmp r10d, 2
	setne al
	# if $07.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# goto L54
	jmp .LL54
.LL54:
	# $09.0 @s32 = 200
	.loc 1 64 0
	mov eax, 200
	# $16.0 @bool = neq @s32 200, 200
	.loc 1 65 0
	mov r10d, 200
	cmp r10d, 200
	setne cl
	# if $16.0 then L55 else L56
	test cl, cl
	jnz .LL55
	jmp .LL56
.LL56:
	# goto L57
	jmp .LL57
.LL57:
	# $19.0 @u8 = cast @s32 $09.0
	.loc 1 67 0
	mov r10d, eax
	mov al, r10b
	# $20.0 @s32 = cast @u8 $19.0
	movzx eax, al
	# $22.0 @s32 = add @s32 $20.0, 1
	add eax, 1
	# $24.0 @bool = neq @s32 $22.0, 201
	cmp eax, 201
	setne al
	# if $24.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# goto L60
	jmp .LL60
.LL60:
	# $27.0 @s32 = cast @f64 $02.0
	.loc 1 69 0
	cvttsd2si r10d, xmm8
	mov eax, r10d
	# $28.0 @f64 = cast @s32 $27.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $30.0 @f64 = div @f64 $28.0, 4
	divsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $32.0 @bool = neq @f64 $30.0, 0.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $01.0 @s32 = 0
	.loc 1 71 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L51
	jmp .LL51
.LL51:
	# ret $01.4
	ret
.LL61:
	# $01.1 @s32 = 14
	.loc 1 70 0
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L51
	jmp .LL51
.LL58:
	# $01.2 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L51
	jmp .LL51
.LL55:
	# $01.3 @s32 = 12
	.loc 1 66 0
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L51
	jmp .LL51
.LL52:
	# $01.5 @s32 = 11
	.loc 1 63 0
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L51
	jmp .LL51
.size "arkoi_written", .-"arkoi_written"

.section .data
	.Lfloat0: .double	-1
	.Lfloat1: .double	2.9
	.Lfloat2: .double	4
	.Lfloat3: .double	0.5
