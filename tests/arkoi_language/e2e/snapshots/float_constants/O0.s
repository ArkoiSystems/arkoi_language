.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/float_constants.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] doubles, 0
	.loc 1 2 0
	call "arkoi_doubles"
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
	# $06.0 @s32 = call[arkoi] singles, 0
	.loc 1 4 0
	call "arkoi_singles"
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
	# $10.0 @s32 = 0
	.loc 1 6 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $11.0 @s32 = $01.2
	# ret $11.0
	leave
	ret
.LL5:
	# $09.0 @s32 = call[arkoi] singles, 0
	.loc 1 5 0
	call "arkoi_singles"
	# $01.1 @s32 = $09.0
	.loc 1 5 0
	# $01.2 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] doubles, 0
	.loc 1 3 0
	call "arkoi_doubles"
	# $01.3 @s32 = $05.0
	.loc 1 3 0
	# $01.2 @s32 = $01.3
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_doubles"
.type "arkoi_doubles", @function
"arkoi_doubles":
	# $03.0 @f64 = 1e-07
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $02.0 @f64 = 1e-07
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $04.0 @f64 = 1e-07
	.loc 1 11 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $05.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat3]
	# $06.0 @bool = equ @f64 1e-07, 0
	movsd xmm10, QWORD PTR [rip + .Lfloat4]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat5]
	sete al
	setnp r10b
	and al, r10b
	# if $06.0 then L10 else L11
	test al, al
	jnz .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $09.0 @f64 = 1.0000001
	.loc 1 13 0
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $08.0 @f64 = 1.0000001
	movsd xmm8, QWORD PTR [rip + .Lfloat7]
	# $10.0 @f64 = 1.0000001
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $11.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# $12.0 @bool = equ @f64 1.0000001, 1
	movsd xmm10, QWORD PTR [rip + .Lfloat10]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat11]
	sete al
	setnp r10b
	and al, r10b
	# if $12.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $15.0 @f64 = 3.141592653589793
	.loc 1 16 0
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# $14.0 @f64 = 3.141592653589793
	movsd xmm8, QWORD PTR [rip + .Lfloat13]
	# $16.0 @f64 = 3.141592653589793
	.loc 1 17 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $17.0 @f64 = 1e+09
	movsd xmm8, QWORD PTR [rip + .Lfloat15]
	# $18.0 @f64 = mul @f64 3.141592653589793, 1e+09
	movsd xmm10, QWORD PTR [rip + .Lfloat16]
	mulsd xmm10, QWORD PTR [rip + .Lfloat17]
	movsd xmm9, xmm10
	# $19.0 @f64 = 3141592654
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# $20.0 @bool = gth @f64 $18.0, 3141592654
	ucomisd xmm9, QWORD PTR [rip + .Lfloat19]
	seta al
	# if $20.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# $22.0 @s32 = 0
	.loc 1 19 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L9
	jmp .LL9
.LL9:
	# $23.0 @s32 = $01.3
	# ret $23.0
	ret
.LL16:
	# $21.0 @s32 = 3
	.loc 1 18 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L9
	jmp .LL9
.LL13:
	# $13.0 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L9
	jmp .LL9
.LL10:
	# $07.0 @s32 = 1
	.loc 1 12 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L9
	jmp .LL9
.size "arkoi_doubles", .-"arkoi_doubles"

.global "arkoi_singles"
.type "arkoi_singles", @function
"arkoi_singles":
	# $03.0 @f32 = 1.5e-07
	.loc 1 22 0
	movss xmm8, DWORD PTR [rip + .Lfloat20]
	# $02.0 @f32 = 1.5e-07
	movss xmm8, DWORD PTR [rip + .Lfloat21]
	# $04.0 @f32 = 1.5e-07
	.loc 1 23 0
	movss xmm8, DWORD PTR [rip + .Lfloat22]
	# $05.0 @f32 = 0
	movss xmm8, DWORD PTR [rip + .Lfloat23]
	# $06.0 @bool = equ @f32 1.5e-07, 0
	movss xmm10, DWORD PTR [rip + .Lfloat24]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat25]
	sete al
	setnp r10b
	and al, r10b
	# if $06.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# goto L23
	jmp .LL23
.LL23:
	# $09.0 @f32 = 1.0000001
	.loc 1 25 0
	movss xmm8, DWORD PTR [rip + .Lfloat26]
	# $08.0 @f32 = 1.0000001
	movss xmm8, DWORD PTR [rip + .Lfloat27]
	# $10.0 @f32 = 1.0000001
	.loc 1 26 0
	movss xmm8, DWORD PTR [rip + .Lfloat28]
	# $11.0 @f32 = 1
	movss xmm8, DWORD PTR [rip + .Lfloat29]
	# $12.0 @bool = equ @f32 1.0000001, 1
	movss xmm10, DWORD PTR [rip + .Lfloat30]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat31]
	sete al
	setnp r10b
	and al, r10b
	# if $12.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# $14.0 @s32 = 0
	.loc 1 28 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L20
	jmp .LL20
.LL20:
	# $15.0 @s32 = $01.2
	# ret $15.0
	ret
.LL24:
	# $13.0 @s32 = 5
	.loc 1 27 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.2 @s32 = $01.1
	# goto L20
	jmp .LL20
.LL21:
	# $07.0 @s32 = 4
	.loc 1 24 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.2 @s32 = $01.3
	# goto L20
	jmp .LL20
.size "arkoi_singles", .-"arkoi_singles"

.section .data
	.Lfloat0: .double	1e-07
	.Lfloat1: .double	1e-07
	.Lfloat2: .double	1e-07
	.Lfloat3: .double	0
	.Lfloat4: .double	1e-07
	.Lfloat5: .double	0
	.Lfloat6: .double	1.0000001
	.Lfloat7: .double	1.0000001
	.Lfloat8: .double	1.0000001
	.Lfloat9: .double	1
	.Lfloat10: .double	1.0000001
	.Lfloat11: .double	1
	.Lfloat12: .double	3.141592653589793
	.Lfloat13: .double	3.141592653589793
	.Lfloat14: .double	3.141592653589793
	.Lfloat15: .double	1e+09
	.Lfloat16: .double	3.141592653589793
	.Lfloat17: .double	1e+09
	.Lfloat18: .double	3141592654
	.Lfloat19: .double	3141592654
	.Lfloat20: .float	1.5e-07
	.Lfloat21: .float	1.5e-07
	.Lfloat22: .float	1.5e-07
	.Lfloat23: .float	0
	.Lfloat24: .float	1.5e-07
	.Lfloat25: .float	0
	.Lfloat26: .float	1.0000001
	.Lfloat27: .float	1.0000001
	.Lfloat28: .float	1.0000001
	.Lfloat29: .float	1
	.Lfloat30: .float	1.0000001
	.Lfloat31: .float	1
