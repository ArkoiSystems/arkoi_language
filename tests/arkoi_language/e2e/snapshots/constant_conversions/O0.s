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
	# $10.0 @s32 = call[arkoi] truncated, 0
	.loc 1 6 0
	call "arkoi_truncated"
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
	# $14.0 @s32 = cast @s16 $13.0
	movsx edx, cx
	# $15.0 @s16 = -1
	mov cx, -1
	# $16.0 @s32 = cast @s16 -1
	mov r10w, -1
	movsx ecx, r10w
	# $17.0 @bool = neq @s32 $14.0, $16.0
	cmp edx, ecx
	setne cl
	# if $17.0 then L16 else L17
	test cl, cl
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $19.0 @s32 = $07.0
	.loc 1 20 0
	mov ecx, eax
	# $20.0 @s32 = -1
	mov edx, -1
	# $21.0 @bool = neq @s32 $19.0, -1
	cmp ecx, -1
	setne cl
	# if $21.0 then L19 else L20
	test cl, cl
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $23.0 @s64 = $10.0
	.loc 1 22 0
	mov rcx, rsi
	# $24.0 @s64 = -1
	mov rdx, -1
	# $25.0 @bool = neq @s64 $23.0, -1
	cmp rcx, -1
	setne cl
	# if $25.0 then L22 else L23
	test cl, cl
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $27.0 @s64 = $10.0
	.loc 1 24 0
	mov rcx, rsi
	# $28.0 @s64 = 0
	mov rdx, 0
	# $29.0 @bool = goe @s64 $27.0, 0
	cmp rcx, 0
	setge cl
	# if $29.0 then L25 else L26
	test cl, cl
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $32.0 @s32 = $07.0
	.loc 1 26 0
	# $33.0 @f64 = cast @s32 $32.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $31.0 @f64 = $33.0
	# $34.0 @f64 = $31.0
	.loc 1 27 0
	movsd xmm9, xmm8
	# $35.0 @f64 = -1
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $36.0 @bool = neq @f64 $34.0, -1
	ucomisd xmm9, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $36.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $38.0 @s32 = 0
	.loc 1 29 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# $39.0 @s32 = $01.5
	# ret $39.0
	ret
.LL28:
	# $37.0 @s32 = 5
	.loc 1 28 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL25:
	# $30.0 @s32 = 4
	.loc 1 25 0
	mov eax, 4
	# $01.2 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL22:
	# $26.0 @s32 = 3
	.loc 1 23 0
	mov eax, 3
	# $01.3 @s32 = 3
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L15
	jmp .LL15
.LL19:
	# $22.0 @s32 = 2
	.loc 1 21 0
	mov eax, 2
	# $01.4 @s32 = 2
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L15
	jmp .LL15
.LL16:
	# $18.0 @s32 = 1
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
	# $21.0 @s32 = -1
	.loc 1 41 0
	mov eax, -1
	# $20.0 @s32 = -1
	mov eax, -1
	# $23.0 @s32 = -1
	.loc 1 42 0
	mov eax, -1
	# $24.0 @u64 = cast @s32 -1
	mov r10d, -1
	movsxd rax, r10d
	# $22.0 @u64 = $24.0
	# $25.0 @u64 = $22.0
	.loc 1 43 0
	mov rcx, rax
	# $26.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# $27.0 @bool = neq @u64 $25.0, 18446744073709551615
	cmp rcx, 18446744073709551615
	setne al
	# if $27.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $29.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# $30.0 @s32 = $01.3
	# ret $30.0
	ret
.LL39:
	# $28.0 @s32 = 8
	.loc 1 44 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L32
	jmp .LL32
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

.global "arkoi_truncated"
.type "arkoi_truncated", @function
"arkoi_truncated":
	# $03.0 @s32 = 456
	.loc 1 49 0
	mov eax, 456
	# $02.0 @s32 = 456
	mov eax, 456
	# $05.0 @s32 = 456
	.loc 1 50 0
	mov ecx, 456
	# $06.0 @u8 = cast @s32 456
	mov r10d, 456
	mov cl, r10b
	# $04.0 @u8 = $06.0
	# $07.0 @u8 = $04.0
	.loc 1 51 0
	# $08.0 @s32 = cast @u8 $07.0
	movzx ecx, cl
	# $09.0 @u8 = 200
	mov dl, 200
	# $10.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx edx, r10b
	# $11.0 @bool = neq @s32 $08.0, $10.0
	cmp ecx, edx
	setne cl
	# if $11.0 then L44 else L45
	test cl, cl
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $14.0 @s32 = $02.0
	.loc 1 53 0
	# $15.0 @s8 = cast @s32 $14.0
	mov r10d, eax
	mov al, r10b
	# $13.0 @s8 = $15.0
	# $17.0 @s8 = $13.0
	.loc 1 54 0
	# $18.0 @s64 = cast @s8 $17.0
	movsx rax, al
	# $16.0 @s64 = $18.0
	# $19.0 @s64 = $16.0
	.loc 1 55 0
	# $20.0 @s64 = -56
	mov rcx, -56
	# $21.0 @bool = neq @s64 $19.0, -56
	cmp rax, -56
	setne al
	# if $21.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $23.0 @s32 = 0
	.loc 1 57 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# $24.0 @s32 = $01.2
	# ret $24.0
	ret
.LL47:
	# $22.0 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL44:
	# $12.0 @s32 = 9
	.loc 1 52 0
	mov eax, 9
	# $01.3 @s32 = 9
	mov eax, 9
	# $01.2 @s32 = $01.3
	# goto L43
	jmp .LL43
.size "arkoi_truncated", .-"arkoi_truncated"

.global "arkoi_written"
.type "arkoi_written", @function
"arkoi_written":
	# $03.0 @f64 = 2.9
	.loc 1 61 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $02.0 @f64 = 2.9
	movsd xmm9, QWORD PTR [rip + .Lfloat3]
	# $04.0 @f64 = 2.9
	.loc 1 62 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $05.0 @s32 = cast @f64 2.9
	cvttsd2si r10d, QWORD PTR [rip + .Lfloat5]
	mov ecx, r10d
	# $06.0 @s32 = 2
	mov eax, 2
	# $07.0 @bool = neq @s32 $05.0, 2
	cmp ecx, 2
	setne al
	# if $07.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# goto L54
	jmp .LL54
.LL54:
	# $10.0 @s32 = 200
	.loc 1 64 0
	mov eax, 200
	# $09.0 @s32 = 200
	mov ecx, 200
	# $11.0 @s32 = 200
	.loc 1 65 0
	mov eax, 200
	# $12.0 @u8 = cast @s32 200
	mov r10d, 200
	mov al, r10b
	# $13.0 @s32 = cast @u8 $12.0
	movzx edx, al
	# $14.0 @u8 = 200
	mov al, 200
	# $15.0 @s32 = cast @u8 200
	mov r10b, 200
	movzx eax, r10b
	# $16.0 @bool = neq @s32 $13.0, $15.0
	cmp edx, eax
	setne al
	# if $16.0 then L55 else L56
	test al, al
	jnz .LL55
	jmp .LL56
.LL56:
	# goto L57
	jmp .LL57
.LL57:
	# $18.0 @s32 = $09.0
	.loc 1 67 0
	mov eax, ecx
	# $19.0 @u8 = cast @s32 $18.0
	mov r10d, eax
	mov al, r10b
	# $20.0 @s32 = cast @u8 $19.0
	movzx eax, al
	# $21.0 @s32 = 1
	mov ecx, 1
	# $22.0 @s32 = add @s32 $20.0, 1
	add eax, 1
	# $23.0 @s32 = 201
	mov ecx, 201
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
	# $26.0 @f64 = $02.0
	.loc 1 69 0
	movsd xmm8, xmm9
	# $27.0 @s32 = cast @f64 $26.0
	cvttsd2si r10d, xmm8
	mov eax, r10d
	# $28.0 @f64 = cast @s32 $27.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $29.0 @f64 = 4
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $30.0 @f64 = div @f64 $28.0, 4
	movsd xmm10, xmm9
	divsd xmm10, QWORD PTR [rip + .Lfloat7]
	movsd xmm8, xmm10
	# $31.0 @f64 = 0.5
	movsd xmm9, QWORD PTR [rip + .Lfloat8]
	# $32.0 @bool = neq @f64 $30.0, 0.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $34.0 @s32 = 0
	.loc 1 71 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L51
	jmp .LL51
.LL51:
	# $35.0 @s32 = $01.4
	# ret $35.0
	ret
.LL61:
	# $33.0 @s32 = 14
	.loc 1 70 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L51
	jmp .LL51
.LL58:
	# $25.0 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L51
	jmp .LL51
.LL55:
	# $17.0 @s32 = 12
	.loc 1 66 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L51
	jmp .LL51
.LL52:
	# $08.0 @s32 = 11
	.loc 1 63 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L51
	jmp .LL51
.size "arkoi_written", .-"arkoi_written"

.section .data
	.Lfloat0: .double	-1
	.Lfloat1: .double	-1
	.Lfloat2: .double	2.9
	.Lfloat3: .double	2.9
	.Lfloat4: .double	2.9
	.Lfloat5: .double	2.9
	.Lfloat6: .double	4
	.Lfloat7: .double	4
	.Lfloat8: .double	0.5
	.Lfloat9: .double	0.5
