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
	enter 0, 0
	push rbx
	# $02.0 @bool = 1
	.loc 1 3 0
	mov al, 1
	# $03.0 @s32 = cast @bool $02.0
	movzx r10d, al
	mov ebx, r10d
	# $04.0 @f64 = 5
	movsd xmm8, QWORD PTR [float0]
	# arg @f64 $04.0
	# $06.0 @bool = call ok, 1
	movsd xmm0, xmm8
	call ok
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
	# $10.0 @s32 = cast @bool $09.0
	movzx r10d, al
	mov eax, r10d
	# $11.0 @s32 = add @s32 $08.0, $10.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# arg @s32 $11.0
	# $13.0 @f64 = 10.5
	movsd xmm8, QWORD PTR [float1]
	# arg @f64 $13.0
	# $15.0 @f32 = call test1, 2
	mov edi, eax
	movsd xmm0, xmm8
	call test1
	movss xmm9, xmm0
	# $16.0 @f32 = 2.01
	.loc 1 3 0
	movss xmm8, DWORD PTR [float2]
	# $17.0 @f32 = mul @f32 $15.0, $16.0
	movss xmm10, xmm9
	mulss xmm10, xmm8
	movss xmm8, xmm10
	# $18.0 @f32 = 42
	movss xmm9, DWORD PTR [float3]
	# $19.0 @f32 = sub @f32 $17.0, $18.0
	subss xmm8, xmm9
	# $20.0 @u64 = cast @f32 $19.0
	cvttss2si r10, xmm8
	mov rax, r10
	# $01.0 @u64 = $20.0
	# goto L1
	jmp L1
L1:
	# $21.0 @u64 = $01.0
	# ret $21.0
	pop rbx
	leave
	ret
.size main, .-main

.global ok
.type ok, @function
ok:
	enter 0, 0
	# $02.0 @f64 = $foo1.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 6 0
	movsd xmm12, xmm9
	# $04.0 @f64 = 5
	movsd xmm8, QWORD PTR [float4]
	# $05.0 @bool = gth @f64 $03.0, $04.0
	ucomisd xmm12, xmm8
	seta al
	# if $05.0 then L4 else L5
	test al, al
	jnz L4
	jmp L5
L5:
	# $07.0 @f64 = $02.0
	.loc 1 7 0
	movsd xmm12, xmm9
	# $08.0 @f64 = 10
	movsd xmm8, QWORD PTR [float5]
	# $09.0 @bool = goe @f64 $07.0, $08.0
	ucomisd xmm12, xmm8
	setae al
	# if $09.0 then L7 else L8
	test al, al
	jnz L7
	jmp L8
L8:
	# $11.0 @f64 = $02.0
	.loc 1 8 0
	# $12.0 @f64 = 0
	movsd xmm8, QWORD PTR [float6]
	# $13.0 @bool = neq @f64 $11.0, $12.0
	ucomisd xmm9, xmm8
	setne al
	# if $13.0 then L10 else L11
	test al, al
	jnz L10
	jmp L11
L11:
	# $15.0 @f64 = 21
	.loc 1 9 0
	movsd xmm8, QWORD PTR [float7]
	# $02.4 @f64 = $15.0
	# $02.3 @f64 = $02.4
	# goto L12
	jmp L12
L12:
	# $02.2 @f64 = $02.3
	# goto L9
	jmp L9
L9:
	# $02.1 @f64 = $02.2
	# goto L6
	jmp L6
L6:
	# $16.0 @s32 = 4
	.loc 1 10 0
	mov ecx, 4
	# $17.0 @s32 = 2
	mov eax, 2
	# $18.0 @s32 = div @s32 $16.0, $17.0
	mov eax, ecx
	idiv eax
	# arg @s32 $18.0
	# $20.0 @f64 = $02.1
	# arg @f64 $20.0
	# $22.0 @f32 = call test2, 2
	mov edi, eax
	movsd xmm0, xmm8
	call test2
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
	# goto L3
	jmp L3
L3:
	# $24.0 @bool = $01.0
	# ret $24.0
	leave
	ret
L10:
	# $14.0 @f64 = 10
	.loc 1 8 0
	movsd xmm8, QWORD PTR [float8]
	# $02.5 @f64 = $14.0
	# $02.3 @f64 = $02.5
	# goto L12
	jmp L12
L7:
	# $10.0 @f64 = 20
	.loc 1 7 0
	movsd xmm8, QWORD PTR [float9]
	# $02.6 @f64 = $10.0
	# $02.2 @f64 = $02.6
	# goto L9
	jmp L9
L4:
	# $06.0 @f64 = 0
	.loc 1 6 0
	movsd xmm8, QWORD PTR [float10]
	# $02.7 @f64 = $06.0
	# $02.1 @f64 = $02.7
	# goto L6
	jmp L6
.size ok, .-ok

.global test1
.type test1, @function
test1:
	# $02.0 @s32 = $foo2.0
	mov ecx, edi
	# $03.0 @f64 = $bar.0
	movsd xmm12, xmm0
	# $05.0 @f32 = 0
	.loc 1 13 0
	movss xmm8, DWORD PTR [float11]
	# $04.0 @f32 = $05.0
	# $06.0 @s32 = $02.0
	.loc 1 14 0
	mov eax, ecx
	# $07.0 @f64 = cast @s32 $06.0
	cvtsi2sd xmm10, eax
	movsd xmm9, xmm10
	# $08.0 @f64 = $03.0
	movsd xmm8, xmm12
	# $09.0 @bool = loe @f64 $07.0, $08.0
	ucomisd xmm9, xmm8
	setbe al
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
	# $04.3 @f32 = $30.0
	# $04.2 @f32 = $04.3
	# goto L20
	jmp L20
L20:
	# $04.1 @f32 = $04.2
	# goto L17
	jmp L17
L17:
	# $31.0 @f32 = $04.1
	.loc 1 17 0
	# $01.0 @f32 = $31.0
	# goto L14
	jmp L14
L14:
	# $32.0 @f32 = $01.0
	movss xmm0, xmm8
	# ret $32.0
	ret
L18:
	# $24.0 @s32 = $02.0
	.loc 1 15 0
	mov eax, ecx
	# $25.0 @f32 = cast @s32 $24.0
	cvtsi2ss xmm10, eax
	movss xmm8, xmm10
	# $04.4 @f32 = $25.0
	# $04.2 @f32 = $04.4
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
	# $04.1 @f32 = $04.5
	# goto L17
	jmp L17
.size test1, .-test1

.global test2
.type test2, @function
test2:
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
	ucomisd xmm9, xmm12
	setb al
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
	# $03.2 @f64 = $16.0
	movsd xmm9, xmm8
	# goto L25
	jmp L25
L25:
	# $17.0 @f64 = $03.2
	.loc 1 22 0
	movsd xmm8, xmm9
	# $18.0 @f32 = cast @f64 $17.0
	cvtsd2ss xmm8, xmm8
	# $01.1 @f32 = $18.0
	# $03.1 @f64 = $03.2
	# $01.0 @f32 = $01.1
	# goto L22
	jmp L22
L22:
	# $19.0 @f32 = $01.0
	movss xmm0, xmm8
	# ret $19.0
	ret
L23:
	# $08.0 @f64 = $03.0
	.loc 1 20 0
	movsd xmm9, xmm8
	# $09.0 @s32 = $02.0
	mov eax, ecx
	# $10.0 @f64 = cast @s32 $09.0
	cvtsi2sd xmm10, eax
	movsd xmm12, xmm10
	# $11.0 @f64 = mul @f64 $08.0, $10.0
	mulsd xmm9, xmm12
	# $12.0 @f32 = cast @f64 $11.0
	cvtsd2ss xmm9, xmm9
	# $01.2 @f32 = $12.0
	movss xmm12, xmm9
	# $03.1 @f64 = $03.0
	movsd xmm9, xmm8
	# $01.0 @f32 = $01.2
	movss xmm8, xmm12
	# goto L22
	jmp L22
.size test2, .-test2

.section .data
	float0: .double	5.000000
	float1: .double	10.500000
	float2: .float	2.010000
	float3: .float	42.000000
	float4: .double	5.000000
	float5: .double	10.000000
	float6: .double	0.000000
	float7: .double	21.000000
	float8: .double	10.000000
	float9: .double	20.000000
	float10: .double	0.000000
	float11: .float	0.000000
