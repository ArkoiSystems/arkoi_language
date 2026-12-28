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
	# $04.0 @bool = neq @s32 $02.0, 0
	.loc 1 2 0
	cmp eax, 0
	# if $04.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s32 = call[arkoi] singles, 0
	.loc 1 4 0
	call "arkoi_singles"
	# $08.0 @bool = neq @s32 $06.0, 0
	.loc 1 4 0
	cmp eax, 0
	# if $08.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# $01.0 @s32 = 0
	.loc 1 6 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.2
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
	# $06.0 @bool = equ @f64 1e-07, 0
	.loc 1 11 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat1]
	# if $06.0 then L10 else L11
	jp .LL11
	je .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $12.0 @bool = equ @f64 1.0000001, 1
	.loc 1 14 0
	movsd xmm10, QWORD PTR [rip + .Lfloat2]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat3]
	# if $12.0 then L13 else L14
	jp .LL14
	je .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $18.0 @f64 = mul @f64 3.141592653589793, 1e+09
	.loc 1 17 0
	movsd xmm10, QWORD PTR [rip + .Lfloat4]
	mulsd xmm10, QWORD PTR [rip + .Lfloat5]
	movsd xmm8, xmm10
	# $20.0 @bool = gth @f64 $18.0, 3141592654
	ucomisd xmm8, QWORD PTR [rip + .Lfloat6]
	# if $20.0 then L16 else L17
	ja .LL16
	jmp .LL17
.LL17:
	# $01.0 @s32 = 0
	.loc 1 19 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L9
	jmp .LL9
.LL9:
	# ret $01.3
	ret
.LL16:
	# $01.1 @s32 = 3
	.loc 1 18 0
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L9
	jmp .LL9
.LL13:
	# $01.2 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L9
	jmp .LL9
.LL10:
	# $01.4 @s32 = 1
	.loc 1 12 0
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L9
	jmp .LL9
.size "arkoi_doubles", .-"arkoi_doubles"

.global "arkoi_singles"
.type "arkoi_singles", @function
"arkoi_singles":
	# $06.0 @bool = equ @f32 1.5e-07, 0
	.loc 1 23 0
	movss xmm10, DWORD PTR [rip + .Lfloat7]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat8]
	# if $06.0 then L21 else L22
	jp .LL22
	je .LL21
	jmp .LL22
.LL22:
	# goto L23
	jmp .LL23
.LL23:
	# $12.0 @bool = equ @f32 1.0000001, 1
	.loc 1 26 0
	movss xmm10, DWORD PTR [rip + .Lfloat9]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat10]
	# if $12.0 then L24 else L25
	jp .LL25
	je .LL24
	jmp .LL25
.LL25:
	# $01.0 @s32 = 0
	.loc 1 28 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L20
	jmp .LL20
.LL20:
	# ret $01.2
	ret
.LL24:
	# $01.1 @s32 = 5
	.loc 1 27 0
	mov eax, 5
	# $01.2 @s32 = $01.1
	# goto L20
	jmp .LL20
.LL21:
	# $01.3 @s32 = 4
	.loc 1 24 0
	mov eax, 4
	# $01.2 @s32 = $01.3
	# goto L20
	jmp .LL20
.size "arkoi_singles", .-"arkoi_singles"

.section .data
	.Lfloat0: .double	1e-07
	.Lfloat1: .double	0
	.Lfloat2: .double	1.0000001
	.Lfloat3: .double	1
	.Lfloat4: .double	3.141592653589793
	.Lfloat5: .double	1e+09
	.Lfloat6: .double	3141592654
	.Lfloat7: .float	1.5e-07
	.Lfloat8: .float	0
	.Lfloat9: .float	1.0000001
	.Lfloat10: .float	1
