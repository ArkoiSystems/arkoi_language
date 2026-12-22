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
	mov ecx, 41
	# $04.0 @s32 = 41
	.loc 1 4 0
	mov eax, 41
	# $05.0 @s32 = 1
	mov eax, 1
	# $06.0 @s32 = add @s32 41, 1
	mov r10d, 41
	add r10d, 1
	mov edx, r10d
	# $07.0 @s32 = 42
	mov eax, 42
	# $08.0 @bool = neq @s32 $06.0, 42
	cmp edx, 42
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @s32 = $02.0
	.loc 1 7 0
	mov eax, ecx
	# $11.0 @s32 = 1
	mov edx, 1
	# $12.0 @s32 = sub @s32 $10.0, 1
	sub eax, 1
	# $13.0 @s32 = 40
	mov edx, 40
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
	# $16.0 @s32 = $02.0
	.loc 1 10 0
	# $17.0 @s32 = -1
	mov eax, -1
	# $18.0 @s32 = sub @s32 $16.0, -1
	sub ecx, -1
	# $19.0 @s32 = 42
	mov eax, 42
	# $20.0 @bool = neq @s32 $18.0, 42
	cmp ecx, 42
	setne al
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $22.0 @s8 = -1
	.loc 1 13 0
	mov al, -1
	# $23.0 @s32 = cast @s8 -1
	mov r10b, -1
	movsx ecx, r10b
	# $24.0 @s8 = 1
	mov al, 1
	# $25.0 @s32 = cast @s8 1
	mov r10b, 1
	movsx eax, r10b
	# $26.0 @s32 = add @s32 $23.0, $25.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $27.0 @s8 = 0
	mov cl, 0
	# $28.0 @s32 = cast @s8 0
	mov r10b, 0
	movsx ecx, r10b
	# $29.0 @bool = neq @s32 $26.0, $28.0
	cmp eax, ecx
	setne al
	# if $29.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $31.0 @u8 = 101
	.loc 1 16 0
	mov al, 101
	# $32.0 @s32 = cast @u8 101
	mov r10b, 101
	movzx ecx, r10b
	# $33.0 @s8 = 101
	mov al, 101
	# $34.0 @s32 = cast @s8 101
	mov r10b, 101
	movsx eax, r10b
	# $35.0 @bool = neq @s32 $32.0, $34.0
	cmp ecx, eax
	setne al
	# if $35.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $37.0 @u8 = 46
	.loc 1 19 0
	mov al, 46
	# $38.0 @s32 = cast @u8 46
	mov r10b, 46
	movzx ecx, r10b
	# $39.0 @s8 = 46
	mov al, 46
	# $40.0 @s32 = cast @s8 46
	mov r10b, 46
	movsx eax, r10b
	# $41.0 @bool = neq @s32 $38.0, $40.0
	cmp ecx, eax
	setne al
	# if $41.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $43.0 @u8 = 69
	.loc 1 22 0
	mov al, 69
	# $44.0 @s32 = cast @u8 69
	mov r10b, 69
	movzx eax, r10b
	# $45.0 @s8 = 69
	mov cl, 69
	# $46.0 @s32 = cast @s8 69
	mov r10b, 69
	movsx ecx, r10b
	# $47.0 @bool = neq @s32 $44.0, $46.0
	cmp eax, ecx
	setne al
	# if $47.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $50.0 @u32 = 0
	.loc 1 25 0
	mov eax, 0
	# $49.0 @u32 = 0
	mov eax, 0
	# $51.0 @u32 = 0
	.loc 1 26 0
	mov eax, 0
	# $52.0 @u32 = 0
	mov eax, 0
	# $53.0 @bool = neq @u32 0, 0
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
	# $55.0 @s16 = 255
	.loc 1 29 0
	mov ax, 255
	# $56.0 @s32 = cast @s16 255
	mov r10w, 255
	movsx eax, r10w
	# $57.0 @s8 = 10
	mov cl, 10
	# $58.0 @s32 = cast @s8 10
	mov r10b, 10
	movsx ecx, r10b
	# $59.0 @s32 = add @s32 $56.0, $58.0
	add eax, ecx
	# $60.0 @s8 = 15
	mov cl, 15
	# $61.0 @s32 = cast @s8 15
	mov r10b, 15
	movsx ecx, r10b
	# $62.0 @s32 = add @s32 $59.0, $61.0
	mov r10d, eax
	add r10d, ecx
	mov edx, r10d
	# $63.0 @s16 = 1000
	mov ax, 1000
	# $64.0 @s32 = cast @s16 1000
	mov r10w, 1000
	movsx ecx, r10w
	# $65.0 @s16 = 720
	mov ax, 720
	# $66.0 @s32 = cast @s16 720
	mov r10w, 720
	movsx eax, r10w
	# $67.0 @s32 = sub @s32 $64.0, $66.0
	mov r10d, ecx
	sub r10d, eax
	mov eax, r10d
	# $68.0 @bool = neq @s32 $62.0, $67.0
	cmp edx, eax
	setne al
	# if $68.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $70.0 @u8 = 5
	.loc 1 32 0
	mov al, 5
	# $71.0 @u8 = cast @u8 5
	mov al, 5
	# $72.0 @s32 = cast @u8 $71.0
	movzx eax, al
	# $73.0 @u8 = 1
	mov cl, 1
	# $74.0 @s32 = cast @u8 1
	mov r10b, 1
	movzx ecx, r10b
	# $75.0 @s32 = sub @s32 $72.0, $74.0
	mov r10d, eax
	sub r10d, ecx
	mov ecx, r10d
	# $76.0 @s32 = 4
	mov eax, 4
	# $77.0 @bool = neq @s32 $75.0, 4
	cmp ecx, 4
	setne al
	# if $77.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $79.0 @f64 = 0.1
	.loc 1 36 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $80.0 @f64 = 0.2
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $81.0 @f64 = add @f64 0.1, 0.2
	movsd xmm10, QWORD PTR [rip + .Lfloat2]
	addsd xmm10, QWORD PTR [rip + .Lfloat3]
	movsd xmm9, xmm10
	# $82.0 @f64 = 0.3
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $83.0 @bool = equ @f64 $81.0, 0.3
	ucomisd xmm9, QWORD PTR [rip + .Lfloat5]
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
	mov dl, 0
	# $86.0 @u8 = 10
	mov al, 10
	# $87.0 @s32 = cast @u8 10
	mov r10b, 10
	movzx ecx, r10b
	# $88.0 @s8 = 10
	mov al, 10
	# $89.0 @s32 = cast @s8 10
	mov r10b, 10
	movsx eax, r10b
	# $90.0 @bool = neq @s32 $87.0, $89.0
	cmp ecx, eax
	setne al
	# if $90.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# $91.0 @u8 = 0
	.loc 1 39 0
	mov al, 0
	# $92.0 @s32 = cast @u8 0
	mov r10b, 0
	movzx ecx, r10b
	# $93.0 @s8 = 0
	mov al, 0
	# $94.0 @s32 = cast @s8 0
	mov r10b, 0
	movsx eax, r10b
	# $95.0 @bool = neq @s32 $92.0, $94.0
	cmp ecx, eax
	setne cl
	# $85.1 @bool = $85.0
	mov al, dl
	# if $95.0 then L38 else L40
	test cl, cl
	jnz .LL38
	jmp .LL40
.LL40:
	# $96.0 @bool = $85.1
	.loc 1 39 0
	# if $96.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $98.0 @bool = 0
	.loc 1 42 0
	mov dl, 0
	# $99.0 @u8 = 92
	mov al, 92
	# $100.0 @s32 = cast @u8 92
	mov r10b, 92
	movzx ecx, r10b
	# $101.0 @s8 = 92
	mov al, 92
	# $102.0 @s32 = cast @s8 92
	mov r10b, 92
	movsx eax, r10b
	# $103.0 @bool = neq @s32 $100.0, $102.0
	cmp ecx, eax
	setne al
	# if $103.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $104.0 @u8 = 39
	.loc 1 42 0
	mov al, 39
	# $105.0 @s32 = cast @u8 39
	mov r10b, 39
	movzx ecx, r10b
	# $106.0 @s8 = 39
	mov al, 39
	# $107.0 @s32 = cast @s8 39
	mov r10b, 39
	movsx eax, r10b
	# $108.0 @bool = neq @s32 $105.0, $107.0
	cmp ecx, eax
	setne al
	# $98.1 @bool = $98.0
	mov cl, dl
	# if $108.0 then L44 else L46
	test al, al
	jnz .LL44
	jmp .LL46
.LL46:
	# $109.0 @bool = $98.1
	.loc 1 42 0
	mov al, cl
	# if $109.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $111.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $112.0 @s32 = $01.13
	# ret $112.0
	ret
.LL41:
	# $110.0 @s32 = 13
	.loc 1 43 0
	mov eax, 13
	# $01.1 @s32 = 13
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
	# $97.0 @s32 = 12
	.loc 1 40 0
	mov eax, 12
	# $01.2 @s32 = 12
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
	# $84.0 @s32 = 11
	.loc 1 37 0
	mov eax, 11
	# $01.3 @s32 = 11
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL29:
	# $78.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.4 @s32 = 10
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL26:
	# $69.0 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.5 @s32 = 9
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL23:
	# $54.0 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.6 @s32 = 8
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL20:
	# $48.0 @s32 = 7
	.loc 1 23 0
	mov eax, 7
	# $01.7 @s32 = 7
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL17:
	# $42.0 @s32 = 6
	.loc 1 20 0
	mov eax, 6
	# $01.8 @s32 = 6
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL14:
	# $36.0 @s32 = 5
	.loc 1 17 0
	mov eax, 5
	# $01.9 @s32 = 5
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL11:
	# $30.0 @s32 = 4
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
