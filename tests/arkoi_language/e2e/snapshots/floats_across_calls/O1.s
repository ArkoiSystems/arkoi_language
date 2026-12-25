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
	# $04.0 @bool = neq @f64 $02.0, 7
	.loc 1 2 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat0]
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
	# arg @f64 3
	# arg @f64 8
	# $10.0 @f64 = call[arkoi] parameter, 2
	.loc 1 4 0
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	movsd xmm1, QWORD PTR [rip + .Lfloat2]
	call "arkoi_parameter"
	movsd xmm8, xmm0
	# $12.0 @bool = neq @f64 $10.0, 10
	.loc 1 4 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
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
	# arg @f32 1.5
	# arg @f32 2.5
	# $18.0 @f32 = call[arkoi] single_precision, 2
	.loc 1 6 0
	movss xmm0, DWORD PTR [rip + .Lfloat4]
	movss xmm1, DWORD PTR [rip + .Lfloat5]
	call "arkoi_single_precision"
	movss xmm8, xmm0
	# $20.0 @bool = neq @f32 $18.0, 8
	.loc 1 6 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat6]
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
	# arg @f64 1
	# $24.0 @f64 = call[arkoi] call_results, 1
	.loc 1 8 0
	movsd xmm0, QWORD PTR [rip + .Lfloat7]
	call "arkoi_call_results"
	movsd xmm8, xmm0
	# $26.0 @bool = neq @f64 $24.0, 55
	.loc 1 8 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat8]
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
	# arg @f64 2
	# $30.0 @f64 = call[arkoi] nested, 1
	.loc 1 10 0
	movsd xmm0, QWORD PTR [rip + .Lfloat9]
	call "arkoi_nested"
	movsd xmm8, xmm0
	# $32.0 @bool = neq @f64 $30.0, 17
	.loc 1 10 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat10]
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
	# arg @s32 4
	# $36.0 @f64 = call[arkoi] in_loop, 1
	.loc 1 12 0
	mov edi, 4
	call "arkoi_in_loop"
	movsd xmm8, xmm0
	# $38.0 @bool = neq @f64 $36.0, 14
	.loc 1 12 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat11]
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
	# arg @f64 5
	# $42.0 @f64 = call[arkoi] factorial, 1
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rip + .Lfloat12]
	call "arkoi_factorial"
	movsd xmm8, xmm0
	# $44.0 @bool = neq @f64 $42.0, 120
	.loc 1 14 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat13]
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
	# arg @s32 3
	# arg @f64 0.5
	# $50.0 @f64 = call[arkoi] mixed, 2
	.loc 1 16 0
	mov edi, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	call "arkoi_mixed"
	movsd xmm8, xmm0
	# $52.0 @bool = neq @f64 $50.0, 11
	.loc 1 16 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat15]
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
	# arg @f64 1
	# arg @f64 2
	# $58.0 @s32 = call[arkoi] compared, 2
	.loc 1 18 0
	movsd xmm0, QWORD PTR [rip + .Lfloat16]
	movsd xmm1, QWORD PTR [rip + .Lfloat17]
	call "arkoi_compared"
	# $60.0 @bool = neq @s32 $58.0, 1
	.loc 1 18 0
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
	# arg @f64 2.75
	# $64.0 @s32 = call[arkoi] converted, 1
	.loc 1 20 0
	movsd xmm0, QWORD PTR [rip + .Lfloat18]
	call "arkoi_converted"
	# $66.0 @bool = neq @s32 $64.0, 5
	.loc 1 20 0
	cmp eax, 5
	setne al
	# if $66.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $01.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.10
	leave
	ret
.LL29:
	# $01.1 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $01.2 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $01.3 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $01.4 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $01.5 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $01.6 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $01.7 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $01.8 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $01.9 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $01.11 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_constant"
.type "arkoi_constant", @function
"arkoi_constant":
	enter 0, 0
	# arg @f64 8
	# $07.0 @f64 = call[arkoi] half, 1
	.loc 1 27 0
	movsd xmm0, QWORD PTR [rip + .Lfloat19]
	call "arkoi_half"
	movsd xmm8, xmm0
	# $10.0 @f64 = add @f64 3, $07.0
	.loc 1 28 0
	movsd xmm10, QWORD PTR [rip + .Lfloat20]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $10.0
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
	# arg @f64 $03.0
	# $07.0 @f64 = call[arkoi] half, 1
	.loc 1 31 0
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $10.0 @f64 = add @f64 $02.0, $07.0
	.loc 1 32 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $12.0 @f64 = add @f64 $10.0, $02.0
	addsd xmm8, QWORD PTR [rbp - 8]
	# ret $12.0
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
	# arg @f32 $02.0
	# $07.0 @f32 = call[arkoi] identity_f32, 1
	.loc 1 35 0
	movss xmm0, DWORD PTR [rbp - 4]
	call "arkoi_identity_f32"
	movss DWORD PTR [rbp - 12], xmm0
	# arg @f32 $03.0
	# $11.0 @f32 = call[arkoi] identity_f32, 1
	.loc 1 36 0
	movss xmm0, DWORD PTR [rbp - 8]
	call "arkoi_identity_f32"
	movss xmm9, xmm0
	# $14.0 @f32 = add @f32 $02.0, $03.0
	.loc 1 37 0
	movss xmm10, DWORD PTR [rbp - 4]
	addss xmm10, DWORD PTR [rbp - 8]
	movss xmm8, xmm10
	# $16.0 @f32 = add @f32 $14.0, $07.0
	addss xmm8, DWORD PTR [rbp - 12]
	# $18.0 @f32 = add @f32 $16.0, $11.0
	addss xmm8, xmm9
	# ret $18.0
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
	# arg @f64 $02.0
	# $06.0 @f64 = call[arkoi] identity, 1
	.loc 1 40 0
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 16], xmm0
	# $10.0 @f64 = add @f64 $02.0, 1
	.loc 1 41 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat21]
	movsd xmm8, xmm10
	# arg @f64 $10.0
	# $12.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 24], xmm0
	# $16.0 @f64 = add @f64 $02.0, 2
	.loc 1 42 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat22]
	movsd xmm8, xmm10
	# arg @f64 $16.0
	# $18.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 32], xmm0
	# $22.0 @f64 = add @f64 $02.0, 3
	.loc 1 43 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat23]
	movsd xmm8, xmm10
	# arg @f64 $22.0
	# $24.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 40], xmm0
	# $28.0 @f64 = add @f64 $02.0, 4
	.loc 1 44 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat24]
	movsd xmm8, xmm10
	# arg @f64 $28.0
	# $30.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 48], xmm0
	# $34.0 @f64 = add @f64 $02.0, 5
	.loc 1 45 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat25]
	movsd xmm8, xmm10
	# arg @f64 $34.0
	# $36.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 56], xmm0
	# $40.0 @f64 = add @f64 $02.0, 6
	.loc 1 46 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat26]
	movsd xmm8, xmm10
	# arg @f64 $40.0
	# $42.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 64], xmm0
	# $46.0 @f64 = add @f64 $02.0, 7
	.loc 1 47 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat27]
	movsd xmm8, xmm10
	# arg @f64 $46.0
	# $48.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 72], xmm0
	# $52.0 @f64 = add @f64 $02.0, 8
	.loc 1 48 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat28]
	movsd xmm8, xmm10
	# arg @f64 $52.0
	# $54.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 80], xmm0
	# $58.0 @f64 = add @f64 $02.0, 9
	.loc 1 49 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rip + .Lfloat29]
	movsd xmm8, xmm10
	# arg @f64 $58.0
	# $60.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, xmm8
	call "arkoi_identity"
	movsd xmm9, xmm0
	# $63.0 @f64 = add @f64 $06.0, $12.0
	.loc 1 50 0
	movsd xmm10, QWORD PTR [rbp - 16]
	addsd xmm10, QWORD PTR [rbp - 24]
	movsd xmm8, xmm10
	# $65.0 @f64 = add @f64 $63.0, $18.0
	addsd xmm8, QWORD PTR [rbp - 32]
	# $67.0 @f64 = add @f64 $65.0, $24.0
	addsd xmm8, QWORD PTR [rbp - 40]
	# $69.0 @f64 = add @f64 $67.0, $30.0
	addsd xmm8, QWORD PTR [rbp - 48]
	# $71.0 @f64 = add @f64 $69.0, $36.0
	addsd xmm8, QWORD PTR [rbp - 56]
	# $73.0 @f64 = add @f64 $71.0, $42.0
	addsd xmm8, QWORD PTR [rbp - 64]
	# $75.0 @f64 = add @f64 $73.0, $48.0
	addsd xmm8, QWORD PTR [rbp - 72]
	# $77.0 @f64 = add @f64 $75.0, $54.0
	addsd xmm8, QWORD PTR [rbp - 80]
	# $79.0 @f64 = add @f64 $77.0, $60.0
	addsd xmm8, xmm9
	# ret $79.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_call_results", .-"arkoi_call_results"

.global "arkoi_nested"
.type "arkoi_nested", @function
"arkoi_nested":
	enter 48, 0
	# $02.0 @f64 = $a.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $07.0 @f64 = mul @f64 $02.0, 8
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 8]
	mulsd xmm10, QWORD PTR [rip + .Lfloat30]
	movsd xmm8, xmm10
	# arg @f64 $07.0
	# $09.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $11.0 @f64 = mul @f64 $09.0, $02.0
	.loc 1 53 0
	mulsd xmm8, QWORD PTR [rbp - 8]
	# $12.0 @f64 = add @f64 $02.0, $11.0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 16], xmm10
	# arg @f64 $02.0
	# $15.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $16.0 @f64 = add @f64 $12.0, $15.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 16]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# arg @f64 $16.0
	# $18.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $19.0 @f64 = add @f64 $02.0, $18.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 24], xmm10
	# arg @f64 $02.0
	# $22.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $23.0 @f64 = add @f64 $19.0, $22.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 24]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 32], xmm10
	# arg @f64 $02.0
	# $26.0 @f64 = call[arkoi] half, 1
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_half"
	movsd xmm8, xmm0
	# $28.0 @f64 = mul @f64 $26.0, 0
	.loc 1 53 0
	mulsd xmm8, QWORD PTR [rip + .Lfloat31]
	# $29.0 @f64 = sub @f64 $23.0, $28.0
	movsd xmm10, QWORD PTR [rbp - 32]
	subsd xmm10, xmm8
	movsd QWORD PTR [rbp - 40], xmm10
	# $32.0 @f64 = mul @f64 $02.0, 2
	movsd xmm10, QWORD PTR [rbp - 8]
	mulsd xmm10, QWORD PTR [rip + .Lfloat32]
	movsd xmm8, xmm10
	# arg @f64 $32.0
	# $34.0 @f64 = call[arkoi] half, 1
	movsd xmm0, xmm8
	call "arkoi_half"
	movsd xmm8, xmm0
	# $35.0 @f64 = add @f64 $29.0, $34.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 40]
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 48], xmm10
	# arg @f64 $02.0
	# $38.0 @f64 = call[arkoi] half, 1
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_half"
	movsd xmm8, xmm0
	# $39.0 @f64 = add @f64 $35.0, $38.0
	.loc 1 53 0
	movsd xmm10, QWORD PTR [rbp - 48]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $39.0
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
	mov r12d, edi
	# $03.0 @f64 = 0
	.loc 1 56 0
	movsd xmm8, QWORD PTR [rip + .Lfloat33]
	# $05.0 @f64 = 0.5
	.loc 1 57 0
	movsd xmm9, QWORD PTR [rip + .Lfloat34]
	# $07.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $07.1 @s32 = $07.0
	mov ebx, eax
	# $05.1 @f64 = $05.0
	# $03.1 @f64 = $03.0
	movsd QWORD PTR [rbp - 8], xmm8
	# goto L44
	jmp .LL44
.LL44:
	# $11.0 @bool = lth @s32 $07.1, $02.0
	.loc 1 59 0
	cmp ebx, r12d
	setl al
	# if $11.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# ret $03.1
	movsd xmm0, QWORD PTR [rbp - 8]
	pop r12
	pop rbx
	leave
	ret
.LL45:
	# $14.0 @f64 = add @f64 $05.1, 0.5
	.loc 1 60 0
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat35]
	movsd QWORD PTR [rbp - 16], xmm10
	# $05.2 @f64 = $14.0
	movsd xmm10, QWORD PTR [rbp - 16]
	movsd QWORD PTR [rbp - 24], xmm10
	# arg @f64 $14.0
	# $18.0 @f64 = call[arkoi] identity, 1
	.loc 1 61 0
	movsd xmm0, QWORD PTR [rbp - 16]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $19.0 @f64 = add @f64 $03.1, $18.0
	.loc 1 61 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $22.0 @f64 = mul @f64 $14.0, 0.5
	movsd xmm10, QWORD PTR [rbp - 16]
	mulsd xmm10, QWORD PTR [rip + .Lfloat36]
	movsd xmm9, xmm10
	# $23.0 @f64 = add @f64 $19.0, $22.0
	movsd xmm10, xmm8
	addsd xmm10, xmm9
	movsd QWORD PTR [rbp - 32], xmm10
	# arg @f64 $14.0
	# $26.0 @f64 = call[arkoi] half, 1
	movsd xmm0, QWORD PTR [rbp - 16]
	call "arkoi_half"
	movsd xmm8, xmm0
	# $27.0 @f64 = add @f64 $23.0, $26.0
	.loc 1 61 0
	movsd xmm10, QWORD PTR [rbp - 32]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $03.2 @f64 = $27.0
	# $30.0 @s32 = add @s32 $07.1, 1
	.loc 1 62 0
	mov r10d, ebx
	add r10d, 1
	mov eax, r10d
	# $31.0 @bool = status overflow $30.0
	seto cl
	# if $31.0 then L47 else L48
	test cl, cl
	jnz .LL47
	jmp .LL48
.LL48:
	# $07.2 @s32 = $30.0
	.loc 1 62 0
	# $07.1 @s32 = $07.2
	mov ebx, eax
	# $05.1 @f64 = $05.2
	movsd xmm9, QWORD PTR [rbp - 24]
	# $03.1 @f64 = $03.2
	movsd QWORD PTR [rbp - 8], xmm8
	# goto L44
	jmp .LL44
.LL47:
	# stop "The sum doesn't fit into @s32"
	.loc 1 62 0
	lea rsi, QWORD PTR [rip + .Ltext37]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_in_loop", .-"arkoi_in_loop"

.global "arkoi_factorial"
.type "arkoi_factorial", @function
"arkoi_factorial":
	enter 16, 0
	# $02.0 @f64 = $n.0
	movsd QWORD PTR [rbp - 8], xmm0
	# $05.0 @bool = loe @f64 $02.0, 1
	.loc 1 66 0
	movsd xmm10, QWORD PTR [rip + .Lfloat38]
	ucomisd xmm10, QWORD PTR [rbp - 8]
	setae al
	# if $05.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# $10.0 @f64 = sub @f64 $02.0, 1
	.loc 1 68 0
	movsd xmm10, QWORD PTR [rbp - 8]
	subsd xmm10, QWORD PTR [rip + .Lfloat39]
	movsd xmm8, xmm10
	# arg @f64 $10.0
	# $12.0 @f64 = call[arkoi] factorial, 1
	movsd xmm0, xmm8
	call "arkoi_factorial"
	movsd xmm8, xmm0
	# $13.0 @f64 = mul @f64 $02.0, $12.0
	.loc 1 68 0
	movsd xmm10, QWORD PTR [rbp - 8]
	mulsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.1 @f64 = $13.0
	# goto L50
	jmp .LL50
.LL50:
	# ret $01.1
	movsd xmm0, xmm8
	leave
	ret
.LL51:
	# $01.2 @f64 = 1
	.loc 1 67 0
	movsd xmm8, QWORD PTR [rip + .Lfloat40]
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
	# arg @s32 $02.0
	# $07.0 @s32 = call[arkoi] identity_s32, 1
	.loc 1 71 0
	mov edi, ebx
	call "arkoi_identity_s32"
	mov r12d, eax
	# arg @f64 $03.0
	# $11.0 @f64 = call[arkoi] identity, 1
	.loc 1 72 0
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 16], xmm0
	# arg @s32 $07.0
	# $15.0 @s32 = call[arkoi] identity_s32, 1
	.loc 1 73 0
	mov edi, r12d
	call "arkoi_identity_s32"
	# $16.0 @f64 = cast @s32 $15.0
	.loc 1 73 0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $19.0 @f64 = add @f64 $03.0, $11.0
	.loc 1 74 0
	movsd xmm10, QWORD PTR [rbp - 8]
	addsd xmm10, QWORD PTR [rbp - 16]
	movsd xmm9, xmm10
	# $21.0 @f64 = add @f64 $19.0, $16.0
	addsd xmm9, xmm8
	# $23.0 @f64 = cast @s32 $02.0
	cvtsi2sd xmm10, ebx
	movsd xmm8, xmm10
	# $24.0 @f64 = add @f64 $21.0, $23.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd QWORD PTR [rbp - 24], xmm10
	# arg @f64 $11.0
	# $27.0 @f64 = call[arkoi] identity, 1
	movsd xmm0, QWORD PTR [rbp - 16]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $29.0 @f64 = mul @f64 $27.0, 2
	.loc 1 74 0
	mulsd xmm8, QWORD PTR [rip + .Lfloat41]
	# $30.0 @f64 = add @f64 $24.0, $29.0
	movsd xmm10, QWORD PTR [rbp - 24]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $32.0 @f64 = cast @s32 $02.0
	cvtsi2sd xmm10, ebx
	movsd xmm9, xmm10
	# $33.0 @f64 = add @f64 $30.0, $32.0
	addsd xmm8, xmm9
	# ret $33.0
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
	# arg @f64 $02.0
	# $07.0 @f64 = call[arkoi] identity, 1
	.loc 1 77 0
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 24], xmm0
	# arg @f64 $03.0
	# $11.0 @f64 = call[arkoi] identity, 1
	.loc 1 78 0
	movsd xmm0, QWORD PTR [rbp - 16]
	call "arkoi_identity"
	movsd QWORD PTR [rbp - 32], xmm0
	# arg @f64 0
	# $15.0 @f64 = call[arkoi] identity, 1
	.loc 1 79 0
	movsd xmm0, QWORD PTR [rip + .Lfloat42]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $18.0 @bool = neq @f64 $02.0, $07.0
	.loc 1 80 0
	movsd xmm10, QWORD PTR [rbp - 8]
	ucomisd xmm10, QWORD PTR [rbp - 24]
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
	# $22.0 @bool = loe @f64 $03.0, $02.0
	.loc 1 82 0
	movsd xmm10, QWORD PTR [rbp - 8]
	ucomisd xmm10, QWORD PTR [rbp - 16]
	setae al
	# if $22.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# goto L63
	jmp .LL63
.LL63:
	# $26.0 @bool = gth @f64 $11.0, $03.0
	.loc 1 84 0
	movsd xmm10, QWORD PTR [rbp - 32]
	ucomisd xmm10, QWORD PTR [rbp - 16]
	seta al
	# if $26.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $30.0 @bool = goe @f64 $07.0, $11.0
	.loc 1 86 0
	movsd xmm10, QWORD PTR [rbp - 24]
	ucomisd xmm10, QWORD PTR [rbp - 32]
	setae al
	# if $30.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# goto L69
	jmp .LL69
.LL69:
	# $34.0 @bool = equ @f64 $15.0, $02.0
	.loc 1 88 0
	ucomisd xmm8, QWORD PTR [rbp - 8]
	sete al
	setnp r10b
	and al, r10b
	# if $34.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# $01.0 @s32 = 1
	.loc 1 90 0
	mov eax, 1
	# $01.5 @s32 = $01.0
	# goto L57
	jmp .LL57
.LL57:
	# ret $01.5
	leave
	ret
.LL70:
	# $01.1 @s32 = 6
	.loc 1 89 0
	mov eax, 6
	# $01.5 @s32 = $01.1
	# goto L57
	jmp .LL57
.LL67:
	# $01.2 @s32 = 5
	.loc 1 87 0
	mov eax, 5
	# $01.5 @s32 = $01.2
	# goto L57
	jmp .LL57
.LL64:
	# $01.3 @s32 = 4
	.loc 1 85 0
	mov eax, 4
	# $01.5 @s32 = $01.3
	# goto L57
	jmp .LL57
.LL61:
	# $01.4 @s32 = 3
	.loc 1 83 0
	mov eax, 3
	# $01.5 @s32 = $01.4
	# goto L57
	jmp .LL57
.LL58:
	# $01.6 @s32 = 2
	.loc 1 81 0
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
	# $05.0 @bool = goe @f64 $02.0, 3.4028235677973366e+38
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rbp - 8]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat43]
	setae al
	# if $05.0 then L77 else L76
	test al, al
	jnz .LL77
	jmp .LL76
.LL76:
	# $07.0 @bool = loe @f64 $02.0, -3.4028235677973366e+38
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rip + .Lfloat44]
	ucomisd xmm10, QWORD PTR [rbp - 8]
	setae al
	# if $07.0 then L79 else L78
	test al, al
	jnz .LL79
	jmp .LL78
.LL78:
	# $09.0 @f32 = cast @f64 $02.0
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rbp - 8]
	cvtsd2ss xmm10, xmm10
	movss DWORD PTR [rbp - 12], xmm10
	# arg @f64 $02.0
	# $13.0 @f64 = call[arkoi] identity, 1
	.loc 1 94 0
	movsd xmm0, QWORD PTR [rbp - 8]
	call "arkoi_identity"
	movsd xmm8, xmm0
	# $14.0 @bool = lth @f64 $13.0, 2147483648
	.loc 1 94 0
	movsd xmm10, QWORD PTR [rip + .Lfloat45]
	ucomisd xmm10, xmm8
	seta al
	# if $14.0 then L81 else L80
	test al, al
	jnz .LL81
	jmp .LL80
.LL80:
	# stop "The value doesn't fit into @s32"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext46]
	mov rdx, 91
	jmp .Lstop
.LL81:
	# $15.0 @bool = gth @f64 $13.0, -2147483649
	.loc 1 94 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat47]
	seta al
	# if $15.0 then L82 else L80
	test al, al
	jnz .LL82
	jmp .LL80
.LL82:
	# $16.0 @s32 = cast @f64 $13.0
	.loc 1 94 0
	cvttsd2si r10d, xmm8
	mov r12d, r10d
	# $19.0 @bool = lth @f64 $02.0, 2147483648
	.loc 1 95 0
	movsd xmm10, QWORD PTR [rip + .Lfloat48]
	ucomisd xmm10, QWORD PTR [rbp - 8]
	seta al
	# if $19.0 then L84 else L83
	test al, al
	jnz .LL84
	jmp .LL83
.LL83:
	# stop "The value doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext49]
	mov rdx, 91
	jmp .Lstop
.LL84:
	# $20.0 @bool = gth @f64 $02.0, -2147483649
	.loc 1 95 0
	movsd xmm10, QWORD PTR [rbp - 8]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat50]
	seta al
	# if $20.0 then L85 else L83
	test al, al
	jnz .LL85
	jmp .LL83
.LL85:
	# $21.0 @s32 = cast @f64 $02.0
	.loc 1 95 0
	cvttsd2si r10d, QWORD PTR [rbp - 8]
	mov ebx, r10d
	# arg @f32 $09.0
	# $25.0 @f32 = call[arkoi] identity_f32, 1
	.loc 1 96 0
	movss xmm0, DWORD PTR [rbp - 12]
	call "arkoi_identity_f32"
	movss xmm8, xmm0
	# $26.0 @bool = lth @f32 $25.0, 2147483648
	.loc 1 96 0
	movss xmm10, DWORD PTR [rip + .Lfloat51]
	ucomiss xmm10, xmm8
	seta al
	# if $26.0 then L87 else L86
	test al, al
	jnz .LL87
	jmp .LL86
.LL86:
	# stop "The value doesn't fit into @s32"
	.loc 1 96 0
	lea rsi, QWORD PTR [rip + .Ltext52]
	mov rdx, 91
	jmp .Lstop
.LL87:
	# $27.0 @bool = goe @f32 $25.0, -2147483648
	.loc 1 96 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat53]
	setae al
	# if $27.0 then L88 else L86
	test al, al
	jnz .LL88
	jmp .LL86
.LL88:
	# $28.0 @s32 = cast @f32 $25.0
	.loc 1 96 0
	cvttss2si r10d, xmm8
	mov edx, r10d
	# $31.0 @bool = lth @f32 $09.0, 2147483648
	.loc 1 97 0
	movss xmm10, DWORD PTR [rip + .Lfloat54]
	ucomiss xmm10, DWORD PTR [rbp - 12]
	seta al
	# if $31.0 then L90 else L89
	test al, al
	jnz .LL90
	jmp .LL89
.LL89:
	# stop "The value doesn't fit into @s32"
	.loc 1 97 0
	lea rsi, QWORD PTR [rip + .Ltext55]
	mov rdx, 91
	jmp .Lstop
.LL90:
	# $32.0 @bool = goe @f32 $09.0, -2147483648
	.loc 1 97 0
	movss xmm10, DWORD PTR [rbp - 12]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat56]
	setae al
	# if $32.0 then L91 else L89
	test al, al
	jnz .LL91
	jmp .LL89
.LL91:
	# $33.0 @s32 = cast @f32 $09.0
	.loc 1 97 0
	cvttss2si r10d, DWORD PTR [rbp - 12]
	mov ecx, r10d
	# $36.0 @s32 = add @s32 $16.0, $21.0
	.loc 1 98 0
	mov r10d, r12d
	add r10d, ebx
	mov eax, r10d
	# $37.0 @bool = status overflow $36.0
	seto sil
	# if $37.0 then L92 else L93
	test sil, sil
	jnz .LL92
	jmp .LL93
.LL93:
	# $39.0 @s32 = add @s32 $36.0, $28.0
	.loc 1 98 0
	mov r10d, eax
	add r10d, edx
	mov edx, r10d
	# $40.0 @bool = status overflow $39.0
	seto al
	# if $40.0 then L94 else L95
	test al, al
	jnz .LL94
	jmp .LL95
.LL95:
	# $42.0 @s32 = add @s32 $39.0, $33.0
	.loc 1 98 0
	mov r10d, edx
	add r10d, ecx
	mov eax, r10d
	# $43.0 @bool = status overflow $42.0
	seto cl
	# if $43.0 then L96 else L97
	test cl, cl
	jnz .LL96
	jmp .LL97
.LL97:
	# $45.0 @s32 = sub @s32 $42.0, 3
	.loc 1 98 0
	mov r10d, eax
	sub r10d, 3
	mov ecx, r10d
	# $46.0 @bool = status overflow $45.0
	seto al
	# if $46.0 then L98 else L99
	test al, al
	jnz .LL98
	jmp .LL99
.LL99:
	# ret $45.0
	mov eax, ecx
	pop r12
	pop rbx
	leave
	ret
.LL98:
	# stop "The difference doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext57]
	mov rdx, 96
	jmp .Lstop
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext58]
	mov rdx, 89
	jmp .Lstop
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext58]
	mov rdx, 89
	jmp .Lstop
.LL92:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext58]
	mov rdx, 89
	jmp .Lstop
.LL79:
	# $08.0 @bool = goe @f64 $02.0, -1.7976931348623157e+308
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rbp - 8]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat59]
	setae al
	# if $08.0 then L75 else L78
	test al, al
	jnz .LL75
	jmp .LL78
.LL75:
	# stop "The value doesn't fit into @f32"
	.loc 1 93 0
	lea rsi, QWORD PTR [rip + .Ltext60]
	mov rdx, 91
	jmp .Lstop
.LL77:
	# $06.0 @bool = loe @f64 $02.0, 1.7976931348623157e+308
	.loc 1 93 0
	movsd xmm10, QWORD PTR [rip + .Lfloat61]
	ucomisd xmm10, QWORD PTR [rbp - 8]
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
	# $05.0 @f64 = mul @f64 $02.0, 0.5
	.loc 1 101 0
	mulsd xmm8, QWORD PTR [rip + .Lfloat62]
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_half", .-"arkoi_half"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# ret $02.0
	movsd xmm0, xmm8
	ret
.size "arkoi_identity", .-"arkoi_identity"

.global "arkoi_identity_f32"
.type "arkoi_identity_f32", @function
"arkoi_identity_f32":
	# $02.0 @f32 = $x.0
	movss xmm8, xmm0
	# ret $02.0
	movss xmm0, xmm8
	ret
.size "arkoi_identity_f32", .-"arkoi_identity_f32"

.global "arkoi_identity_s32"
.type "arkoi_identity_s32", @function
"arkoi_identity_s32":
	# $02.0 @s32 = $x.0
	mov eax, edi
	# ret $02.0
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
	.Lfloat1: .double	3
	.Lfloat2: .double	8
	.Lfloat3: .double	10
	.Lfloat4: .float	1.5
	.Lfloat5: .float	2.5
	.Lfloat6: .float	8
	.Lfloat7: .double	1
	.Lfloat8: .double	55
	.Lfloat9: .double	2
	.Lfloat10: .double	17
	.Lfloat11: .double	14
	.Lfloat12: .double	5
	.Lfloat13: .double	120
	.Lfloat14: .double	0.5
	.Lfloat15: .double	11
	.Lfloat16: .double	1
	.Lfloat17: .double	2
	.Lfloat18: .double	2.75
	.Lfloat19: .double	8
	.Lfloat20: .double	3
	.Lfloat21: .double	1
	.Lfloat22: .double	2
	.Lfloat23: .double	3
	.Lfloat24: .double	4
	.Lfloat25: .double	5
	.Lfloat26: .double	6
	.Lfloat27: .double	7
	.Lfloat28: .double	8
	.Lfloat29: .double	9
	.Lfloat30: .double	8
	.Lfloat31: .double	0
	.Lfloat32: .double	2
	.Lfloat33: .double	0
	.Lfloat34: .double	0.5
	.Lfloat35: .double	0.5
	.Lfloat36: .double	0.5
	.Lfloat38: .double	1
	.Lfloat39: .double	1
	.Lfloat40: .double	1
	.Lfloat41: .double	2
	.Lfloat42: .double	0
	.Lfloat43: .double	3.4028235677973366e+38
	.Lfloat44: .double	-3.4028235677973366e+38
	.Lfloat45: .double	2147483648
	.Lfloat47: .double	-2147483649
	.Lfloat48: .double	2147483648
	.Lfloat50: .double	-2147483649
	.Lfloat51: .float	2147483648
	.Lfloat53: .float	-2147483648
	.Lfloat54: .float	2147483648
	.Lfloat56: .float	-2147483648
	.Lfloat59: .double	-1.7976931348623157e+308
	.Lfloat61: .double	1.7976931348623157e+308
	.Lfloat62: .double	0.5
.section .rodata
	.Ltext37: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:62:17: The sum doesn't fit into @s32\012"
	.Ltext46: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:94:14: The value doesn't fit into @s32\012"
	.Ltext49: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:95:14: The value doesn't fit into @s32\012"
	.Ltext52: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:96:14: The value doesn't fit into @s32\012"
	.Ltext55: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:97:14: The value doesn't fit into @s32\012"
	.Ltext57: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:98:12: The difference doesn't fit into @s32\012"
	.Ltext58: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:98:12: The sum doesn't fit into @s32\012"
	.Ltext60: .string	"arkoi_language/e2e/programs/floats_across_calls.ark:93:14: The value doesn't fit into @f32\012"
