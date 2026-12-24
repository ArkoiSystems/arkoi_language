.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/numeric_literals.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# $03.0 @s32 = 41
	.loc 1 2 0
	mov eax, 41
	# $02.0 @s32 = 41
	mov eax, 41
	# $04.0 @s32 = 41
	.loc 1 4 0
	mov eax, 41
	# $05.0 @s32 = 1
	mov eax, 1
	# $06.0 @s32 = add @s32 41, 1
	mov r10d, 41
	add r10d, 1
	mov eax, r10d
	# $07.0 @s32 = 42
	mov ecx, 42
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
	# $10.0 @s32 = 41
	.loc 1 7 0
	mov eax, 41
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = sub @s32 41, 1
	mov r10d, 41
	sub r10d, 1
	mov eax, r10d
	# $13.0 @s32 = 40
	mov ecx, 40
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
	# $16.0 @s32 = 41
	.loc 1 10 0
	mov eax, 41
	# $17.0 @s32 = -1
	mov eax, -1
	# $18.0 @s32 = sub @s32 41, -1
	mov r10d, 41
	sub r10d, -1
	mov eax, r10d
	# $19.0 @s32 = 42
	mov ecx, 42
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
	# $22.0 @s32 = -1
	.loc 1 13 0
	mov eax, -1
	# $23.0 @s32 = 1
	mov eax, 1
	# $24.0 @s32 = add @s32 -1, 1
	mov r10d, -1
	add r10d, 1
	mov eax, r10d
	# $25.0 @s32 = 0
	mov ecx, 0
	# $26.0 @bool = neq @s32 $24.0, 0
	cmp eax, 0
	setne al
	# if $26.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $28.0 @u8 = 101
	.loc 1 16 0
	mov al, 101
	# $29.0 @s32 = cast @u8 101
	mov r10b, 101
	movzx ecx, r10b
	# $30.0 @s32 = 101
	mov eax, 101
	# $31.0 @bool = neq @s32 $29.0, 101
	cmp ecx, 101
	setne al
	# if $31.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $33.0 @u8 = 46
	.loc 1 19 0
	mov al, 46
	# $34.0 @s32 = cast @u8 46
	mov r10b, 46
	movzx eax, r10b
	# $35.0 @s32 = 46
	mov ecx, 46
	# $36.0 @bool = neq @s32 $34.0, 46
	cmp eax, 46
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $38.0 @u8 = 69
	.loc 1 22 0
	mov al, 69
	# $39.0 @s32 = cast @u8 69
	mov r10b, 69
	movzx ecx, r10b
	# $40.0 @s32 = 69
	mov eax, 69
	# $41.0 @bool = neq @s32 $39.0, 69
	cmp ecx, 69
	setne al
	# if $41.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $44.0 @u32 = 0
	.loc 1 25 0
	mov eax, 0
	# $43.0 @u32 = 0
	mov eax, 0
	# $45.0 @u32 = 0
	.loc 1 26 0
	mov eax, 0
	# $46.0 @u32 = 0
	mov eax, 0
	# $47.0 @bool = neq @u32 0, 0
	mov r10d, 0
	cmp r10d, 0
	setne al
	# if $47.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $49.0 @s32 = 255
	.loc 1 29 0
	mov eax, 255
	# $50.0 @s32 = 10
	mov eax, 10
	# $51.0 @s32 = add @s32 255, 10
	mov r10d, 255
	add r10d, 10
	mov eax, r10d
	# $52.0 @s32 = 15
	mov ecx, 15
	# $53.0 @s32 = add @s32 $51.0, 15
	mov r10d, eax
	add r10d, 15
	mov ecx, r10d
	# $54.0 @s32 = 1000
	mov eax, 1000
	# $55.0 @s32 = 720
	mov eax, 720
	# $56.0 @s32 = sub @s32 1000, 720
	mov r10d, 1000
	sub r10d, 720
	mov eax, r10d
	# $57.0 @bool = neq @s32 $53.0, $56.0
	cmp ecx, eax
	setne al
	# if $57.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $59.0 @u8 = 5
	.loc 1 32 0
	mov al, 5
	# $60.0 @u8 = cast @u8 5
	mov al, 5
	# $61.0 @u8 = 1
	mov cl, 1
	# $62.0 @u8 = sub @u8 $60.0, 1
	mov r10b, al
	sub r10b, 1
	mov cl, r10b
	# $63.0 @u8 = 4
	mov al, 4
	# $64.0 @bool = neq @u8 $62.0, 4
	cmp cl, 4
	setne al
	# if $64.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $66.0 @f64 = 0.1
	.loc 1 36 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $67.0 @f64 = 0.2
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $68.0 @f64 = add @f64 0.1, 0.2
	movsd xmm10, QWORD PTR [rip + .Lfloat2]
	addsd xmm10, QWORD PTR [rip + .Lfloat3]
	movsd xmm9, xmm10
	# $69.0 @f64 = 0.3
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $70.0 @bool = equ @f64 $68.0, 0.3
	ucomisd xmm9, QWORD PTR [rip + .Lfloat5]
	sete al
	setnp r10b
	and al, r10b
	# if $70.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $72.0 @bool = 0
	.loc 1 39 0
	mov cl, 0
	# $73.0 @u8 = 10
	mov al, 10
	# $74.0 @s32 = cast @u8 10
	mov r10b, 10
	movzx edx, r10b
	# $75.0 @s32 = 10
	mov eax, 10
	# $76.0 @bool = neq @s32 $74.0, 10
	cmp edx, 10
	setne al
	# if $76.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# $77.0 @u8 = 0
	.loc 1 39 0
	mov al, 0
	# $78.0 @s32 = cast @u8 0
	mov r10b, 0
	movzx eax, r10b
	# $79.0 @s32 = 0
	mov edx, 0
	# $80.0 @bool = neq @s32 $78.0, 0
	cmp eax, 0
	setne al
	# $72.1 @bool = $72.0
	# if $80.0 then L38 else L40
	test al, al
	jnz .LL38
	jmp .LL40
.LL40:
	# $81.0 @bool = $72.1
	.loc 1 39 0
	mov al, cl
	# if $81.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $83.0 @bool = 0
	.loc 1 42 0
	mov dl, 0
	# $84.0 @u8 = 92
	mov al, 92
	# $85.0 @s32 = cast @u8 92
	mov r10b, 92
	movzx eax, r10b
	# $86.0 @s32 = 92
	mov ecx, 92
	# $87.0 @bool = neq @s32 $85.0, 92
	cmp eax, 92
	setne al
	# if $87.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $88.0 @u8 = 39
	.loc 1 42 0
	mov al, 39
	# $89.0 @s32 = cast @u8 39
	mov r10b, 39
	movzx eax, r10b
	# $90.0 @s32 = 39
	mov ecx, 39
	# $91.0 @bool = neq @s32 $89.0, 39
	cmp eax, 39
	setne al
	# $83.1 @bool = $83.0
	mov cl, dl
	# if $91.0 then L44 else L46
	test al, al
	jnz .LL44
	jmp .LL46
.LL46:
	# $92.0 @bool = $83.1
	.loc 1 42 0
	mov al, cl
	# if $92.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $94.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $95.0 @s32 = $01.13
	# ret $95.0
	ret
.LL41:
	# $93.0 @s32 = 13
	.loc 1 43 0
	mov eax, 13
	# $01.1 @s32 = 13
	mov eax, 13
	# $01.13 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL44:
	# $83.2 @bool = 1
	.loc 1 42 0
	mov al, 1
	# $83.1 @bool = $83.2
	mov cl, al
	# goto L46
	jmp .LL46
.LL35:
	# $82.0 @s32 = 12
	.loc 1 40 0
	mov eax, 12
	# $01.2 @s32 = 12
	mov eax, 12
	# $01.13 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL38:
	# $72.2 @bool = 1
	.loc 1 39 0
	mov al, 1
	# $72.1 @bool = $72.2
	mov cl, al
	# goto L40
	jmp .LL40
.LL32:
	# $71.0 @s32 = 11
	.loc 1 37 0
	mov eax, 11
	# $01.3 @s32 = 11
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL29:
	# $65.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.4 @s32 = 10
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL26:
	# $58.0 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.5 @s32 = 9
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL23:
	# $48.0 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.6 @s32 = 8
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL20:
	# $42.0 @s32 = 7
	.loc 1 23 0
	mov eax, 7
	# $01.7 @s32 = 7
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 20 0
	mov eax, 6
	# $01.8 @s32 = 6
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL14:
	# $32.0 @s32 = 5
	.loc 1 17 0
	mov eax, 5
	# $01.9 @s32 = 5
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL11:
	# $27.0 @s32 = 4
	.loc 1 14 0
	mov eax, 4
	# $01.10 @s32 = 4
	mov eax, 4
	# $01.13 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL8:
	# $21.0 @s32 = 3
	.loc 1 11 0
	mov eax, 3
	# $01.11 @s32 = 3
	mov eax, 3
	# $01.13 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL5:
	# $15.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.12 @s32 = 2
	mov eax, 2
	# $01.13 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.14 @s32 = 1
	mov eax, 1
	# $01.13 @s32 = $01.14
	# goto L1
	jmp .LL1
.size "main", .-"main"

.section .data
	.Lfloat0: .double	0.1
	.Lfloat1: .double	0.2
	.Lfloat2: .double	0.1
	.Lfloat3: .double	0.2
	.Lfloat4: .double	0.3
	.Lfloat5: .double	0.3
