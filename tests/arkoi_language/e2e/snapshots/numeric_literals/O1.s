.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/numeric_literals.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# $02.0 @s32 = 41
	.loc 1 2 0
	mov ecx, 41
	# $06.0 @s32 = add @s32 41, 1
	.loc 1 4 0
	mov r10d, 41
	add r10d, 1
	mov eax, r10d
	# $08.0 @bool = neq @s32 $06.0, 42
	cmp eax, 42
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $12.0 @s32 = sub @s32 $02.0, 1
	.loc 1 7 0
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# $14.0 @bool = neq @s32 $12.0, 40
	cmp eax, 40
	setne al
	# if $14.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $18.0 @s32 = sub @s32 $02.0, -1
	.loc 1 10 0
	mov r10d, ecx
	sub r10d, -1
	mov eax, r10d
	# $20.0 @bool = neq @s32 $18.0, 42
	cmp eax, 42
	setne al
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $26.0 @s32 = add @s32 -1, 1
	.loc 1 13 0
	mov r10d, -1
	add r10d, 1
	mov eax, r10d
	# $29.0 @bool = neq @s32 $26.0, 0
	cmp eax, 0
	setne al
	# if $29.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $35.0 @bool = neq @s32 101, 101
	.loc 1 16 0
	mov r10d, 101
	cmp r10d, 101
	setne al
	# if $35.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $41.0 @bool = neq @s32 46, 46
	.loc 1 19 0
	mov r10d, 46
	cmp r10d, 46
	setne al
	# if $41.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $47.0 @bool = neq @s32 69, 69
	.loc 1 22 0
	mov r10d, 69
	cmp r10d, 69
	setne al
	# if $47.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $53.0 @bool = neq @u32 0, 0
	.loc 1 26 0
	mov r10d, 0
	cmp r10d, 0
	setne al
	# if $53.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $59.0 @s32 = add @s32 255, 10
	.loc 1 29 0
	mov r10d, 255
	add r10d, 10
	mov eax, r10d
	# $62.0 @s32 = add @s32 $59.0, 15
	add eax, 15
	# $67.0 @s32 = sub @s32 1000, 720
	mov r10d, 1000
	sub r10d, 720
	mov ecx, r10d
	# $68.0 @bool = neq @s32 $62.0, $67.0
	cmp eax, ecx
	setne al
	# if $68.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $75.0 @s32 = sub @s32 5, 1
	.loc 1 32 0
	mov r10d, 5
	sub r10d, 1
	mov eax, r10d
	# $77.0 @bool = neq @s32 $75.0, 4
	cmp eax, 4
	setne al
	# if $77.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $81.0 @f64 = add @f64 0.1, 0.2
	.loc 1 36 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	addsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $83.0 @bool = equ @f64 $81.0, 0.3
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	sete al
	setnp r10b
	and al, r10b
	# if $83.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $85.0 @bool = 0
	.loc 1 39 0
	mov cl, 0
	# $90.0 @bool = neq @s32 10, 10
	mov r10d, 10
	cmp r10d, 10
	setne al
	# if $90.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# $95.0 @bool = neq @s32 0, 0
	.loc 1 39 0
	mov r10d, 0
	cmp r10d, 0
	setne dl
	# $85.1 @bool = $85.0
	mov al, cl
	# if $95.0 then L38 else L40
	test dl, dl
	jnz .LL38
	jmp .LL40
.LL40:
	# if $85.1 then L35 else L36
	.loc 1 39 0
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $98.0 @bool = 0
	.loc 1 42 0
	mov cl, 0
	# $103.0 @bool = neq @s32 92, 92
	mov r10d, 92
	cmp r10d, 92
	setne al
	# if $103.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $108.0 @bool = neq @s32 39, 39
	.loc 1 42 0
	mov r10d, 39
	cmp r10d, 39
	setne al
	# $98.1 @bool = $98.0
	# if $108.0 then L44 else L46
	test al, al
	jnz .LL44
	jmp .LL46
.LL46:
	# if $98.1 then L41 else L42
	.loc 1 42 0
	test cl, cl
	jnz .LL41
	jmp .LL42
.LL42:
	# $01.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.13
	ret
.LL41:
	# $01.1 @s32 = 13
	.loc 1 43 0
	mov eax, 13
	# $01.13 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL44:
	# $98.2 @bool = 1
	.loc 1 42 0
	mov al, 1
	# $98.1 @bool = $98.2
	mov cl, al
	# goto L46
	jmp .LL46
.LL35:
	# $01.2 @s32 = 12
	.loc 1 40 0
	mov eax, 12
	# $01.13 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL38:
	# $85.2 @bool = 1
	.loc 1 39 0
	mov al, 1
	# $85.1 @bool = $85.2
	# goto L40
	jmp .LL40
.LL32:
	# $01.3 @s32 = 11
	.loc 1 37 0
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL29:
	# $01.4 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL26:
	# $01.5 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL23:
	# $01.6 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL20:
	# $01.7 @s32 = 7
	.loc 1 23 0
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL17:
	# $01.8 @s32 = 6
	.loc 1 20 0
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL14:
	# $01.9 @s32 = 5
	.loc 1 17 0
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL11:
	# $01.10 @s32 = 4
	.loc 1 14 0
	mov eax, 4
	# $01.13 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL8:
	# $01.11 @s32 = 3
	.loc 1 11 0
	mov eax, 3
	# $01.13 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL5:
	# $01.12 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.13 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL2:
	# $01.14 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.13 @s32 = $01.14
	# goto L1
	jmp .LL1
.size "main", .-"main"

.section .data
	.Lfloat0: .double	0.1
	.Lfloat1: .double	0.2
	.Lfloat2: .double	0.3
