.intel_syntax noprefix
.file 1 "example/test/test.ark"

.section .text
.global _start
_start:
	call main
	mov rdi, rax
	mov rax, 60
	syscall

.global main
.type main, @function
main:
	enter 8, 0
	push rbx
	# $02.0 @bool = 1
	.loc 1 3 0
	mov al, 1
	# $03.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov ebx, r10d
	# $04.0 @f64 = 5
	movsd xmm8, QWORD PTR [float0]
	# arg @f64 5
	# $06.0 @bool = call ok, 1
	movsd xmm0, QWORD PTR [float1]
	call arkoi_ok
	# $07.0 @s32 = cast @bool $06.0
	.loc 1 3 0
	movzx r10d, al
	mov eax, r10d
	# $08.0 @s32 = mul @s32 $03.0, $07.0
	mov r10d, ebx
	imul r10d, eax
	mov ecx, r10d
	# $09.0 @bool = 1
	mov al, 1
	# $10.0 @s32 = cast @bool 1
	mov r10b, 1
	movzx r10d, r10b
	mov eax, r10d
	# $11.0 @s32 = add @s32 $08.0, $10.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $12.0 @f64 = 10.5
	movsd xmm8, QWORD PTR [float2]
	# arg @s32 $11.0
	# arg @f64 10.5
	# $15.0 @f32 = call test1, 2
	mov edi, eax
	movsd xmm0, QWORD PTR [float3]
	call arkoi_test1
	movss xmm9, xmm0
	# $16.0 @f32 = 2.01
	.loc 1 3 0
	movss xmm8, DWORD PTR [float4]
	# $17.0 @f32 = mul @f32 $15.0, 2.01
	movss xmm10, xmm9
	mulss xmm10, DWORD PTR [float5]
	movss xmm8, xmm10
	# $18.0 @f32 = 42
	movss xmm9, DWORD PTR [float6]
	# $19.0 @f32 = sub @f32 $17.0, 42
	subss xmm8, DWORD PTR [float7]
	# $20.0 @u64 = cast @f32 $19.0
	movss xmm10, xmm8
	ucomiss xmm10, DWORD PTR [float8]
	jae .L0
	cvttss2si r10, xmm10
	jmp .L1
.L0:
	subss xmm10, DWORD PTR [float8]
	cvttss2si r10, xmm10
	btc r10, 63
.L1:
	mov rax, r10
	# $01.0 @u64 = $20.0
	# $21.0 @u64 = $01.0
	# ret $21.0
	pop rbx
	leave
	ret
.size main, .-main

.global arkoi_ok
.type arkoi_ok, @function
arkoi_ok:
	enter 0, 0
	# $02.0 @f64 = $foo1.0
	movsd xmm12, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 6 0
	movsd xmm8, xmm12
	# $04.0 @f64 = 5
	movsd xmm9, QWORD PTR [float9]
	# $05.0 @bool = gth @f64 $03.0, 5
	ucomisd xmm8, QWORD PTR [float10]
	seta al
	# if $05.0 then L4 else L5
	test al, al
	jnz L4
	jmp L5
L5:
	# $07.0 @f64 = $02.0
	.loc 1 7 0
	movsd xmm9, xmm12
	# $08.0 @f64 = 10
	movsd xmm8, QWORD PTR [float11]
	# $09.0 @bool = goe @f64 $07.0, 10
	ucomisd xmm9, QWORD PTR [float12]
	setae al
	# if $09.0 then L7 else L8
	test al, al
	jnz L7
	jmp L8
L8:
	# $11.0 @f64 = $02.0
	.loc 1 8 0
	movsd xmm9, xmm12
	# $12.0 @f64 = 0
	movsd xmm8, QWORD PTR [float13]
	# $13.0 @bool = neq @f64 $11.0, 0
	ucomisd xmm9, QWORD PTR [float14]
	setne al
	setp r10b
	or al, r10b
	# if $13.0 then L10 else L11
	test al, al
	jnz L10
	jmp L11
L11:
	# $15.0 @f64 = 21
	.loc 1 9 0
	movsd xmm8, QWORD PTR [float15]
	# $02.1 @f64 = 21
	movsd xmm8, QWORD PTR [float16]
	# $02.2 @f64 = $02.1
	# goto L12
	jmp L12
L12:
	# $02.4 @f64 = $02.2
	# goto L9
	jmp L9
L9:
	# $02.6 @f64 = $02.4
	# goto L6
	jmp L6
L6:
	# $16.0 @s32 = 4
	.loc 1 10 0
	mov eax, 4
	# $17.0 @s32 = 2
	mov eax, 2
	# $18.0 @s32 = div @s32 4, 2
	mov r10, rax
	mov r11, rdx
	mov eax, 4
	cdq
	idiv DWORD PTR [int17]
	mov rdx, r11
	# $19.0 @f64 = $02.6
	# arg @s32 $18.0
	# arg @f64 $19.0
	# $22.0 @f32 = call test2, 2
	mov edi, eax
	movsd xmm0, xmm8
	call arkoi_test2
	movss xmm8, xmm0
	# $23.0 @bool = cast @f32 $22.0
	.loc 1 10 0
	xorps xmm11, xmm11
	ucomiss xmm11, xmm8
	setne r10b
	setp r11b
	or r10b, r11b
	mov al, r10b
	# $01.0 @bool = $23.0
	# $24.0 @bool = $01.0
	# ret $24.0
	leave
	ret
L10:
	# $14.0 @f64 = 10
	.loc 1 8 0
	movsd xmm8, QWORD PTR [float18]
	# $02.3 @f64 = 10
	movsd xmm8, QWORD PTR [float19]
	# $02.2 @f64 = $02.3
	# goto L12
	jmp L12
L7:
	# $10.0 @f64 = 20
	.loc 1 7 0
	movsd xmm8, QWORD PTR [float20]
	# $02.5 @f64 = 20
	movsd xmm8, QWORD PTR [float21]
	# $02.4 @f64 = $02.5
	# goto L9
	jmp L9
L4:
	# $06.0 @f64 = 0
	.loc 1 6 0
	movsd xmm8, QWORD PTR [float22]
	# $02.7 @f64 = 0
	movsd xmm8, QWORD PTR [float23]
	# $02.6 @f64 = $02.7
	# goto L6
	jmp L6
.size arkoi_ok, .-arkoi_ok

.global arkoi_test1
.type arkoi_test1, @function
arkoi_test1:
	# $02.0 @s32 = $foo2.0
	mov ecx, edi
	# $03.0 @f64 = $bar.0
	movsd xmm12, xmm0
	# $05.0 @f32 = 0
	.loc 1 13 0
	movss xmm8, DWORD PTR [float24]
	# $04.0 @f32 = 0
	movss xmm8, DWORD PTR [float25]
	# $06.0 @s32 = $02.0
	.loc 1 14 0
	mov eax, ecx
	# $07.0 @f64 = cast @s32 $06.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $08.0 @f64 = $03.0
	movsd xmm8, xmm12
	# $09.0 @bool = loe @f64 $07.0, $08.0
	ucomisd xmm8, xmm9
	setae al
	# if $09.0 then L15 else L16
	test al, al
	jnz L15
	jmp L16
L16:
	# $20.0 @s32 = $02.0
	.loc 1 15 0
	mov eax, ecx
	# $21.0 @f64 = cast @s32 $20.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $22.0 @f64 = $03.0
	movsd xmm9, xmm12
	# $23.0 @bool = equ @f64 $21.0, $22.0
	ucomisd xmm8, xmm9
	sete al
	setnp r10b
	and al, r10b
	# if $23.0 then L18 else L19
	test al, al
	jnz L18
	jmp L19
L19:
	# $26.0 @s32 = $02.0
	.loc 1 16 0
	mov eax, ecx
	# $27.0 @f64 = cast @s32 $26.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $28.0 @f64 = $03.0
	movsd xmm8, xmm12
	# $29.0 @f64 = mul @f64 $27.0, $28.0
	movsd xmm10, xmm9
	mulsd xmm10, xmm8
	movsd xmm8, xmm10
	# $30.0 @f32 = cast @f64 $29.0
	cvtsd2ss xmm8, xmm8
	# $04.1 @f32 = $30.0
	# $04.2 @f32 = $04.1
	# goto L20
	jmp L20
L20:
	# $04.4 @f32 = $04.2
	# goto L17
	jmp L17
L17:
	# $31.0 @f32 = $04.4
	.loc 1 17 0
	# $01.0 @f32 = $31.0
	# $32.0 @f32 = $01.0
	# ret $32.0
	movss xmm0, xmm8
	ret
L18:
	# $24.0 @s32 = $02.0
	.loc 1 15 0
	mov eax, ecx
	# $25.0 @f32 = cast @s32 $24.0
	cvtsi2ss xmm10, eax
	movss xmm8, xmm10
	# $04.3 @f32 = $25.0
	# $04.2 @f32 = $04.3
	# goto L20
	jmp L20
L15:
	# $10.0 @f64 = $03.0
	.loc 1 14 0
	movsd xmm9, xmm12
	# $11.0 @s32 = $02.0
	mov eax, ecx
	# $12.0 @f64 = cast @s32 $11.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $13.0 @f64 = mul @f64 $10.0, $12.0
	mulsd xmm9, xmm8
	# $14.0 @s32 = $02.0
	mov edx, ecx
	# $15.0 @s32 = $02.0
	mov eax, ecx
	# $16.0 @bool = lth @s32 $14.0, $15.0
	cmp edx, eax
	setl al
	# $17.0 @f64 = cast @bool $16.0
	movzx r10d, al
	cvtsi2sd xmm10, r10d
	movsd xmm8, xmm10
	# $18.0 @f64 = add @f64 $13.0, $17.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $19.0 @f32 = cast @f64 $18.0
	cvtsd2ss xmm8, xmm8
	# $04.5 @f32 = $19.0
	# $04.4 @f32 = $04.5
	# goto L17
	jmp L17
.size arkoi_test1, .-arkoi_test1

.global arkoi_test2
.type arkoi_test2, @function
arkoi_test2:
	# $02.0 @s32 = $foo2.0
	mov ecx, edi
	# $03.0 @f64 = $bar.0
	movsd xmm8, xmm0
	# $04.0 @s32 = $02.0
	.loc 1 20 0
	mov eax, ecx
	# $05.0 @f64 = cast @s32 $04.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $06.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $07.0 @bool = lth @f64 $05.0, $06.0
	ucomisd xmm12, xmm9
	seta al
	# if $07.0 then L23 else L24
	test al, al
	jnz L23
	jmp L24
L24:
	# $13.0 @s32 = $02.0
	.loc 1 21 0
	mov eax, ecx
	# $14.0 @f64 = cast @s32 $13.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $15.0 @f64 = $03.0
	# $16.0 @f64 = mul @f64 $14.0, $15.0
	movsd xmm10, xmm9
	mulsd xmm10, xmm8
	movsd xmm8, xmm10
	# $03.1 @f64 = $16.0
	# $17.0 @f64 = $03.1
	.loc 1 22 0
	# $18.0 @f32 = cast @f64 $17.0
	cvtsd2ss xmm8, xmm8
	# $01.0 @f32 = $18.0
	# $01.1 @f32 = $01.0
	# goto L22
	jmp L22
L22:
	# $19.0 @f32 = $01.1
	# ret $19.0
	movss xmm0, xmm8
	ret
L23:
	# $08.0 @f64 = $03.0
	.loc 1 20 0
	# $09.0 @s32 = $02.0
	mov eax, ecx
	# $10.0 @f64 = cast @s32 $09.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $11.0 @f64 = mul @f64 $08.0, $10.0
	mulsd xmm8, xmm9
	# $12.0 @f32 = cast @f64 $11.0
	cvtsd2ss xmm8, xmm8
	# $01.2 @f32 = $12.0
	# $01.1 @f32 = $01.2
	# goto L22
	jmp L22
.size arkoi_test2, .-arkoi_test2

.section .data
	float0: .double	5
	float1: .double	5
	float2: .double	10.5
	float3: .double	10.5
	float4: .float	2.01
	float5: .float	2.01
	float6: .float	42
	float7: .float	42
	float8: .float	9.223372e+18
	float9: .double	5
	float10: .double	5
	float11: .double	10
	float12: .double	10
	float13: .double	0
	float14: .double	0
	float15: .double	21
	float16: .double	21
	int17: .long	2
	float18: .double	10
	float19: .double	10
	float20: .double	20
	float21: .double	20
	float22: .double	0
	float23: .double	0
	float24: .float	0
	float25: .float	0
