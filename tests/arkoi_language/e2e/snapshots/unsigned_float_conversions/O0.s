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
	mov ecx, 4000000000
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
	setne cl
	setp r10b
	or cl, r10b
	# if $09.0 then L16 else L17
	test cl, cl
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $12.0 @u32 = $02.0
	.loc 1 18 0
	# $13.0 @f32 = cast @u32 $12.0
	mov r10d, eax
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
	mov rcx, 18446744073709551615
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
	# $21.0 @u64 = $11.0
	.loc 1 36 0
	mov rax, rcx
	# $22.0 @f32 = cast @u64 $21.0
	mov r10, rax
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
	# $06.0 @u32 = cast @f64 4e+09
	cvttsd2si r10, QWORD PTR [rip + .Lfloat19]
	mov eax, r10d
	# $04.0 @u32 = $06.0
	# $07.0 @u32 = $04.0
	.loc 1 53 0
	# $08.0 @u32 = 4000000000
	mov ecx, 4000000000
	# $09.0 @bool = neq @u32 $07.0, 4000000000
	cmp eax, 4000000000
	setne al
	# if $09.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $12.0 @f32 = 4e+09
	.loc 1 55 0
	movss xmm8, DWORD PTR [rip + .Lfloat20]
	# $11.0 @f32 = 4e+09
	movss xmm8, DWORD PTR [rip + .Lfloat21]
	# $14.0 @f32 = 4e+09
	.loc 1 56 0
	movss xmm8, DWORD PTR [rip + .Lfloat22]
	# $15.0 @u32 = cast @f32 4e+09
	cvttss2si r10, DWORD PTR [rip + .Lfloat23]
	mov eax, r10d
	# $13.0 @u32 = $15.0
	# $16.0 @u32 = $13.0
	.loc 1 57 0
	# $17.0 @u32 = 4000000000
	mov ecx, 4000000000
	# $18.0 @bool = neq @u32 $16.0, 4000000000
	cmp eax, 4000000000
	setne al
	# if $18.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $20.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# $21.0 @s32 = $01.2
	# ret $21.0
	ret
.LL47:
	# $19.0 @s32 = 10
	.loc 1 58 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL44:
	# $10.0 @s32 = 9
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
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $02.0 @f64 = 5.75
	movsd xmm8, QWORD PTR [rip + .Lfloat25]
	# $05.0 @f64 = 5.75
	.loc 1 64 0
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# $06.0 @u64 = cast @f64 5.75
	movsd xmm10, QWORD PTR [rip + .Lfloat27]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat28]
	jae .L10
	cvttsd2si r10, xmm10
	jmp .L11
.L10:
	subsd xmm10, QWORD PTR [rip + .Lfloat28]
	cvttsd2si r10, xmm10
	btc r10, 63
.L11:
	mov rax, r10
	# $04.0 @u64 = $06.0
	# $07.0 @u64 = $04.0
	.loc 1 65 0
	# $08.0 @u64 = 5
	mov rcx, 5
	# $09.0 @bool = neq @u64 $07.0, 5
	cmp rax, 5
	setne al
	# if $09.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# goto L54
	jmp .LL54
.LL54:
	# $12.0 @f64 = 9223372036854775808
	.loc 1 67 0
	movsd xmm8, QWORD PTR [rip + .Lfloat29]
	# $11.0 @f64 = 9223372036854775808
	movsd xmm8, QWORD PTR [rip + .Lfloat30]
	# $14.0 @f64 = 9223372036854775808
	.loc 1 68 0
	movsd xmm8, QWORD PTR [rip + .Lfloat31]
	# $15.0 @u64 = cast @f64 9223372036854775808
	movsd xmm10, QWORD PTR [rip + .Lfloat32]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat33]
	jae .L12
	cvttsd2si r10, xmm10
	jmp .L13
.L12:
	subsd xmm10, QWORD PTR [rip + .Lfloat33]
	cvttsd2si r10, xmm10
	btc r10, 63
.L13:
	mov rax, r10
	# $13.0 @u64 = $15.0
	# $16.0 @u64 = $13.0
	.loc 1 69 0
	# $17.0 @u64 = 9223372036854775808
	mov rcx, 9223372036854775808
	# $18.0 @bool = neq @u64 $16.0, 9223372036854775808
	mov r11, 9223372036854775808
	cmp rax, r11
	setne al
	# if $18.0 then L55 else L56
	test al, al
	jnz .LL55
	jmp .LL56
.LL56:
	# goto L57
	jmp .LL57
.LL57:
	# $21.0 @f64 = 18446744073709549568
	.loc 1 71 0
	movsd xmm8, QWORD PTR [rip + .Lfloat34]
	# $20.0 @f64 = 18446744073709549568
	movsd xmm8, QWORD PTR [rip + .Lfloat35]
	# $23.0 @f64 = 18446744073709549568
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rip + .Lfloat36]
	# $24.0 @u64 = cast @f64 18446744073709549568
	movsd xmm10, QWORD PTR [rip + .Lfloat37]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat38]
	jae .L14
	cvttsd2si r10, xmm10
	jmp .L15
.L14:
	subsd xmm10, QWORD PTR [rip + .Lfloat38]
	cvttsd2si r10, xmm10
	btc r10, 63
.L15:
	mov rax, r10
	# $22.0 @u64 = $24.0
	# $25.0 @u64 = $22.0
	.loc 1 73 0
	# $26.0 @u64 = 18446744073709549568
	mov rcx, 18446744073709549568
	# $27.0 @bool = neq @u64 $25.0, 18446744073709549568
	cmp rax, 18446744073709549568
	setne al
	# if $27.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# goto L60
	jmp .LL60
.LL60:
	# $30.0 @f32 = 1.3835058e+19
	.loc 1 75 0
	movss xmm8, DWORD PTR [rip + .Lfloat39]
	# $29.0 @f32 = 1.3835058e+19
	movss xmm8, DWORD PTR [rip + .Lfloat40]
	# $32.0 @f32 = 1.3835058e+19
	.loc 1 76 0
	movss xmm8, DWORD PTR [rip + .Lfloat41]
	# $33.0 @u64 = cast @f32 1.3835058e+19
	movss xmm10, DWORD PTR [rip + .Lfloat42]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat43]
	jae .L16
	cvttss2si r10, xmm10
	jmp .L17
.L16:
	subss xmm10, DWORD PTR [rip + .Lfloat43]
	cvttss2si r10, xmm10
	btc r10, 63
.L17:
	mov rax, r10
	# $31.0 @u64 = $33.0
	# $34.0 @u64 = $31.0
	.loc 1 77 0
	mov rcx, rax
	# $35.0 @u64 = 13835058055282163712
	mov rax, 13835058055282163712
	# $36.0 @bool = neq @u64 $34.0, 13835058055282163712
	mov r11, 13835058055282163712
	cmp rcx, r11
	setne al
	# if $36.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $38.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L51
	jmp .LL51
.LL51:
	# $39.0 @s32 = $01.4
	# ret $39.0
	ret
.LL61:
	# $37.0 @s32 = 14
	.loc 1 78 0
	mov eax, 14
	# $01.1 @s32 = 14
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L51
	jmp .LL51
.LL58:
	# $28.0 @s32 = 13
	.loc 1 74 0
	mov eax, 13
	# $01.2 @s32 = 13
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L51
	jmp .LL51
.LL55:
	# $19.0 @s32 = 12
	.loc 1 70 0
	mov eax, 12
	# $01.3 @s32 = 12
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L51
	jmp .LL51
.LL52:
	# $10.0 @s32 = 11
	.loc 1 66 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L51
	jmp .LL51
.size "arkoi_float_to_u64", .-"arkoi_float_to_u64"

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
	.Lfloat20: .float	4e+09
	.Lfloat21: .float	4e+09
	.Lfloat22: .float	4e+09
	.Lfloat23: .float	4e+09
	.Lfloat24: .double	5.75
	.Lfloat25: .double	5.75
	.Lfloat26: .double	5.75
	.Lfloat27: .double	5.75
	.Lfloat28: .double	9223372036854775808
	.Lfloat29: .double	9223372036854775808
	.Lfloat30: .double	9223372036854775808
	.Lfloat31: .double	9223372036854775808
	.Lfloat32: .double	9223372036854775808
	.Lfloat33: .double	9223372036854775808
	.Lfloat34: .double	18446744073709549568
	.Lfloat35: .double	18446744073709549568
	.Lfloat36: .double	18446744073709549568
	.Lfloat37: .double	18446744073709549568
	.Lfloat38: .double	9223372036854775808
	.Lfloat39: .float	1.3835058e+19
	.Lfloat40: .float	1.3835058e+19
	.Lfloat41: .float	1.3835058e+19
	.Lfloat42: .float	1.3835058e+19
	.Lfloat43: .float	9.223372e+18
