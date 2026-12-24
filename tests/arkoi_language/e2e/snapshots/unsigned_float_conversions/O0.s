.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/unsigned_float_conversions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] u32_to_float, 0
	.loc 1 2 0
	call "arkoi_u32_to_float"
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
	# $06.0 @s32 = call[arkoi] u64_to_float, 0
	.loc 1 4 0
	call "arkoi_u64_to_float"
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
	# $10.0 @s32 = call[arkoi] float_to_u32, 0
	.loc 1 6 0
	call "arkoi_float_to_u32"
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
	# $14.0 @s32 = call[arkoi] float_to_u64, 0
	.loc 1 8 0
	call "arkoi_float_to_u64"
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
	# $17.0 @s32 = call[arkoi] float_to_u64, 0
	.loc 1 9 0
	call "arkoi_float_to_u64"
	# $01.1 @s32 = $17.0
	.loc 1 9 0
	# $01.4 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] float_to_u32, 0
	.loc 1 7 0
	call "arkoi_float_to_u32"
	# $01.2 @s32 = $13.0
	.loc 1 7 0
	# $01.4 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] u64_to_float, 0
	.loc 1 5 0
	call "arkoi_u64_to_float"
	# $01.3 @s32 = $09.0
	.loc 1 5 0
	# $01.4 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] u32_to_float, 0
	.loc 1 3 0
	call "arkoi_u32_to_float"
	# $01.5 @s32 = $05.0
	.loc 1 3 0
	# $01.4 @s32 = $01.5
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_u32_to_float"
.type "arkoi_u32_to_float", @function
"arkoi_u32_to_float":
	# $03.0 @u32 = 4000000000
	.loc 1 14 0
	mov eax, 4000000000
	# $02.0 @u32 = 4000000000
	mov eax, 4000000000
	# $05.0 @u32 = 4000000000
	.loc 1 15 0
	mov eax, 4000000000
	# $06.0 @f64 = cast @u32 4000000000
	mov r10d, 4000000000
	cvtsi2sd xmm10, r10
	movsd xmm8, xmm10
	# $04.0 @f64 = $06.0
	# $07.0 @f64 = $04.0
	.loc 1 16 0
	# $08.0 @f64 = 4e+09
	movsd xmm9, QWORD PTR [rip + .Lfloat0]
	# $09.0 @bool = neq @f64 $07.0, 4e+09
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $09.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $12.0 @u32 = 4000000000
	.loc 1 18 0
	mov eax, 4000000000
	# $13.0 @f32 = cast @u32 4000000000
	mov r10d, 4000000000
	cvtsi2ss xmm10, r10
	movss xmm8, xmm10
	# $11.0 @f32 = $13.0
	# $14.0 @f32 = $11.0
	.loc 1 19 0
	movss xmm9, xmm8
	# $15.0 @f32 = 4e+09
	movss xmm8, DWORD PTR [rip + .Lfloat2]
	# $16.0 @bool = neq @f32 $14.0, 4e+09
	ucomiss xmm9, DWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $16.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $19.0 @u32 = 4294967295
	.loc 1 21 0
	mov eax, 4294967295
	# $18.0 @u32 = 4294967295
	mov eax, 4294967295
	# $21.0 @u32 = 4294967295
	.loc 1 22 0
	mov eax, 4294967295
	# $22.0 @f64 = cast @u32 4294967295
	mov r10d, 4294967295
	cvtsi2sd xmm10, r10
	movsd xmm8, xmm10
	# $20.0 @f64 = $22.0
	# $23.0 @f64 = $20.0
	.loc 1 23 0
	movsd xmm9, xmm8
	# $24.0 @f64 = 4294967295
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $25.0 @bool = neq @f64 $23.0, 4294967295
	ucomisd xmm9, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $25.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $27.0 @s32 = 0
	.loc 1 25 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# $28.0 @s32 = $01.3
	# ret $28.0
	ret
.LL22:
	# $26.0 @s32 = 3
	.loc 1 24 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL19:
	# $17.0 @s32 = 2
	.loc 1 20 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL16:
	# $10.0 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L15
	jmp .LL15
.size "arkoi_u32_to_float", .-"arkoi_u32_to_float"

.global "arkoi_u64_to_float"
.type "arkoi_u64_to_float", @function
"arkoi_u64_to_float":
	# $03.0 @u64 = 5
	.loc 1 28 0
	mov rax, 5
	# $02.0 @u64 = 5
	mov rax, 5
	# $05.0 @u64 = 5
	.loc 1 29 0
	mov rax, 5
	# $06.0 @f64 = cast @u64 5
	mov r10, 5
	test r10, r10
	js .L0
	cvtsi2sd xmm10, r10
	jmp .L1
.L0:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L1:
	movsd xmm8, xmm10
	# $04.0 @f64 = $06.0
	# $07.0 @f64 = $04.0
	.loc 1 30 0
	movsd xmm9, xmm8
	# $08.0 @f64 = 5
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $09.0 @bool = neq @f64 $07.0, 5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat7]
	setne al
	setp r10b
	or al, r10b
	# if $09.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $12.0 @u64 = 18446744073709551615
	.loc 1 32 0
	mov rax, 18446744073709551615
	# $11.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# $14.0 @u64 = 18446744073709551615
	.loc 1 33 0
	mov rax, 18446744073709551615
	# $15.0 @f64 = cast @u64 18446744073709551615
	mov r10, 18446744073709551615
	test r10, r10
	js .L2
	cvtsi2sd xmm10, r10
	jmp .L3
.L2:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L3:
	movsd xmm8, xmm10
	# $13.0 @f64 = $15.0
	# $16.0 @f64 = $13.0
	.loc 1 34 0
	# $17.0 @f64 = 18446744073709551616
	movsd xmm9, QWORD PTR [rip + .Lfloat8]
	# $18.0 @bool = neq @f64 $16.0, 18446744073709551616
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $18.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# goto L32
	jmp .LL32
.LL32:
	# $21.0 @u64 = 18446744073709551615
	.loc 1 36 0
	mov rax, 18446744073709551615
	# $22.0 @f32 = cast @u64 18446744073709551615
	mov r10, 18446744073709551615
	test r10, r10
	js .L4
	cvtsi2ss xmm10, r10
	jmp .L5
.L4:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2ss xmm10, r11
	addss xmm10, xmm10
.L5:
	movss xmm8, xmm10
	# $20.0 @f32 = $22.0
	# $23.0 @f32 = $20.0
	.loc 1 37 0
	# $24.0 @f32 = 1.8446744e+19
	movss xmm9, DWORD PTR [rip + .Lfloat10]
	# $25.0 @bool = neq @f32 $23.0, 1.8446744e+19
	ucomiss xmm8, DWORD PTR [rip + .Lfloat11]
	setne al
	setp r10b
	or al, r10b
	# if $25.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $28.0 @u64 = 9223372036854776833
	.loc 1 40 0
	mov rax, 9223372036854776833
	# $27.0 @u64 = 9223372036854776833
	mov rax, 9223372036854776833
	# $30.0 @u64 = 9223372036854776833
	.loc 1 41 0
	mov rax, 9223372036854776833
	# $31.0 @f64 = cast @u64 9223372036854776833
	mov r10, 9223372036854776833
	test r10, r10
	js .L6
	cvtsi2sd xmm10, r10
	jmp .L7
.L6:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L7:
	movsd xmm8, xmm10
	# $29.0 @f64 = $31.0
	# $32.0 @f64 = $29.0
	.loc 1 42 0
	# $33.0 @f64 = 9223372036854777856
	movsd xmm9, QWORD PTR [rip + .Lfloat12]
	# $34.0 @bool = neq @f64 $32.0, 9223372036854777856
	ucomisd xmm8, QWORD PTR [rip + .Lfloat13]
	setne al
	setp r10b
	or al, r10b
	# if $34.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $37.0 @u64 = 9223372586610589697
	.loc 1 44 0
	mov rax, 9223372586610589697
	# $36.0 @u64 = 9223372586610589697
	mov rax, 9223372586610589697
	# $39.0 @u64 = 9223372586610589697
	.loc 1 45 0
	mov rax, 9223372586610589697
	# $40.0 @f32 = cast @u64 9223372586610589697
	mov r10, 9223372586610589697
	test r10, r10
	js .L8
	cvtsi2ss xmm10, r10
	jmp .L9
.L8:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2ss xmm10, r11
	addss xmm10, xmm10
.L9:
	movss xmm8, xmm10
	# $38.0 @f32 = $40.0
	# $41.0 @f32 = $38.0
	.loc 1 46 0
	movss xmm9, xmm8
	# $42.0 @f32 = 9.223373e+18
	movss xmm8, DWORD PTR [rip + .Lfloat14]
	# $43.0 @bool = neq @f32 $41.0, 9.223373e+18
	ucomiss xmm9, DWORD PTR [rip + .Lfloat15]
	setne al
	setp r10b
	or al, r10b
	# if $43.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $45.0 @s32 = 0
	.loc 1 48 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L26
	jmp .LL26
.LL26:
	# $46.0 @s32 = $01.5
	# ret $46.0
	ret
.LL39:
	# $44.0 @s32 = 8
	.loc 1 47 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.5 @s32 = $01.1
	# goto L26
	jmp .LL26
.LL36:
	# $35.0 @s32 = 7
	.loc 1 43 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.5 @s32 = $01.2
	# goto L26
	jmp .LL26
.LL33:
	# $26.0 @s32 = 6
	.loc 1 38 0
	mov eax, 6
	# $01.3 @s32 = 6
	mov eax, 6
	# $01.5 @s32 = $01.3
	# goto L26
	jmp .LL26
.LL30:
	# $19.0 @s32 = 5
	.loc 1 35 0
	mov eax, 5
	# $01.4 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.4
	# goto L26
	jmp .LL26
.LL27:
	# $10.0 @s32 = 4
	.loc 1 31 0
	mov eax, 4
	# $01.6 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.6
	# goto L26
	jmp .LL26
.size "arkoi_u64_to_float", .-"arkoi_u64_to_float"

.global "arkoi_float_to_u32"
.type "arkoi_float_to_u32", @function
"arkoi_float_to_u32":
	# $03.0 @f64 = 4e+09
	.loc 1 51 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $02.0 @f64 = 4e+09
	movsd xmm8, QWORD PTR [rip + .Lfloat17]
	# $05.0 @f64 = 4e+09
	.loc 1 52 0
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# $06.0 @bool = lth @f64 4e+09, 4294967296
	movsd xmm10, QWORD PTR [rip + .Lfloat20]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat19]
	seta al
	# if $06.0 then L45 else L44
	test al, al
	jnz .LL45
	jmp .LL44
.LL44:
	# stop "The value doesn't fit into @u32"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 98
	jmp .Lstop
.LL45:
	# $07.0 @bool = gth @f64 4e+09, -1
	.loc 1 52 0
	movsd xmm10, QWORD PTR [rip + .Lfloat22]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat23]
	seta al
	# if $07.0 then L46 else L44
	test al, al
	jnz .LL46
	jmp .LL44
.LL46:
	# $08.0 @u32 = cast @f64 4e+09
	.loc 1 52 0
	cvttsd2si r10, QWORD PTR [rip + .Lfloat24]
	mov eax, r10d
	# $04.0 @u32 = $08.0
	# $09.0 @u32 = $04.0
	.loc 1 53 0
	# $10.0 @u32 = 4000000000
	mov ecx, 4000000000
	# $11.0 @bool = neq @u32 $09.0, 4000000000
	cmp eax, 4000000000
	setne al
	# if $11.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $14.0 @f32 = 4e+09
	.loc 1 55 0
	movss xmm8, DWORD PTR [rip + .Lfloat25]
	# $13.0 @f32 = 4e+09
	movss xmm8, DWORD PTR [rip + .Lfloat26]
	# $16.0 @f32 = 4e+09
	.loc 1 56 0
	movss xmm8, DWORD PTR [rip + .Lfloat27]
	# $17.0 @bool = lth @f32 4e+09, 4294967296
	movss xmm10, DWORD PTR [rip + .Lfloat29]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat28]
	seta al
	# if $17.0 then L51 else L50
	test al, al
	jnz .LL51
	jmp .LL50
.LL50:
	# stop "The value doesn't fit into @u32"
	.loc 1 56 0
	lea rsi, QWORD PTR [rip + .Ltext30]
	mov rdx, 98
	jmp .Lstop
.LL51:
	# $18.0 @bool = gth @f32 4e+09, -1
	.loc 1 56 0
	movss xmm10, DWORD PTR [rip + .Lfloat31]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat32]
	seta al
	# if $18.0 then L52 else L50
	test al, al
	jnz .LL52
	jmp .LL50
.LL52:
	# $19.0 @u32 = cast @f32 4e+09
	.loc 1 56 0
	cvttss2si r10, DWORD PTR [rip + .Lfloat33]
	mov eax, r10d
	# $15.0 @u32 = $19.0
	# $20.0 @u32 = $15.0
	.loc 1 57 0
	# $21.0 @u32 = 4000000000
	mov ecx, 4000000000
	# $22.0 @bool = neq @u32 $20.0, 4000000000
	cmp eax, 4000000000
	setne al
	# if $22.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $24.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# $25.0 @s32 = $01.2
	# ret $25.0
	ret
.LL53:
	# $23.0 @s32 = 10
	.loc 1 58 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL47:
	# $12.0 @s32 = 9
	.loc 1 54 0
	mov eax, 9
	# $01.3 @s32 = 9
	mov eax, 9
	# $01.2 @s32 = $01.3
	# goto L43
	jmp .LL43
.size "arkoi_float_to_u32", .-"arkoi_float_to_u32"

.global "arkoi_float_to_u64"
.type "arkoi_float_to_u64", @function
"arkoi_float_to_u64":
	# $03.0 @f64 = 5.75
	.loc 1 63 0
	movsd xmm8, QWORD PTR [rip + .Lfloat34]
	# $02.0 @f64 = 5.75
	movsd xmm8, QWORD PTR [rip + .Lfloat35]
	# $05.0 @f64 = 5.75
	.loc 1 64 0
	movsd xmm8, QWORD PTR [rip + .Lfloat36]
	# $06.0 @bool = lth @f64 5.75, 18446744073709551616
	movsd xmm10, QWORD PTR [rip + .Lfloat38]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat37]
	seta al
	# if $06.0 then L59 else L58
	test al, al
	jnz .LL59
	jmp .LL58
.LL58:
	# stop "The value doesn't fit into @u64"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext39]
	mov rdx, 98
	jmp .Lstop
.LL59:
	# $07.0 @bool = gth @f64 5.75, -1
	.loc 1 64 0
	movsd xmm10, QWORD PTR [rip + .Lfloat40]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat41]
	seta al
	# if $07.0 then L60 else L58
	test al, al
	jnz .LL60
	jmp .LL58
.LL60:
	# $08.0 @u64 = cast @f64 5.75
	.loc 1 64 0
	movsd xmm10, QWORD PTR [rip + .Lfloat42]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat43]
	jae .L10
	cvttsd2si r10, xmm10
	jmp .L11
.L10:
	subsd xmm10, QWORD PTR [rip + .Lfloat43]
	cvttsd2si r10, xmm10
	btc r10, 63
.L11:
	mov rax, r10
	# $04.0 @u64 = $08.0
	# $09.0 @u64 = $04.0
	.loc 1 65 0
	# $10.0 @u64 = 5
	mov rcx, 5
	# $11.0 @bool = neq @u64 $09.0, 5
	cmp rax, 5
	setne al
	# if $11.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# goto L63
	jmp .LL63
.LL63:
	# $14.0 @f64 = 9223372036854775808
	.loc 1 67 0
	movsd xmm8, QWORD PTR [rip + .Lfloat44]
	# $13.0 @f64 = 9223372036854775808
	movsd xmm8, QWORD PTR [rip + .Lfloat45]
	# $16.0 @f64 = 9223372036854775808
	.loc 1 68 0
	movsd xmm8, QWORD PTR [rip + .Lfloat46]
	# $17.0 @bool = lth @f64 9223372036854775808, 18446744073709551616
	movsd xmm10, QWORD PTR [rip + .Lfloat48]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat47]
	seta al
	# if $17.0 then L65 else L64
	test al, al
	jnz .LL65
	jmp .LL64
.LL64:
	# stop "The value doesn't fit into @u64"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext49]
	mov rdx, 98
	jmp .Lstop
.LL65:
	# $18.0 @bool = gth @f64 9223372036854775808, -1
	.loc 1 68 0
	movsd xmm10, QWORD PTR [rip + .Lfloat50]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat51]
	seta al
	# if $18.0 then L66 else L64
	test al, al
	jnz .LL66
	jmp .LL64
.LL66:
	# $19.0 @u64 = cast @f64 9223372036854775808
	.loc 1 68 0
	movsd xmm10, QWORD PTR [rip + .Lfloat52]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat53]
	jae .L12
	cvttsd2si r10, xmm10
	jmp .L13
.L12:
	subsd xmm10, QWORD PTR [rip + .Lfloat53]
	cvttsd2si r10, xmm10
	btc r10, 63
.L13:
	mov rax, r10
	# $15.0 @u64 = $19.0
	# $20.0 @u64 = $15.0
	.loc 1 69 0
	# $21.0 @u64 = 9223372036854775808
	mov rcx, 9223372036854775808
	# $22.0 @bool = neq @u64 $20.0, 9223372036854775808
	mov r11, 9223372036854775808
	cmp rax, r11
	setne al
	# if $22.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# goto L69
	jmp .LL69
.LL69:
	# $25.0 @f64 = 18446744073709549568
	.loc 1 71 0
	movsd xmm8, QWORD PTR [rip + .Lfloat54]
	# $24.0 @f64 = 18446744073709549568
	movsd xmm8, QWORD PTR [rip + .Lfloat55]
	# $27.0 @f64 = 18446744073709549568
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rip + .Lfloat56]
	# $28.0 @bool = lth @f64 18446744073709549568, 18446744073709551616
	movsd xmm10, QWORD PTR [rip + .Lfloat58]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat57]
	seta al
	# if $28.0 then L71 else L70
	test al, al
	jnz .LL71
	jmp .LL70
.LL70:
	# stop "The value doesn't fit into @u64"
	.loc 1 72 0
	lea rsi, QWORD PTR [rip + .Ltext59]
	mov rdx, 98
	jmp .Lstop
.LL71:
	# $29.0 @bool = gth @f64 18446744073709549568, -1
	.loc 1 72 0
	movsd xmm10, QWORD PTR [rip + .Lfloat60]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat61]
	seta al
	# if $29.0 then L72 else L70
	test al, al
	jnz .LL72
	jmp .LL70
.LL72:
	# $30.0 @u64 = cast @f64 18446744073709549568
	.loc 1 72 0
	movsd xmm10, QWORD PTR [rip + .Lfloat62]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat63]
	jae .L14
	cvttsd2si r10, xmm10
	jmp .L15
.L14:
	subsd xmm10, QWORD PTR [rip + .Lfloat63]
	cvttsd2si r10, xmm10
	btc r10, 63
.L15:
	mov rax, r10
	# $26.0 @u64 = $30.0
	# $31.0 @u64 = $26.0
	.loc 1 73 0
	mov rcx, rax
	# $32.0 @u64 = 18446744073709549568
	mov rax, 18446744073709549568
	# $33.0 @bool = neq @u64 $31.0, 18446744073709549568
	cmp rcx, 18446744073709549568
	setne al
	# if $33.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# goto L75
	jmp .LL75
.LL75:
	# $36.0 @f32 = 1.3835058e+19
	.loc 1 75 0
	movss xmm8, DWORD PTR [rip + .Lfloat64]
	# $35.0 @f32 = 1.3835058e+19
	movss xmm8, DWORD PTR [rip + .Lfloat65]
	# $38.0 @f32 = 1.3835058e+19
	.loc 1 76 0
	movss xmm8, DWORD PTR [rip + .Lfloat66]
	# $39.0 @bool = lth @f32 1.3835058e+19, 1.8446744e+19
	movss xmm10, DWORD PTR [rip + .Lfloat68]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat67]
	seta al
	# if $39.0 then L77 else L76
	test al, al
	jnz .LL77
	jmp .LL76
.LL76:
	# stop "The value doesn't fit into @u64"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext69]
	mov rdx, 98
	jmp .Lstop
.LL77:
	# $40.0 @bool = gth @f32 1.3835058e+19, -1
	.loc 1 76 0
	movss xmm10, DWORD PTR [rip + .Lfloat70]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat71]
	seta al
	# if $40.0 then L78 else L76
	test al, al
	jnz .LL78
	jmp .LL76
.LL78:
	# $41.0 @u64 = cast @f32 1.3835058e+19
	.loc 1 76 0
	movss xmm10, DWORD PTR [rip + .Lfloat72]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat73]
	jae .L16
	cvttss2si r10, xmm10
	jmp .L17
.L16:
	subss xmm10, DWORD PTR [rip + .Lfloat73]
	cvttss2si r10, xmm10
	btc r10, 63
.L17:
	mov rax, r10
	# $37.0 @u64 = $41.0
	# $42.0 @u64 = $37.0
	.loc 1 77 0
	# $43.0 @u64 = 13835058055282163712
	mov rcx, 13835058055282163712
	# $44.0 @bool = neq @u64 $42.0, 13835058055282163712
	mov r11, 13835058055282163712
	cmp rax, r11
	setne al
	# if $44.0 then L79 else L80
	test al, al
	jnz .LL79
	jmp .LL80
.LL80:
	# $46.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L57
	jmp .LL57
.LL57:
	# $47.0 @s32 = $01.4
	# ret $47.0
	ret
.LL79:
	# $45.0 @s32 = 14
	.loc 1 78 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L57
	jmp .LL57
.LL73:
	# $34.0 @s32 = 13
	.loc 1 74 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L57
	jmp .LL57
.LL67:
	# $23.0 @s32 = 12
	.loc 1 70 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L57
	jmp .LL57
.LL61:
	# $12.0 @s32 = 11
	.loc 1 66 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L57
	jmp .LL57
.size "arkoi_float_to_u64", .-"arkoi_float_to_u64"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	4e+09
	.Lfloat1: .double	4e+09
	.Lfloat2: .float	4e+09
	.Lfloat3: .float	4e+09
	.Lfloat4: .double	4294967295
	.Lfloat5: .double	4294967295
	.Lfloat6: .double	5
	.Lfloat7: .double	5
	.Lfloat8: .double	18446744073709551616
	.Lfloat9: .double	18446744073709551616
	.Lfloat10: .float	1.8446744e+19
	.Lfloat11: .float	1.8446744e+19
	.Lfloat12: .double	9223372036854777856
	.Lfloat13: .double	9223372036854777856
	.Lfloat14: .float	9.223373e+18
	.Lfloat15: .float	9.223373e+18
	.Lfloat16: .double	4e+09
	.Lfloat17: .double	4e+09
	.Lfloat18: .double	4e+09
	.Lfloat19: .double	4e+09
	.Lfloat20: .double	4294967296
	.Lfloat22: .double	4e+09
	.Lfloat23: .double	-1
	.Lfloat24: .double	4e+09
	.Lfloat25: .float	4e+09
	.Lfloat26: .float	4e+09
	.Lfloat27: .float	4e+09
	.Lfloat28: .float	4e+09
	.Lfloat29: .float	4294967296
	.Lfloat31: .float	4e+09
	.Lfloat32: .float	-1
	.Lfloat33: .float	4e+09
	.Lfloat34: .double	5.75
	.Lfloat35: .double	5.75
	.Lfloat36: .double	5.75
	.Lfloat37: .double	5.75
	.Lfloat38: .double	18446744073709551616
	.Lfloat40: .double	5.75
	.Lfloat41: .double	-1
	.Lfloat42: .double	5.75
	.Lfloat43: .double	9223372036854775808
	.Lfloat44: .double	9223372036854775808
	.Lfloat45: .double	9223372036854775808
	.Lfloat46: .double	9223372036854775808
	.Lfloat47: .double	9223372036854775808
	.Lfloat48: .double	18446744073709551616
	.Lfloat50: .double	9223372036854775808
	.Lfloat51: .double	-1
	.Lfloat52: .double	9223372036854775808
	.Lfloat53: .double	9223372036854775808
	.Lfloat54: .double	18446744073709549568
	.Lfloat55: .double	18446744073709549568
	.Lfloat56: .double	18446744073709549568
	.Lfloat57: .double	18446744073709549568
	.Lfloat58: .double	18446744073709551616
	.Lfloat60: .double	18446744073709549568
	.Lfloat61: .double	-1
	.Lfloat62: .double	18446744073709549568
	.Lfloat63: .double	9223372036854775808
	.Lfloat64: .float	1.3835058e+19
	.Lfloat65: .float	1.3835058e+19
	.Lfloat66: .float	1.3835058e+19
	.Lfloat67: .float	1.3835058e+19
	.Lfloat68: .float	1.8446744e+19
	.Lfloat70: .float	1.3835058e+19
	.Lfloat71: .float	-1
	.Lfloat72: .float	1.3835058e+19
	.Lfloat73: .float	9.223372e+18
.section .rodata
	.Ltext21: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:52:14: The value doesn't fit into @u32\012"
	.Ltext30: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:56:14: The value doesn't fit into @u32\012"
	.Ltext39: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:64:14: The value doesn't fit into @u64\012"
	.Ltext49: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:68:14: The value doesn't fit into @u64\012"
	.Ltext59: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:72:14: The value doesn't fit into @u64\012"
	.Ltext69: .string	"arkoi_language/e2e/programs/unsigned_float_conversions.ark:76:14: The value doesn't fit into @u64\012"
