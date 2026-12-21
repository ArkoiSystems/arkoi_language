.intel_syntax noprefix
.file 1 "example/cc/cc.ark"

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
	# $02.0 @f32 = 0
	.loc 1 3 0
	movss xmm8, DWORD PTR [float0]
	# $03.0 @f32 = 2
	movss xmm8, DWORD PTR [float1]
	# $04.0 @f32 = 3
	movss xmm8, DWORD PTR [float2]
	# $05.0 @u32 = 4
	mov eax, 4
	# $06.0 @u32 = 5
	mov eax, 5
	# $07.0 @u32 = 6
	mov eax, 6
	# $08.0 @u32 = 7
	mov eax, 7
	# $09.0 @u32 = 8
	mov eax, 8
	# arg @f32 0
	# arg @f32 2
	# arg @f32 3
	# arg @u32 4
	# arg @u32 5
	# arg @u32 6
	# arg @u32 7
	# arg @u32 8
	# $18.0 @u64 = call calling_convention, 8
	movss xmm0, DWORD PTR [float3]
	movss xmm1, DWORD PTR [float4]
	movss xmm2, DWORD PTR [float5]
	mov edi, 4
	mov esi, 5
	mov edx, 6
	mov ecx, 7
	mov r8d, 8
	call arkoi_calling_convention
	# $19.0 @u32 = cast @u64 $18.0
	.loc 1 3 0
	mov r10, rax
	mov eax, r10d
	# $01.0 @u32 = $19.0
	# $20.0 @u32 = $01.0
	# ret $20.0
	leave
	ret
.size main, .-main

.global arkoi_calling_convention
.type arkoi_calling_convention, @function
arkoi_calling_convention:
	# $02.0 @f32 = $a.0
	movss xmm12, xmm0
	# $03.0 @f32 = $b.0
	movss xmm9, xmm1
	# $04.0 @f32 = $c.0
	movss xmm8, xmm2
	# $05.0 @u32 = $d.0
	mov eax, edi
	# $06.0 @u32 = $e.0
	mov eax, esi
	# $07.0 @u32 = $f.0
	mov eax, edx
	# $08.0 @u32 = $g.0
	mov eax, ecx
	# $09.0 @u32 = $h.0
	mov eax, r8d
	# $10.0 @bool = 0
	.loc 1 6 0
	mov cl, 0
	# $11.0 @bool = 0
	mov al, 0
	# $12.0 @f32 = $02.0
	# $13.0 @bool = cast @f32 $12.0
	xorps xmm11, xmm11
	ucomiss xmm11, xmm12
	setne r10b
	setp r11b
	or r10b, r11b
	mov dl, r10b
	# $11.1 @bool = $11.0
	mov sil, al
	# if $13.0 then L8 else L9
	test dl, dl
	jnz L8
	jmp L9
L9:
	# $16.0 @bool = $11.1
	.loc 1 6 0
	mov al, sil
	# if $16.0 then L4 else L5
	test al, al
	jnz L4
	jmp L5
L5:
	# $17.0 @f32 = $04.0
	.loc 1 6 0
	# $18.0 @bool = cast @f32 $17.0
	xorps xmm11, xmm11
	ucomiss xmm11, xmm8
	setne r10b
	setp r11b
	or r10b, r11b
	mov al, r10b
	# $10.1 @bool = $10.0
	# if $18.0 then L4 else L6
	test al, al
	jnz L4
	jmp L6
L6:
	# $19.0 @bool = $10.1
	.loc 1 6 0
	mov al, cl
	# $20.0 @u64 = cast @bool $19.0
	movzx r10, al
	mov rax, r10
	# $01.0 @u64 = $20.0
	# $21.0 @u64 = $01.0
	# ret $21.0
	ret
L4:
	# $10.2 @bool = 1
	.loc 1 6 0
	mov al, 1
	# $10.1 @bool = $10.2
	mov cl, al
	# goto L6
	jmp L6
L8:
	# $14.0 @f32 = $03.0
	.loc 1 6 0
	# $15.0 @bool = cast @f32 $14.0
	xorps xmm11, xmm11
	ucomiss xmm11, xmm9
	setne r10b
	setp r11b
	or r10b, r11b
	mov dl, r10b
	# $11.1 @bool = $11.0
	mov sil, al
	# if $15.0 then L7 else L9
	test dl, dl
	jnz L7
	jmp L9
L7:
	# $11.2 @bool = 1
	.loc 1 6 0
	mov al, 1
	# $11.1 @bool = $11.2
	mov sil, al
	# goto L9
	jmp L9
.size arkoi_calling_convention, .-arkoi_calling_convention

.section .data
	float0: .float	0
	float1: .float	2
	float2: .float	3
	float3: .float	0
	float4: .float	2
	float5: .float	3
