.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/floats_across_calls.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @f64 = call[arkoi] constant, 0
	.loc 1 2 0
	call "arkoi_constant"
	movsd xmm8, xmm0
	# $03.0 @f64 = 7
	.loc 1 2 0
	movsd xmm9, QWORD PTR [rip + .Lfloat0]
	# $04.0 @bool = neq @f64 $02.0, 7
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @f64 = 3
	.loc 1 4 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $07.0 @f64 = 8
	movsd xmm8, QWORD PTR [rip + .Lfloat3]
	# arg @f64 3
	# arg @f64 8
	# $10.0 @f64 = call[arkoi] parameter, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat4]
	movsd xmm1, QWORD PTR [rip + .Lfloat5]
	call "arkoi_parameter"
	movsd xmm8, xmm0
	# $11.0 @f64 = 10
	.loc 1 4 0
	movsd xmm9, QWORD PTR [rip + .Lfloat6]
	# $12.0 @bool = neq @f64 $10.0, 10
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	setne al
	setp r10b
	or al, r10b
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $14.0 @f32 = 1.5
	.loc 1 6 0
	movss xmm8, DWORD PTR [rip + .Lfloat8]
	# $15.0 @f32 = 2.5
	movss xmm8, DWORD PTR [rip + .Lfloat9]
	# arg @f32 1.5
	# arg @f32 2.5
	# $18.0 @f32 = call[arkoi] single_precision, 2
	movss xmm0, DWORD PTR [rip + .Lfloat10]
	movss xmm1, DWORD PTR [rip + .Lfloat11]
	call "arkoi_single_precision"
	movss xmm8, xmm0
	# $19.0 @f32 = 8
	.loc 1 6 0
	movss xmm9, DWORD PTR [rip + .Lfloat12]
	# $20.0 @bool = neq @f32 $18.0, 8
	ucomiss xmm8, DWORD PTR [rip + .Lfloat13]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $22.0 @f64 = 1
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# arg @f64 1
	# $24.0 @f64 = call[arkoi] call_results, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat15]
	call "arkoi_call_results"
	movsd xmm9, xmm0
	# $25.0 @f64 = 55
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $26.0 @bool = neq @f64 $24.0, 55
	ucomisd xmm9, QWORD PTR [rip + .Lfloat17]
	setne al
	setp r10b
	or al, r10b
	# if $26.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $28.0 @f64 = 2
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# arg @f64 2
	# $30.0 @f64 = call[arkoi] nested, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat19]
	call "arkoi_nested"
	movsd xmm9, xmm0
	# $31.0 @f64 = 17
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# $32.0 @bool = neq @f64 $30.0, 17
	ucomisd xmm9, QWORD PTR [rip + .Lfloat21]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $34.0 @s32 = 4
	.loc 1 12 0
	mov eax, 4
	# arg @s32 4
	# $36.0 @f64 = call[arkoi] in_loop, 1
	mov edi, 4
	call "arkoi_in_loop"
	movsd xmm8, xmm0
	# $37.0 @f64 = 14
	.loc 1 12 0
	movsd xmm9, QWORD PTR [rip + .Lfloat22]
	# $38.0 @bool = neq @f64 $36.0, 14
	ucomisd xmm8, QWORD PTR [rip + .Lfloat23]
	setne al
	setp r10b
	or al, r10b
	# if $38.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $40.0 @f64 = 5
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# arg @f64 5
	# $42.0 @f64 = call[arkoi] factorial, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat25]
	call "arkoi_factorial"
	movsd xmm8, xmm0
	# $43.0 @f64 = 120
	.loc 1 14 0
	movsd xmm9, QWORD PTR [rip + .Lfloat26]
	# $44.0 @bool = neq @f64 $42.0, 120
	ucomisd xmm8, QWORD PTR [rip + .Lfloat27]
	setne al
	setp r10b
	or al, r10b
	# if $44.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $46.0 @s32 = 3
	.loc 1 16 0
	mov eax, 3
	# $47.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat28]
	# arg @s32 3
	# arg @f64 0.5
	# $50.0 @f64 = call[arkoi] mixed, 2
	mov edi, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat29]
	call "arkoi_mixed"
	movsd xmm9, xmm0
	# $51.0 @f64 = 11
	.loc 1 16 0
	movsd xmm8, QWORD PTR [rip + .Lfloat30]
	# $52.0 @bool = neq @f64 $50.0, 11
	ucomisd xmm9, QWORD PTR [rip + .Lfloat31]
	setne al
	setp r10b
	or al, r10b
	# if $52.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $54.0 @f64 = 1
	.loc 1 18 0
	movsd xmm8, QWORD PTR [rip + .Lfloat32]
	# $55.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat33]
	# arg @f64 1
	# arg @f64 2
	# $58.0 @s32 = call[arkoi] compared, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat34]
	movsd xmm1, QWORD PTR [rip + .Lfloat35]
	call "arkoi_compared"
	# $59.0 @s32 = 1
	.loc 1 18 0
	mov ecx, 1
	# $60.0 @bool = neq @s32 $58.0, 1
	cmp eax, 1
	setne al
	# if $60.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $62.0 @f64 = 2.75
	.loc 1 20 0
	movsd xmm8, QWORD PTR [rip + .Lfloat36]
	# arg @f64 2.75
	# $64.0 @s32 = call[arkoi] converted, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat37]
	call "arkoi_converted"
	# $65.0 @s32 = 5
	.loc 1 20 0
	mov ecx, 5
	# $66.0 @bool = neq @s32 $64.0, 5
	cmp eax, 5
	setne al
	# if $66.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $68.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $69.0 @s32 = $01.10
	# ret $69.0
	leave
	ret
.LL29:
	# $67.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $61.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.2 @s32 = 9
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $53.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.3 @s32 = 8
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $45.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $39.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.5 @s32 = 6
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $33.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.6 @s32 = 5
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $27.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.7 @s32 = 4
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $21.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.8 @s32 = 3
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.9 @s32 = 2
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.11 @s32 = 1
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_constant"
.type "arkoi_constant", @function
"arkoi_constant":
	enter 0, 0
	# $03.0 @f64 = 3
	.loc 1 26 0
	movsd xmm8, QWORD PTR [rip + .Lfloat38]
	# $02.0 @f64 = 3
	movsd xmm8, QWORD PTR [rip + .Lfloat39]
	# $05.0 @f64 = 8
	.loc 1 27 0
	movsd xmm8, QWORD PTR [rip + .Lfloat40]
	# arg @f64 8
	# $07.0 @f64 = call[arkoi] half, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat41]
	call "arkoi_half"
	movsd xmm8, xmm0
	# $04.0 @f64 = $07.0
	.loc 1 27 0
	# $08.0 @f64 = 3
	.loc 1 28 0
	movsd xmm9, QWORD PTR [rip + .Lfloat42]
	# $09.0 @f64 = $04.0
	# $10.0 @f64 = add @f64 3, $09.0
	movsd xmm10, QWORD PTR [rip + .Lfloat43]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $10.0
	# $11.0 @f64 = $01.0
	# ret $11.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_constant", .-"arkoi_constant"

.global "arkoi_parameter"
.type "arkoi_parameter", @function
"arkoi_parameter":
	enter 16, 0
	# $02.0 @f64 = $a.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $05.0 @f64 = $03.0
	.loc 1 31 0
	# arg @f64 $05.0
	# $07.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $04.0 @f64 = $07.0
	.loc 1 31 0
	# $08.0 @f64 = $02.0
	.loc 1 32 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $09.0 @f64 = $04.0
	# $10.0 @f64 = add @f64 $08.0, $09.0
	addsd xmm9, xmm8
	# $11.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $12.0 @f64 = add @f64 $10.0, $11.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $12.0
	# $13.0 @f64 = $01.0
	# ret $13.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_parameter", .-"arkoi_parameter"

.global "arkoi_single_precision"
.type "arkoi_single_precision", @function
"arkoi_single_precision":
	enter 16, 0
	# $02.0 @f32 = $a.0
	movss DWORD PTR [rbp - 4], xmm0
	# $03.0 @f32 = $b.0
	movss DWORD PTR [rbp - 8], xmm1
	# $05.0 @f32 = $02.0
	.loc 1 35 0
	movss xmm8, DWORD PTR [rbp - 4]
	# arg @f32 $05.0
	# $07.0 @f32 = call[arkoi] identity_f32, 1
	movss xmm0, xmm8
	call "arkoi_identity_f32"
	movss xmm8, xmm0
	# $04.0 @f32 = $07.0
	.loc 1 35 0
	movss DWORD PTR [rbp - 12], xmm8
	# $09.0 @f32 = $03.0
	.loc 1 36 0
	movss xmm8, DWORD PTR [rbp - 8]
	# arg @f32 $09.0
	# $11.0 @f32 = call[arkoi] identity_f32, 1
	movss xmm0, xmm8
	call "arkoi_identity_f32"
	movss xmm8, xmm0
	# $08.0 @f32 = $11.0
	.loc 1 36 0
	movss xmm12, xmm8
	# $12.0 @f32 = $02.0
	.loc 1 37 0
	movss xmm9, DWORD PTR [rbp - 4]
	# $13.0 @f32 = $03.0
	movss xmm8, DWORD PTR [rbp - 8]
	# $14.0 @f32 = add @f32 $12.0, $13.0
	addss xmm9, xmm8
	# $15.0 @f32 = $04.0
	movss xmm8, DWORD PTR [rbp - 12]
	# $16.0 @f32 = add @f32 $14.0, $15.0
	movss xmm10, xmm9
	addss xmm10, xmm8
	movss xmm8, xmm10
	# $17.0 @f32 = $08.0
	movss xmm9, xmm12
	# $18.0 @f32 = add @f32 $16.0, $17.0
	addss xmm8, xmm9
	# $01.0 @f32 = $18.0
	# $19.0 @f32 = $01.0
	# ret $19.0
	movss xmm0, xmm8
	leave
	ret
.size "arkoi_single_precision", .-"arkoi_single_precision"

.global "arkoi_call_results"
.type "arkoi_call_results", @function
"arkoi_call_results":
	enter 80, 0
	# $02.0 @f64 = $p.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $04.0 @f64 = $02.0
	.loc 1 40 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $04.0
	# $06.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $03.0 @f64 = $06.0
	.loc 1 40 0
	movsd QWORD PTR [rbp - 16], xmm8
	# $08.0 @f64 = $02.0
	.loc 1 41 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $09.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat44]
	# $10.0 @f64 = add @f64 $08.0, 1
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat45]
	movsd xmm8, xmm10
	# arg @f64 $10.0
	# $12.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $07.0 @f64 = $12.0
	.loc 1 41 0
	movsd QWORD PTR [rbp - 24], xmm8
	# $14.0 @f64 = $02.0
	.loc 1 42 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $15.0 @f64 = 2
	movsd xmm9, QWORD PTR [rip + .Lfloat46]
	# $16.0 @f64 = add @f64 $14.0, 2
	addsd xmm8, QWORD PTR [rip + .Lfloat47]
	# arg @f64 $16.0
	# $18.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $13.0 @f64 = $18.0
	.loc 1 42 0
	movsd QWORD PTR [rbp - 32], xmm8
	# $20.0 @f64 = $02.0
	.loc 1 43 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $21.0 @f64 = 3
	movsd xmm8, QWORD PTR [rip + .Lfloat48]
	# $22.0 @f64 = add @f64 $20.0, 3
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat49]
	movsd xmm8, xmm10
	# arg @f64 $22.0
	# $24.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $19.0 @f64 = $24.0
	.loc 1 43 0
	movsd QWORD PTR [rbp - 40], xmm8
	# $26.0 @f64 = $02.0
	.loc 1 44 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $27.0 @f64 = 4
	movsd xmm9, QWORD PTR [rip + .Lfloat50]
	# $28.0 @f64 = add @f64 $26.0, 4
	addsd xmm8, QWORD PTR [rip + .Lfloat51]
	# arg @f64 $28.0
	# $30.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $25.0 @f64 = $30.0
	.loc 1 44 0
	movsd QWORD PTR [rbp - 48], xmm8
	# $32.0 @f64 = $02.0
	.loc 1 45 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $33.0 @f64 = 5
	movsd xmm8, QWORD PTR [rip + .Lfloat52]
	# $34.0 @f64 = add @f64 $32.0, 5
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat53]
	movsd xmm8, xmm10
	# arg @f64 $34.0
	# $36.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $31.0 @f64 = $36.0
	.loc 1 45 0
	movsd QWORD PTR [rbp - 56], xmm8
	# $38.0 @f64 = $02.0
	.loc 1 46 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $39.0 @f64 = 6
	movsd xmm8, QWORD PTR [rip + .Lfloat54]
	# $40.0 @f64 = add @f64 $38.0, 6
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat55]
	movsd xmm8, xmm10
	# arg @f64 $40.0
	# $42.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $37.0 @f64 = $42.0
	.loc 1 46 0
	movsd QWORD PTR [rbp - 64], xmm8
	# $44.0 @f64 = $02.0
	.loc 1 47 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $45.0 @f64 = 7
	movsd xmm9, QWORD PTR [rip + .Lfloat56]
	# $46.0 @f64 = add @f64 $44.0, 7
	addsd xmm8, QWORD PTR [rip + .Lfloat57]
	# arg @f64 $46.0
	# $48.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $43.0 @f64 = $48.0
	.loc 1 47 0
	movsd QWORD PTR [rbp - 72], xmm8
	# $50.0 @f64 = $02.0
	.loc 1 48 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $51.0 @f64 = 8
	movsd xmm8, QWORD PTR [rip + .Lfloat58]
	# $52.0 @f64 = add @f64 $50.0, 8
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat59]
	movsd xmm8, xmm10
	# arg @f64 $52.0
	# $54.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $49.0 @f64 = $54.0
	.loc 1 48 0
	movsd QWORD PTR [rbp - 80], xmm8
	# $56.0 @f64 = $02.0
	.loc 1 49 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $57.0 @f64 = 9
	movsd xmm9, QWORD PTR [rip + .Lfloat60]
	# $58.0 @f64 = add @f64 $56.0, 9
	addsd xmm8, QWORD PTR [rip + .Lfloat61]
	# arg @f64 $58.0
	# $60.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $55.0 @f64 = $60.0
	.loc 1 49 0
	movsd xmm12, xmm8
	# $61.0 @f64 = $03.0
	.loc 1 50 0
	movsd xmm9, QWORD PTR [rbp - 16]
	# $62.0 @f64 = $07.0
	movsd xmm8, QWORD PTR [rbp - 24]
	# $63.0 @f64 = add @f64 $61.0, $62.0
	addsd xmm9, xmm8
	# $64.0 @f64 = $13.0
	movsd xmm8, QWORD PTR [rbp - 32]
	# $65.0 @f64 = add @f64 $63.0, $64.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $66.0 @f64 = $19.0
	movsd xmm9, QWORD PTR [rbp - 40]
	# $67.0 @f64 = add @f64 $65.0, $66.0
	movsd xmm10, xmm8
	addsd xmm10, xmm9
	movsd xmm9, xmm10
	# $68.0 @f64 = $25.0
	movsd xmm8, QWORD PTR [rbp - 48]
	# $69.0 @f64 = add @f64 $67.0, $68.0
	addsd xmm9, xmm8
	# $70.0 @f64 = $31.0
	movsd xmm8, QWORD PTR [rbp - 56]
	# $71.0 @f64 = add @f64 $69.0, $70.0
	addsd xmm9, xmm8
	# $72.0 @f64 = $37.0
	movsd xmm8, QWORD PTR [rbp - 64]
	# $73.0 @f64 = add @f64 $71.0, $72.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $74.0 @f64 = $43.0
	movsd xmm9, QWORD PTR [rbp - 72]
	# $75.0 @f64 = add @f64 $73.0, $74.0
	addsd xmm8, xmm9
	# $76.0 @f64 = $49.0
	movsd xmm9, QWORD PTR [rbp - 80]
	# $77.0 @f64 = add @f64 $75.0, $76.0
	addsd xmm8, xmm9
	# $78.0 @f64 = $55.0
	movsd xmm9, xmm12
	# $79.0 @f64 = add @f64 $77.0, $78.0
	addsd xmm8, xmm9
	# $01.0 @f64 = $79.0
	# $80.0 @f64 = $01.0
	# ret $80.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_call_results", .-"arkoi_call_results"

.global "arkoi_nested"
.type "arkoi_nested", @function
"arkoi_nested":
	enter 64, 0
	# $02.0 @f64 = $a.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $03.0 @f64 = $02.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 8]
	movsd QWORD PTR [rbp - 16], xmm10
	# $04.0 @f64 = $02.0
	movsd xmm10, QWORD PTR [rbp - 8]
	movsd QWORD PTR [rbp - 24], xmm10
	# $05.0 @f64 = $02.0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $06.0 @f64 = 8
	movsd xmm8, QWORD PTR [rip + .Lfloat62]
	# $07.0 @f64 = mul @f64 $05.0, 8
	movsd xmm10, xmm9
	mulsd xmm10, QWORD PTR [rip + .Lfloat63]
	movsd xmm8, xmm10
	# arg @f64 $07.0
	# $09.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $10.0 @f64 = $02.0
	.loc 1 53 0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $11.0 @f64 = mul @f64 $09.0, $10.0
	mulsd xmm8, xmm9
	# $12.0 @f64 = add @f64 $04.0, $11.0
	movsd xmm10, QWORD PTR [rbp - 24]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 32], xmm10
	# $13.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $13.0
	# $15.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $16.0 @f64 = add @f64 $12.0, $15.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 32]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# arg @f64 $16.0
	# $18.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $19.0 @f64 = add @f64 $03.0, $18.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 16]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 40], xmm10
	# $20.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $20.0
	# $22.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $23.0 @f64 = add @f64 $19.0, $22.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 40]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 48], xmm10
	# $24.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $24.0
	# $26.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm9, xmm0
	# $27.0 @f64 = 0
	.loc 1 53 0
	movsd xmm8, QWORD PTR [rip + .Lfloat64]
	# $28.0 @f64 = mul @f64 $26.0, 0
	movsd xmm10, xmm9
	mulsd xmm10, QWORD PTR [rip + .Lfloat65]
	movsd xmm8, xmm10
	# $29.0 @f64 = sub @f64 $23.0, $28.0
	movsd xmm10, QWORD PTR [rbp - 48]
	subsd xmm10, xmm8
	movsd QWORD PTR [rbp - 56], xmm10
	# $30.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $31.0 @f64 = 2
	movsd xmm9, QWORD PTR [rip + .Lfloat66]
	# $32.0 @f64 = mul @f64 $30.0, 2
	mulsd xmm8, QWORD PTR [rip + .Lfloat67]
	# arg @f64 $32.0
	# $34.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $35.0 @f64 = add @f64 $29.0, $34.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 56]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 64], xmm10
	# $36.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $36.0
	# $38.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $39.0 @f64 = add @f64 $35.0, $38.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 64]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $39.0
	# $40.0 @f64 = $01.0
	# ret $40.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_nested", .-"arkoi_nested"

.global "arkoi_in_loop"
.type "arkoi_in_loop", @function
"arkoi_in_loop":
	enter 32, 0
	push rbx
	push r12
	# $02.0 @s32 = $count.0
	mov ebx, edi
	# $04.0 @f64 = 0
	.loc 1 56 0
	movsd xmm8, QWORD PTR [rip + .Lfloat68]
	# $03.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat69]
	# $06.0 @f64 = 0.5
	.loc 1 57 0
	movsd xmm9, QWORD PTR [rip + .Lfloat70]
	# $05.0 @f64 = 0.5
	movsd xmm9, QWORD PTR [rip + .Lfloat71]
	# $08.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $07.0 @s32 = 0
	mov eax, 0
	# $07.1 @s32 = $07.0
	mov r12d, eax
	# $05.1 @f64 = $05.0
	# $03.1 @f64 = $03.0
	# goto L44
	jmp .LL44
.LL44:
	# $09.0 @s32 = $07.1
	.loc 1 59 0
	mov eax, r12d
	# $10.0 @s32 = $02.0
	mov ecx, ebx
	# $11.0 @bool = lth @s32 $09.0, $10.0
	cmp eax, ecx
	setl al
	# if $11.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# $32.0 @f64 = $03.1
	.loc 1 63 0
	# $01.0 @f64 = $32.0
	# $33.0 @f64 = $01.0
	# ret $33.0
	movsd xmm0, xmm8
	pop r12
	pop rbx
	leave
	ret
.LL45:
	# $12.0 @f64 = $05.1
	.loc 1 60 0
	# $13.0 @f64 = 0.5
	movsd xmm12, QWORD PTR [rip + .Lfloat72]
	# $14.0 @f64 = add @f64 $12.0, 0.5
	addsd xmm9, QWORD PTR [rip + .Lfloat73]
	# $05.2 @f64 = $14.0
	movsd QWORD PTR [rbp - 8], xmm9
	# $15.0 @f64 = $03.1
	.loc 1 61 0
	movsd QWORD PTR [rbp - 16], xmm8
	# $16.0 @f64 = $05.2
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $16.0
	# $18.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $19.0 @f64 = add @f64 $15.0, $18.0
	.loc 1 61 0
	movsd xmm10, QWORD PTR [rbp - 16]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $20.0 @f64 = $05.2
	movsd xmm9, QWORD PTR [rbp - 8]
	# $21.0 @f64 = 0.5
	movsd xmm12, QWORD PTR [rip + .Lfloat74]
	# $22.0 @f64 = mul @f64 $20.0, 0.5
	mulsd xmm9, QWORD PTR [rip + .Lfloat75]
	# $23.0 @f64 = add @f64 $19.0, $22.0
	movsd xmm10, xmm8
	addsd xmm10, xmm9
	movsd QWORD PTR [rbp - 24], xmm10
	# $24.0 @f64 = $05.2
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $24.0
	# $26.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $27.0 @f64 = add @f64 $23.0, $26.0
	.loc 1 61 0
	movsd xmm10, QWORD PTR [rbp - 24]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $03.2 @f64 = $27.0
	# $28.0 @s32 = $07.1
	.loc 1 62 0
	mov eax, r12d
	# $29.0 @s32 = 1
	mov ecx, 1
	# $30.0 @s32 = add @s32 $28.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $31.0 @bool = status overflow $30.0
	seto al
	# if $31.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $07.2 @s32 = $30.0
	.loc 1 62 0
	mov eax, ecx
	# $07.1 @s32 = $07.2
	mov r12d, eax
	# $05.1 @f64 = $05.2
	movsd xmm9, QWORD PTR [rbp - 8]
	# $03.1 @f64 = $03.2
	# goto L44
	jmp .LL44
.LL47:
	# stop "The sum doesn't fit into @s32"
	.loc 1 62 0
	lea rsi, QWORD PTR [rip + .Ltext76]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_in_loop", .-"arkoi_in_loop"

.global "arkoi_factorial"
.type "arkoi_factorial", @function
"arkoi_factorial":
	enter 16, 0
	# $02.0 @f64 = $n.0
	movsd xmm12, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 66 0
	movsd xmm9, xmm12
	# $04.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat77]
	# $05.0 @bool = loe @f64 $03.0, 1
	movsd xmm10, QWORD PTR [rip + .Lfloat78]
	ucomisd xmm10, xmm9
	setae al
	# if $05.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# $07.0 @f64 = $02.0
	.loc 1 68 0
	movsd QWORD PTR [rbp - 8], xmm12
	# $08.0 @f64 = $02.0
	movsd xmm9, xmm12
	# $09.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat79]
	# $10.0 @f64 = sub @f64 $08.0, 1
	movsd xmm10, xmm9
	subsd xmm10, QWORD PTR [rip + .Lfloat80]
	movsd xmm8, xmm10
	# arg @f64 $10.0
	# $12.0 @f64 = call[arkoi] factorial, 1
	movsd xmm0, xmm8
	call "arkoi_factorial"
	movsd xmm8, xmm0
	# $13.0 @f64 = mul @f64 $07.0, $12.0
	.loc 1 68 0
	movsd xmm10, QWORD PTR [rbp - 8]
	mulsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $13.0
	# $01.1 @f64 = $01.0
	# goto L50
	jmp .LL50
.LL50:
	# $14.0 @f64 = $01.1
	# ret $14.0
	movsd xmm0, xmm8
	leave
	ret
.LL51:
	# $06.0 @f64 = 1
	.loc 1 67 0
	movsd xmm8, QWORD PTR [rip + .Lfloat81]
	# $01.2 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat82]
	# $01.1 @f64 = $01.2
	# goto L50
	jmp .LL50
.size "arkoi_factorial", .-"arkoi_factorial"

.global "arkoi_mixed"
.type "arkoi_mixed", @function
"arkoi_mixed":
	enter 32, 0
	push rbx
	push r12
	# $02.0 @s32 = $a.0
	mov ebx, edi
	# $03.0 @f64 = $b.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $05.0 @s32 = $02.0
	.loc 1 71 0
	mov eax, ebx
	# arg @s32 $05.0
	# $07.0 @s32 = call[arkoi] identity_s32, 1
	mov edi, eax
	call "arkoi_identity_s32"
	# $04.0 @s32 = $07.0
	.loc 1 71 0
	mov r12d, eax
	# $09.0 @f64 = $03.0
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $09.0
	# $11.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $08.0 @f64 = $11.0
	.loc 1 72 0
	movsd QWORD PTR [rbp - 16], xmm8
	# $13.0 @s32 = $04.0
	.loc 1 73 0
	mov eax, r12d
	# arg @s32 $13.0
	# $15.0 @s32 = call[arkoi] identity_s32, 1
	mov edi, eax
	call "arkoi_identity_s32"
	# $16.0 @f64 = cast @s32 $15.0
	.loc 1 73 0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $12.0 @f64 = $16.0
	movsd xmm9, xmm8
	# $17.0 @f64 = $03.0
	.loc 1 74 0
	movsd xmm12, QWORD PTR [rbp - 8]
	# $18.0 @f64 = $08.0
	movsd xmm8, QWORD PTR [rbp - 16]
	# $19.0 @f64 = add @f64 $17.0, $18.0
	addsd xmm12, xmm8
	# $20.0 @f64 = $12.0
	movsd xmm8, xmm9
	# $21.0 @f64 = add @f64 $19.0, $20.0
	movsd xmm10, xmm12
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $22.0 @s32 = $02.0
	mov eax, ebx
	# $23.0 @f64 = cast @s32 $22.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $24.0 @f64 = add @f64 $21.0, $23.0
	movsd xmm10, xmm8
	addsd xmm10, xmm9
	movsd QWORD PTR [rbp - 24], xmm10
	# $25.0 @f64 = $08.0
	movsd xmm8, QWORD PTR [rbp - 16]
	# arg @f64 $25.0
	# $27.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $28.0 @f64 = 2
	.loc 1 74 0
	movsd xmm9, QWORD PTR [rip + .Lfloat83]
	# $29.0 @f64 = mul @f64 $27.0, 2
	mulsd xmm8, QWORD PTR [rip + .Lfloat84]
	# $30.0 @f64 = add @f64 $24.0, $29.0
	movsd xmm10, QWORD PTR [rbp - 24]
	addsd xmm10, xmm8
	movsd xmm9, xmm10
	# $31.0 @s32 = $02.0
	mov eax, ebx
	# $32.0 @f64 = cast @s32 $31.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $33.0 @f64 = add @f64 $30.0, $32.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $33.0
	# $34.0 @f64 = $01.0
	# ret $34.0
	movsd xmm0, xmm8
	pop r12
	pop rbx
	leave
	ret
.size "arkoi_mixed", .-"arkoi_mixed"

.global "arkoi_compared"
.type "arkoi_compared", @function
"arkoi_compared":
	enter 32, 0
	# $02.0 @f64 = $a.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $03.0 @f64 = $b.0
	movsd QWORD PTR [rbp - 16], xmm1
	# $05.0 @f64 = $02.0
	.loc 1 77 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $05.0
	# $07.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $04.0 @f64 = $07.0
	.loc 1 77 0
	movsd QWORD PTR [rbp - 24], xmm8
	# $09.0 @f64 = $03.0
	.loc 1 78 0
	movsd xmm8, QWORD PTR [rbp - 16]
	# arg @f64 $09.0
	# $11.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $08.0 @f64 = $11.0
	.loc 1 78 0
	movsd QWORD PTR [rbp - 32], xmm8
	# $13.0 @f64 = 0
	.loc 1 79 0
	movsd xmm8, QWORD PTR [rip + .Lfloat85]
	# arg @f64 0
	# $15.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat86]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $12.0 @f64 = $15.0
	.loc 1 79 0
	movsd xmm12, xmm8
	# $16.0 @f64 = $02.0
	.loc 1 80 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $17.0 @f64 = $04.0
	movsd xmm9, QWORD PTR [rbp - 24]
	# $18.0 @bool = neq @f64 $16.0, $17.0
	ucomisd xmm8, xmm9
	setne al
	setp r10b
	or al, r10b
	# if $18.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# goto L60
	jmp .LL60
.LL60:
	# $20.0 @f64 = $03.0
	.loc 1 82 0
	movsd xmm8, QWORD PTR [rbp - 16]
	# $21.0 @f64 = $02.0
	movsd xmm9, QWORD PTR [rbp - 8]
	# $22.0 @bool = loe @f64 $20.0, $21.0
	ucomisd xmm9, xmm8
	setae al
	# if $22.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# goto L63
	jmp .LL63
.LL63:
	# $24.0 @f64 = $08.0
	.loc 1 84 0
	movsd xmm8, QWORD PTR [rbp - 32]
	# $25.0 @f64 = $03.0
	movsd xmm9, QWORD PTR [rbp - 16]
	# $26.0 @bool = gth @f64 $24.0, $25.0
	ucomisd xmm8, xmm9
	seta al
	# if $26.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $28.0 @f64 = $04.0
	.loc 1 86 0
	movsd xmm9, QWORD PTR [rbp - 24]
	# $29.0 @f64 = $08.0
	movsd xmm8, QWORD PTR [rbp - 32]
	# $30.0 @bool = goe @f64 $28.0, $29.0
	ucomisd xmm9, xmm8
	setae al
	# if $30.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# goto L69
	jmp .LL69
.LL69:
	# $32.0 @f64 = $12.0
	.loc 1 88 0
	movsd xmm9, xmm12
	# $33.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $34.0 @bool = equ @f64 $32.0, $33.0
	ucomisd xmm9, xmm8
	sete al
	setnp r10b
	and al, r10b
	# if $34.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# $36.0 @s32 = 1
	.loc 1 90 0
	mov eax, 1
	# $01.0 @s32 = 1
	mov eax, 1
	# $01.5 @s32 = $01.0
	# goto L57
	jmp .LL57
.LL57:
	# $37.0 @s32 = $01.5
	# ret $37.0
	leave
	ret
.LL70:
	# $35.0 @s32 = 6
	.loc 1 89 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.5 @s32 = $01.1
	# goto L57
	jmp .LL57
.LL67:
	# $31.0 @s32 = 5
	.loc 1 87 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.2
	# goto L57
	jmp .LL57
.LL64:
	# $27.0 @s32 = 4
	.loc 1 85 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.3
	# goto L57
	jmp .LL57
.LL61:
	# $23.0 @s32 = 3
	.loc 1 83 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.5 @s32 = $01.4
	# goto L57
	jmp .LL57
.LL58:
	# $19.0 @s32 = 2
	.loc 1 81 0
	mov eax, 2
	# $01.6 @s32 = 2
	mov eax, 2
	# $01.5 @s32 = $01.6
	# goto L57
	jmp .LL57
.size "arkoi_compared", .-"arkoi_compared"

.global "arkoi_converted"
.type "arkoi_converted", @function
"arkoi_converted":
	enter 16, 0
	push rbx
	push r12
	# $02.0 @f64 = $a.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $04.0 @f64 = $02.0
	.loc 1 93 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $05.0 @bool = goe @f64 $04.0, 3.4028235677973366e+38
	ucomisd xmm8, QWORD PTR [rip + .Lfloat87]
	setae al
	# if $05.0 then L77 else L76
	test al, al
	jnz .LL77
	jmp .LL76
.LL76:
	# $07.0 @bool = loe @f64 $04.0, -3.4028235677973366e+38
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rip + .Lfloat88]
	ucomisd xmm10, xmm8
	setae al
	# if $07.0 then L79 else L78
	test al, al
	jnz .LL79
	jmp .LL78
.LL78:
	# $09.0 @f32 = cast @f64 $04.0
	.loc 1 93 0
	cvtsd2ss xmm8, xmm8
	# $03.0 @f32 = $09.0
	movss DWORD PTR [rbp - 12], xmm8
	# $11.0 @f64 = $02.0
	.loc 1 94 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# arg @f64 $11.0
	# $13.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $14.0 @bool = lth @f64 $13.0, 2147483648
	.loc 1 94 0
	movsd xmm10, QWORD PTR [rip + .Lfloat89]
	ucomisd xmm10, xmm8
	seta al
	# if $14.0 then L81 else L80
	test al, al
	jnz .LL81
	jmp .LL80
.LL80:
	# stop "The value doesn't fit into @s32"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext90]
	mov rdx, 91
	jmp .Lstop
.LL81:
	# $15.0 @bool = gth @f64 $13.0, -2147483649
	.loc 1 94 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat91]
	seta al
	# if $15.0 then L82 else L80
	test al, al
	jnz .LL82
	jmp .LL80
.LL82:
	# $16.0 @s32 = cast @f64 $13.0
	.loc 1 94 0
	cvttsd2si r10d, xmm8
	mov eax, r10d
	# $10.0 @s32 = $16.0
	mov ebx, eax
	# $18.0 @f64 = $02.0
	.loc 1 95 0
	movsd xmm8, QWORD PTR [rbp - 8]
	# $19.0 @bool = lth @f64 $18.0, 2147483648
	movsd xmm10, QWORD PTR [rip + .Lfloat92]
	ucomisd xmm10, xmm8
	seta al
	# if $19.0 then L84 else L83
	test al, al
	jnz .LL84
	jmp .LL83
.LL83:
	# stop "The value doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext93]
	mov rdx, 91
	jmp .Lstop
.LL84:
	# $20.0 @bool = gth @f64 $18.0, -2147483649
	.loc 1 95 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat94]
	seta al
	# if $20.0 then L85 else L83
	test al, al
	jnz .LL85
	jmp .LL83
.LL85:
	# $21.0 @s32 = cast @f64 $18.0
	.loc 1 95 0
	cvttsd2si r10d, xmm8
	mov eax, r10d
	# $17.0 @s32 = $21.0
	mov r12d, eax
	# $23.0 @f32 = $03.0
	.loc 1 96 0
	movss xmm8, DWORD PTR [rbp - 12]
	# arg @f32 $23.0
	# $25.0 @f32 = call[arkoi] identity_f32, 1
	movss xmm0, xmm8
	call "arkoi_identity_f32"
	movss xmm8, xmm0
	# $26.0 @bool = lth @f32 $25.0, 2147483648
	.loc 1 96 0
	movss xmm10, DWORD PTR [rip + .Lfloat95]
	ucomiss xmm10, xmm8
	seta al
	# if $26.0 then L87 else L86
	test al, al
	jnz .LL87
	jmp .LL86
.LL86:
	# stop "The value doesn't fit into @s32"
	.loc 1 96 0
	lea rsi, QWORD PTR [rip + .Ltext96]
	mov rdx, 91
	jmp .Lstop
.LL87:
	# $27.0 @bool = goe @f32 $25.0, -2147483648
	.loc 1 96 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat97]
	setae al
	# if $27.0 then L88 else L86
	test al, al
	jnz .LL88
	jmp .LL86
.LL88:
	# $28.0 @s32 = cast @f32 $25.0
	.loc 1 96 0
	cvttss2si r10d, xmm8
	mov eax, r10d
	# $22.0 @s32 = $28.0
	mov esi, eax
	# $30.0 @f32 = $03.0
	.loc 1 97 0
	movss xmm8, DWORD PTR [rbp - 12]
	# $31.0 @bool = lth @f32 $30.0, 2147483648
	movss xmm10, DWORD PTR [rip + .Lfloat98]
	ucomiss xmm10, xmm8
	seta al
	# if $31.0 then L90 else L89
	test al, al
	jnz .LL90
	jmp .LL89
.LL89:
	# stop "The value doesn't fit into @s32"
	.loc 1 97 0
	lea rsi, QWORD PTR [rip + .Ltext99]
	mov rdx, 91
	jmp .Lstop
.LL90:
	# $32.0 @bool = goe @f32 $30.0, -2147483648
	.loc 1 97 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat100]
	setae al
	# if $32.0 then L91 else L89
	test al, al
	jnz .LL91
	jmp .LL89
.LL91:
	# $33.0 @s32 = cast @f32 $30.0
	.loc 1 97 0
	cvttss2si r10d, xmm8
	mov eax, r10d
	# $29.0 @s32 = $33.0
	mov edx, eax
	# $34.0 @s32 = $10.0
	.loc 1 98 0
	mov eax, ebx
	# $35.0 @s32 = $17.0
	mov ecx, r12d
	# $36.0 @s32 = add @s32 $34.0, $35.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $37.0 @bool = status overflow $36.0
	seto al
	# if $37.0 then L92 else L93
	test al, al
	jnz .LL92
	jmp .LL93
.LL93:
	# $38.0 @s32 = $22.0
	.loc 1 98 0
	mov eax, esi
	# $39.0 @s32 = add @s32 $36.0, $38.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $40.0 @bool = status overflow $39.0
	seto cl
	# if $40.0 then L94 else L95
	test cl, cl
	jnz .LL94
	jmp .LL95
.LL95:
	# $41.0 @s32 = $29.0
	.loc 1 98 0
	mov ecx, edx
	# $42.0 @s32 = add @s32 $39.0, $41.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $43.0 @bool = status overflow $42.0
	seto al
	# if $43.0 then L96 else L97
	test al, al
	jnz .LL96
	jmp .LL97
.LL97:
	# $44.0 @s32 = 3
	.loc 1 98 0
	mov eax, 3
	# $45.0 @s32 = sub @s32 $42.0, 3
	sub ecx, 3
	# $46.0 @bool = status overflow $45.0
	seto al
	# if $46.0 then L98 else L99
	test al, al
	jnz .LL98
	jmp .LL99
.LL99:
	# $01.0 @s32 = $45.0
	.loc 1 98 0
	mov eax, ecx
	# $47.0 @s32 = $01.0
	# ret $47.0
	pop r12
	pop rbx
	leave
	ret
.LL98:
	# stop "The difference doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext101]
	mov rdx, 96
	jmp .Lstop
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext102]
	mov rdx, 89
	jmp .Lstop
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext102]
	mov rdx, 89
	jmp .Lstop
.LL92:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext102]
	mov rdx, 89
	jmp .Lstop
.LL79:
	# $08.0 @bool = goe @f64 $04.0, -1.7976931348623157e+308
	.loc 1 93 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat103]
	setae al
	# if $08.0 then L75 else L78
	test al, al
	jnz .LL75
	jmp .LL78
.LL75:
	# stop "The value doesn't fit into @f32"
	.loc 1 93 0
	lea rsi, QWORD PTR [rip + .Ltext104]
	mov rdx, 91
	jmp .Lstop
.LL77:
	# $06.0 @bool = loe @f64 $04.0, 1.7976931348623157e+308
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rip + .Lfloat105]
	ucomisd xmm10, xmm8
	setae al
	# if $06.0 then L75 else L76
	test al, al
	jnz .LL75
	jmp .LL76
.size "arkoi_converted", .-"arkoi_converted"

.global "arkoi_half"
.type "arkoi_half", @function
"arkoi_half":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 101 0
	# $04.0 @f64 = 0.5
	movsd xmm9, QWORD PTR [rip + .Lfloat106]
	# $05.0 @f64 = mul @f64 $03.0, 0.5
	mulsd xmm8, QWORD PTR [rip + .Lfloat107]
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_half", .-"arkoi_half"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 104 0
	# $01.0 @f64 = $03.0
	# $04.0 @f64 = $01.0
	# ret $04.0
	movsd xmm0, xmm8
	ret
.size "arkoi_identity", .-"arkoi_identity"

.global "arkoi_identity_f32"
.type "arkoi_identity_f32", @function
"arkoi_identity_f32":
	# $02.0 @f32 = $x.0
	movss xmm8, xmm0
	# $03.0 @f32 = $02.0
	.loc 1 107 0
	# $01.0 @f32 = $03.0
	# $04.0 @f32 = $01.0
	# ret $04.0
	movss xmm0, xmm8
	ret
.size "arkoi_identity_f32", .-"arkoi_identity_f32"

.global "arkoi_identity_s32"
.type "arkoi_identity_s32", @function
"arkoi_identity_s32":
	# $02.0 @s32 = $x.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 110 0
	# $01.0 @s32 = $03.0
	# $04.0 @s32 = $01.0
	# ret $04.0
	ret
.size "arkoi_identity_s32", .-"arkoi_identity_s32"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	7
	.Lfloat1: .double	7
	.Lfloat2: .double	3
	.Lfloat3: .double	8
	.Lfloat4: .double	3
	.Lfloat5: .double	8
	.Lfloat6: .double	10
	.Lfloat7: .double	10
	.Lfloat8: .float	1.5
	.Lfloat9: .float	2.5
	.Lfloat10: .float	1.5
	.Lfloat11: .float	2.5
	.Lfloat12: .float	8
	.Lfloat13: .float	8
	.Lfloat14: .double	1
	.Lfloat15: .double	1
	.Lfloat16: .double	55
	.Lfloat17: .double	55
	.Lfloat18: .double	2
	.Lfloat19: .double	2
	.Lfloat20: .double	17
	.Lfloat21: .double	17
	.Lfloat22: .double	14
	.Lfloat23: .double	14
	.Lfloat24: .double	5
	.Lfloat25: .double	5
	.Lfloat26: .double	120
	.Lfloat27: .double	120
	.Lfloat28: .double	0.5
	.Lfloat29: .double	0.5
	.Lfloat30: .double	11
	.Lfloat31: .double	11
	.Lfloat32: .double	1
	.Lfloat33: .double	2
	.Lfloat34: .double	1
	.Lfloat35: .double	2
	.Lfloat36: .double	2.75
	.Lfloat37: .double	2.75
	.Lfloat38: .double	3
	.Lfloat39: .double	3
	.Lfloat40: .double	8
	.Lfloat41: .double	8
	.Lfloat42: .double	3
	.Lfloat43: .double	3
	.Lfloat44: .double	1
	.Lfloat45: .double	1
	.Lfloat46: .double	2
	.Lfloat47: .double	2
	.Lfloat48: .double	3
	.Lfloat49: .double	3
	.Lfloat50: .double	4
	.Lfloat51: .double	4
	.Lfloat52: .double	5
	.Lfloat53: .double	5
	.Lfloat54: .double	6
	.Lfloat55: .double	6
	.Lfloat56: .double	7
	.Lfloat57: .double	7
	.Lfloat58: .double	8
	.Lfloat59: .double	8
	.Lfloat60: .double	9
	.Lfloat61: .double	9
	.Lfloat62: .double	8
	.Lfloat63: .double	8
	.Lfloat64: .double	0
	.Lfloat65: .double	0
	.Lfloat66: .double	2
	.Lfloat67: .double	2
	.Lfloat68: .double	0
	.Lfloat69: .double	0
	.Lfloat70: .double	0.5
	.Lfloat71: .double	0.5
	.Lfloat72: .double	0.5
	.Lfloat73: .double	0.5
	.Lfloat74: .double	0.5
	.Lfloat75: .double	0.5
	.Lfloat77: .double	1
	.Lfloat78: .double	1
	.Lfloat79: .double	1
	.Lfloat80: .double	1
	.Lfloat81: .double	1
	.Lfloat82: .double	1
	.Lfloat83: .double	2
	.Lfloat84: .double	2
	.Lfloat85: .double	0
	.Lfloat86: .double	0
	.Lfloat87: .double	3.4028235677973366e+38
	.Lfloat88: .double	-3.4028235677973366e+38
	.Lfloat89: .double	2147483648
	.Lfloat91: .double	-2147483649
	.Lfloat92: .double	2147483648
	.Lfloat94: .double	-2147483649
	.Lfloat95: .float	2147483648
	.Lfloat97: .float	-2147483648
	.Lfloat98: .float	2147483648
	.Lfloat100: .float	-2147483648
	.Lfloat103: .double	-1.7976931348623157e+308
	.Lfloat105: .double	1.7976931348623157e+308
	.Lfloat106: .double	0.5
	.Lfloat107: .double	0.5
.section .rodata
	.Ltext76: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:62:17: The sum doesn't fit into @s32\012"
	.Ltext90: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:94:14: The value doesn't fit into @s32\012"
	.Ltext93: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:95:14: The value doesn't fit into @s32\012"
	.Ltext96: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:96:14: The value doesn't fit into @s32\012"
	.Ltext99: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:97:14: The value doesn't fit into @s32\012"
	.Ltext101: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:98:12: The difference doesn't fit into @s32\012"
	.Ltext102: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:98:12: The sum doesn't fit into @s32\012"
	.Ltext104: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:93:14: The value doesn't fit into @f32\012"
