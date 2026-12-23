.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/reserved_names.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @f64 = call[arkoi] rax, 0
	.loc 1 2 0
	call "arkoi_rax"
	movsd xmm8, xmm0
	# $03.0 @f64 = 0.5
	.loc 1 2 0
	movsd xmm9, QWORD PTR [rip + .Lfloat0]
	# $04.0 @bool = neq @f64 $02.0, 0.5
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
	# $06.0 @f64 = call[arkoi] xmm0, 0
	.loc 1 4 0
	call "arkoi_xmm0"
	movsd xmm8, xmm0
	# $07.0 @f64 = 1.5
	.loc 1 4 0
	movsd xmm9, QWORD PTR [rip + .Lfloat2]
	# $08.0 @bool = neq @f64 $06.0, 1.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @f64 = call[arkoi] offset, 0
	.loc 1 6 0
	call "arkoi_offset"
	movsd xmm8, xmm0
	# $11.0 @f64 = 2.5
	.loc 1 6 0
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $12.0 @bool = neq @f64 $10.0, 2.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @f64 = call[arkoi] byte, 0
	.loc 1 8 0
	call "arkoi_byte"
	movsd xmm9, xmm0
	# $15.0 @f64 = 3.5
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $16.0 @bool = neq @f64 $14.0, 3.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat7]
	setne al
	setp r10b
	or al, r10b
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $18.0 @f64 = call[arkoi] xor, 0
	.loc 1 10 0
	call "arkoi_xor"
	movsd xmm8, xmm0
	# $19.0 @f64 = 4.5
	.loc 1 10 0
	movsd xmm9, QWORD PTR [rip + .Lfloat8]
	# $20.0 @bool = neq @f64 $18.0, 4.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $22.0 @f64 = call[arkoi] mod, 0
	.loc 1 12 0
	call "arkoi_mod"
	movsd xmm8, xmm0
	# $23.0 @f64 = 5.5
	.loc 1 12 0
	movsd xmm9, QWORD PTR [rip + .Lfloat10]
	# $24.0 @bool = neq @f64 $22.0, 5.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat11]
	setne al
	setp r10b
	or al, r10b
	# if $24.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $26.0 @f64 = call[arkoi] _start, 0
	.loc 1 14 0
	call "arkoi__start"
	movsd xmm8, xmm0
	# $27.0 @f64 = 6.5
	.loc 1 14 0
	movsd xmm9, QWORD PTR [rip + .Lfloat12]
	# $28.0 @bool = neq @f64 $26.0, 6.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat13]
	setne al
	setp r10b
	or al, r10b
	# if $28.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $30.0 @f64 = call[arkoi] L1, 0
	.loc 1 16 0
	call "arkoi_L1"
	movsd xmm8, xmm0
	# $31.0 @f64 = 7.5
	.loc 1 16 0
	movsd xmm9, QWORD PTR [rip + .Lfloat14]
	# $32.0 @bool = neq @f64 $30.0, 7.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat15]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $34.0 @f64 = call[arkoi] float0, 0
	.loc 1 18 0
	call "arkoi_float0"
	movsd xmm8, xmm0
	# $35.0 @f64 = 8.5
	.loc 1 18 0
	movsd xmm9, QWORD PTR [rip + .Lfloat16]
	# $36.0 @bool = neq @f64 $34.0, 8.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat17]
	setne al
	setp r10b
	or al, r10b
	# if $36.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $38.0 @f64 = call[arkoi] arkoi_rax, 0
	.loc 1 20 0
	call "arkoi_arkoi_rax"
	movsd xmm8, xmm0
	# $39.0 @f64 = 9.5
	.loc 1 20 0
	movsd xmm9, QWORD PTR [rip + .Lfloat18]
	# $40.0 @bool = neq @f64 $38.0, 9.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat19]
	setne al
	setp r10b
	or al, r10b
	# if $40.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $42.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $43.0 @s32 = $01.10
	# ret $43.0
	leave
	ret
.LL29:
	# $41.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.1 @s32 = 10
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $37.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.2 @s32 = 9
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $33.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.3 @s32 = 8
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $29.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $25.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.5 @s32 = 6
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $21.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.6 @s32 = 5
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $17.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.7 @s32 = 4
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.8 @s32 = 3
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = 2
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

.global "arkoi_rax"
.type "arkoi_rax", @function
"arkoi_rax":
	# $02.0 @f64 = 0.5
	.loc 1 25 0
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# $01.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat21]
	# $03.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat22]
	# ret 0.5
	movsd xmm0, QWORD PTR [rip + .Lfloat23]
	ret
.size "arkoi_rax", .-"arkoi_rax"

.global "arkoi_xmm0"
.type "arkoi_xmm0", @function
"arkoi_xmm0":
	# $02.0 @f64 = 1.5
	.loc 1 28 0
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $01.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat25]
	# $03.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# ret 1.5
	movsd xmm0, QWORD PTR [rip + .Lfloat27]
	ret
.size "arkoi_xmm0", .-"arkoi_xmm0"

.global "arkoi_offset"
.type "arkoi_offset", @function
"arkoi_offset":
	# $02.0 @f64 = 2.5
	.loc 1 31 0
	movsd xmm8, QWORD PTR [rip + .Lfloat28]
	# $01.0 @f64 = 2.5
	movsd xmm8, QWORD PTR [rip + .Lfloat29]
	# $03.0 @f64 = 2.5
	movsd xmm8, QWORD PTR [rip + .Lfloat30]
	# ret 2.5
	movsd xmm0, QWORD PTR [rip + .Lfloat31]
	ret
.size "arkoi_offset", .-"arkoi_offset"

.global "arkoi_byte"
.type "arkoi_byte", @function
"arkoi_byte":
	# $02.0 @f64 = 3.5
	.loc 1 34 0
	movsd xmm8, QWORD PTR [rip + .Lfloat32]
	# $01.0 @f64 = 3.5
	movsd xmm8, QWORD PTR [rip + .Lfloat33]
	# $03.0 @f64 = 3.5
	movsd xmm8, QWORD PTR [rip + .Lfloat34]
	# ret 3.5
	movsd xmm0, QWORD PTR [rip + .Lfloat35]
	ret
.size "arkoi_byte", .-"arkoi_byte"

.global "arkoi_xor"
.type "arkoi_xor", @function
"arkoi_xor":
	# $02.0 @f64 = 4.5
	.loc 1 37 0
	movsd xmm8, QWORD PTR [rip + .Lfloat36]
	# $01.0 @f64 = 4.5
	movsd xmm8, QWORD PTR [rip + .Lfloat37]
	# $03.0 @f64 = 4.5
	movsd xmm8, QWORD PTR [rip + .Lfloat38]
	# ret 4.5
	movsd xmm0, QWORD PTR [rip + .Lfloat39]
	ret
.size "arkoi_xor", .-"arkoi_xor"

.global "arkoi_mod"
.type "arkoi_mod", @function
"arkoi_mod":
	# $02.0 @f64 = 5.5
	.loc 1 40 0
	movsd xmm8, QWORD PTR [rip + .Lfloat40]
	# $01.0 @f64 = 5.5
	movsd xmm8, QWORD PTR [rip + .Lfloat41]
	# $03.0 @f64 = 5.5
	movsd xmm8, QWORD PTR [rip + .Lfloat42]
	# ret 5.5
	movsd xmm0, QWORD PTR [rip + .Lfloat43]
	ret
.size "arkoi_mod", .-"arkoi_mod"

.global "arkoi__start"
.type "arkoi__start", @function
"arkoi__start":
	# $02.0 @f64 = 6.5
	.loc 1 43 0
	movsd xmm8, QWORD PTR [rip + .Lfloat44]
	# $01.0 @f64 = 6.5
	movsd xmm8, QWORD PTR [rip + .Lfloat45]
	# $03.0 @f64 = 6.5
	movsd xmm8, QWORD PTR [rip + .Lfloat46]
	# ret 6.5
	movsd xmm0, QWORD PTR [rip + .Lfloat47]
	ret
.size "arkoi__start", .-"arkoi__start"

.global "arkoi_L1"
.type "arkoi_L1", @function
"arkoi_L1":
	# $02.0 @f64 = 7.5
	.loc 1 46 0
	movsd xmm8, QWORD PTR [rip + .Lfloat48]
	# $01.0 @f64 = 7.5
	movsd xmm8, QWORD PTR [rip + .Lfloat49]
	# $03.0 @f64 = 7.5
	movsd xmm8, QWORD PTR [rip + .Lfloat50]
	# ret 7.5
	movsd xmm0, QWORD PTR [rip + .Lfloat51]
	ret
.size "arkoi_L1", .-"arkoi_L1"

.global "arkoi_float0"
.type "arkoi_float0", @function
"arkoi_float0":
	# $02.0 @f64 = 8.5
	.loc 1 49 0
	movsd xmm8, QWORD PTR [rip + .Lfloat52]
	# $01.0 @f64 = 8.5
	movsd xmm8, QWORD PTR [rip + .Lfloat53]
	# $03.0 @f64 = 8.5
	movsd xmm8, QWORD PTR [rip + .Lfloat54]
	# ret 8.5
	movsd xmm0, QWORD PTR [rip + .Lfloat55]
	ret
.size "arkoi_float0", .-"arkoi_float0"

.global "arkoi_arkoi_rax"
.type "arkoi_arkoi_rax", @function
"arkoi_arkoi_rax":
	# $02.0 @f64 = 9.5
	.loc 1 52 0
	movsd xmm8, QWORD PTR [rip + .Lfloat56]
	# $01.0 @f64 = 9.5
	movsd xmm8, QWORD PTR [rip + .Lfloat57]
	# $03.0 @f64 = 9.5
	movsd xmm8, QWORD PTR [rip + .Lfloat58]
	# ret 9.5
	movsd xmm0, QWORD PTR [rip + .Lfloat59]
	ret
.size "arkoi_arkoi_rax", .-"arkoi_arkoi_rax"

.section .data
	.Lfloat0: .double	0.5
	.Lfloat1: .double	0.5
	.Lfloat2: .double	1.5
	.Lfloat3: .double	1.5
	.Lfloat4: .double	2.5
	.Lfloat5: .double	2.5
	.Lfloat6: .double	3.5
	.Lfloat7: .double	3.5
	.Lfloat8: .double	4.5
	.Lfloat9: .double	4.5
	.Lfloat10: .double	5.5
	.Lfloat11: .double	5.5
	.Lfloat12: .double	6.5
	.Lfloat13: .double	6.5
	.Lfloat14: .double	7.5
	.Lfloat15: .double	7.5
	.Lfloat16: .double	8.5
	.Lfloat17: .double	8.5
	.Lfloat18: .double	9.5
	.Lfloat19: .double	9.5
	.Lfloat20: .double	0.5
	.Lfloat21: .double	0.5
	.Lfloat22: .double	0.5
	.Lfloat23: .double	0.5
	.Lfloat24: .double	1.5
	.Lfloat25: .double	1.5
	.Lfloat26: .double	1.5
	.Lfloat27: .double	1.5
	.Lfloat28: .double	2.5
	.Lfloat29: .double	2.5
	.Lfloat30: .double	2.5
	.Lfloat31: .double	2.5
	.Lfloat32: .double	3.5
	.Lfloat33: .double	3.5
	.Lfloat34: .double	3.5
	.Lfloat35: .double	3.5
	.Lfloat36: .double	4.5
	.Lfloat37: .double	4.5
	.Lfloat38: .double	4.5
	.Lfloat39: .double	4.5
	.Lfloat40: .double	5.5
	.Lfloat41: .double	5.5
	.Lfloat42: .double	5.5
	.Lfloat43: .double	5.5
	.Lfloat44: .double	6.5
	.Lfloat45: .double	6.5
	.Lfloat46: .double	6.5
	.Lfloat47: .double	6.5
	.Lfloat48: .double	7.5
	.Lfloat49: .double	7.5
	.Lfloat50: .double	7.5
	.Lfloat51: .double	7.5
	.Lfloat52: .double	8.5
	.Lfloat53: .double	8.5
	.Lfloat54: .double	8.5
	.Lfloat55: .double	8.5
	.Lfloat56: .double	9.5
	.Lfloat57: .double	9.5
	.Lfloat58: .double	9.5
	.Lfloat59: .double	9.5
