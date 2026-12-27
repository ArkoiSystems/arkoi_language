.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/safe_conversions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] small_integers, 0
	.loc 1 2 0
	call "arkoi_small_integers"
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
	# $06.0 @s32 = call[arkoi] mixed_comparisons, 0
	.loc 1 4 0
	call "arkoi_mixed_comparisons"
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
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s32 = call[arkoi] small_divisions, 0
	.loc 1 6 0
	call "arkoi_small_divisions"
	# $11.0 @s32 = 0
	.loc 1 6 0
	mov ecx, 0
	# $12.0 @bool = neq @s32 $10.0, 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# $14.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $15.0 @s32 = $01.3
	# ret $15.0
	leave
	ret
.LL8:
	# $13.0 @s32 = call[arkoi] small_divisions, 0
	.loc 1 7 0
	call "arkoi_small_divisions"
	# $01.1 @s32 = $13.0
	.loc 1 7 0
	# $01.3 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] mixed_comparisons, 0
	.loc 1 5 0
	call "arkoi_mixed_comparisons"
	# $01.2 @s32 = $09.0
	.loc 1 5 0
	# $01.3 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] small_integers, 0
	.loc 1 3 0
	call "arkoi_small_integers"
	# $01.4 @s32 = $05.0
	.loc 1 3 0
	# $01.3 @s32 = $01.4
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_small_integers"
.type "arkoi_small_integers", @function
"arkoi_small_integers":
	# $03.0 @u8 = 15
	.loc 1 12 0
	mov al, 15
	# $02.0 @u8 = 15
	mov al, 15
	# $05.0 @u8 = 17
	.loc 1 13 0
	mov al, 17
	# $04.0 @u8 = 17
	mov al, 17
	# $07.0 @u8 = 15
	.loc 1 14 0
	mov al, 15
	# $08.0 @u8 = 17
	mov al, 17
	# $09.0 @u8 = mul @u8 15, 17
	mov r10, rax
	mov al, 15
	mul BYTE PTR [rip + .Lint0]
	mov cl, al
	mov rax, r10
	# $10.0 @bool = status overflow $09.0
	setc al
	# if $10.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# $06.0 @u8 = $09.0
	.loc 1 14 0
	mov al, cl
	# $11.0 @u8 = $06.0
	.loc 1 15 0
	mov cl, al
	# $12.0 @u8 = 255
	mov al, 255
	# $13.0 @bool = neq @u8 $11.0, 255
	cmp cl, 255
	setne al
	# if $13.0 then L15 else L16
	test al, al
	jnz .LL15
	jmp .LL16
.LL16:
	# goto L17
	jmp .LL17
.LL17:
	# $16.0 @s8 = -100
	.loc 1 17 0
	mov al, -100
	# $15.0 @s8 = -100
	mov al, -100
	# $17.0 @s8 = -100
	.loc 1 18 0
	mov al, -100
	# $18.0 @s8 = 3
	mov al, 3
	# $19.0 @s8 = div @s8 -100, 3
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint1]
	mov cl, al
	mov rax, r10
	# $20.0 @s8 = -33
	mov al, -33
	# $21.0 @bool = neq @s8 $19.0, -33
	cmp cl, -33
	setne al
	# if $21.0 then L18 else L19
	test al, al
	jnz .LL18
	jmp .LL19
.LL19:
	# goto L20
	jmp .LL20
.LL20:
	# $24.0 @u16 = 255
	.loc 1 20 0
	mov ax, 255
	# $23.0 @u16 = 255
	mov ax, 255
	# $25.0 @u16 = 255
	.loc 1 21 0
	mov ax, 255
	# $26.0 @u16 = 257
	mov ax, 257
	# $27.0 @u16 = mul @u16 255, 257
	mov r10, rax
	mov r11, rdx
	mov ax, 255
	mul WORD PTR [rip + .Lint2]
	mov cx, ax
	mov rax, r10
	mov rdx, r11
	# $28.0 @bool = status overflow $27.0
	setc al
	# if $28.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# $29.0 @u16 = 65535
	.loc 1 21 0
	mov ax, 65535
	# $30.0 @bool = neq @u16 $27.0, 65535
	cmp cx, 65535
	setne al
	# if $30.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# goto L23
	jmp .LL23
.LL23:
	# $33.0 @s16 = -300
	.loc 1 23 0
	mov ax, -300
	# $32.0 @s16 = -300
	mov ax, -300
	# $35.0 @s16 = -300
	.loc 1 24 0
	mov ax, -300
	# $36.0 @s8 = -100
	mov al, -100
	# $37.0 @s16 = cast @s8 -100
	mov r10b, -100
	movsx ax, r10b
	# $38.0 @s16 = add @s16 -300, $37.0
	mov r10w, -300
	add r10w, ax
	mov ax, r10w
	# $39.0 @bool = status overflow $38.0
	seto cl
	# if $39.0 then L26 else L27
	test cl, cl
	jnz .LL26
	jmp .LL27
.LL27:
	# $34.0 @s16 = $38.0
	.loc 1 24 0
	# $40.0 @s16 = $34.0
	.loc 1 25 0
	# $41.0 @s16 = -400
	mov cx, -400
	# $42.0 @bool = neq @s16 $40.0, -400
	cmp ax, -400
	setne al
	# if $42.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $45.0 @bool = 1
	.loc 1 27 0
	mov al, 1
	# $44.0 @bool = 1
	mov al, 1
	# $46.0 @bool = 1
	.loc 1 28 0
	mov al, 1
	# $47.0 @u8 = cast @bool 1
	mov cl, 1
	# $48.0 @u8 = 15
	mov al, 15
	# $49.0 @u8 = add @u8 $47.0, 15
	mov r10b, cl
	add r10b, 15
	mov al, r10b
	# $50.0 @bool = status overflow $49.0
	setc cl
	# if $50.0 then L34 else L35
	test cl, cl
	jnz .LL34
	jmp .LL35
.LL35:
	# $51.0 @u8 = 16
	.loc 1 28 0
	mov cl, 16
	# $52.0 @bool = neq @u8 $49.0, 16
	cmp al, 16
	setne al
	# if $52.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $54.0 @s32 = 100
	.loc 1 31 0
	mov eax, 100
	# $55.0 @s32 = 3
	mov eax, 3
	# $56.0 @s32 = mul @s32 100, 3
	mov r10d, 100
	imul r10d, 3
	mov eax, r10d
	# $57.0 @bool = status overflow $56.0
	seto cl
	# if $57.0 then L39 else L40
	test cl, cl
	jnz .LL39
	jmp .LL40
.LL40:
	# $58.0 @s32 = 300
	.loc 1 31 0
	mov ecx, 300
	# $59.0 @bool = neq @s32 $56.0, 300
	cmp eax, 300
	setne al
	# if $59.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# $61.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $62.0 @s32 = $01.6
	# ret $62.0
	ret
.LL36:
	# $60.0 @s32 = 9
	.loc 1 32 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL39:
	# stop "The product doesn't fit into @s32"
	.loc 1 31 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL31:
	# $53.0 @s32 = 5
	.loc 1 29 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL34:
	# stop "The sum doesn't fit into @u8"
	.loc 1 28 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 84
	jmp .Lstop
.LL28:
	# $43.0 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L12
	jmp .LL12
.LL26:
	# stop "The sum doesn't fit into @s16"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 86
	jmp .Lstop
.LL21:
	# $31.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L12
	jmp .LL12
.LL24:
	# stop "The product doesn't fit into @u16"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 89
	jmp .Lstop
.LL18:
	# $22.0 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L12
	jmp .LL12
.LL15:
	# $14.0 @s32 = 1
	.loc 1 16 0
	mov eax, 1
	# $01.7 @s32 = 1
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L12
	jmp .LL12
.LL13:
	# stop "The product doesn't fit into @u8"
	.loc 1 14 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_small_integers", .-"arkoi_small_integers"

.global "arkoi_mixed_comparisons"
.type "arkoi_mixed_comparisons", @function
"arkoi_mixed_comparisons":
	# $03.0 @s32 = -1
	.loc 1 37 0
	mov eax, -1
	# $02.0 @s32 = -1
	mov eax, -1
	# $05.0 @u32 = 1
	.loc 1 38 0
	mov eax, 1
	# $04.0 @u32 = 1
	mov eax, 1
	# $06.0 @s32 = -1
	.loc 1 39 0
	mov eax, -1
	# $07.0 @s64 = cast @s32 -1
	mov r10d, -1
	movsxd rax, r10d
	# $08.0 @u32 = 1
	mov ecx, 1
	# $09.0 @s64 = cast @u32 1
	mov r10d, 1
	mov rcx, r10
	# $10.0 @bool = goe @s64 $07.0, $09.0
	cmp rax, rcx
	setge al
	# if $10.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# goto L45
	jmp .LL45
.LL45:
	# $13.0 @s8 = -1
	.loc 1 41 0
	mov al, -1
	# $12.0 @s8 = -1
	mov al, -1
	# $15.0 @u8 = 200
	.loc 1 42 0
	mov al, 200
	# $14.0 @u8 = 200
	mov al, 200
	# $16.0 @s8 = -1
	.loc 1 43 0
	mov al, -1
	# $17.0 @s16 = cast @s8 -1
	mov r10b, -1
	movsx cx, r10b
	# $18.0 @u8 = 200
	mov al, 200
	# $19.0 @s16 = cast @u8 200
	mov r10b, 200
	movzx ax, r10b
	# $20.0 @bool = lth @s16 $17.0, $19.0
	cmp cx, ax
	setl al
	# $21.0 @bool = equ @bool $20.0, 0
	cmp al, 0
	sete al
	# if $21.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# goto L48
	jmp .LL48
.LL48:
	# $24.0 @f32 = 0.5
	.loc 1 45 0
	movss xmm8, DWORD PTR [rip + .Lfloat8]
	# $23.0 @f32 = 0.5
	movss xmm8, DWORD PTR [rip + .Lfloat9]
	# $26.0 @s32 = 1
	.loc 1 46 0
	mov eax, 1
	# $25.0 @s32 = 1
	mov eax, 1
	# $27.0 @f32 = 0.5
	.loc 1 47 0
	movss xmm8, DWORD PTR [rip + .Lfloat10]
	# $28.0 @f64 = cast @f32 0.5
	movss xmm10, DWORD PTR [rip + .Lfloat11]
	cvtss2sd xmm10, xmm10
	movsd xmm8, xmm10
	# $29.0 @s32 = 1
	mov eax, 1
	# $30.0 @f64 = cast @s32 1
	mov r10d, 1
	cvtsi2sd xmm10, r10d
	movsd xmm9, xmm10
	# $31.0 @bool = goe @f64 $28.0, $30.0
	ucomisd xmm8, xmm9
	setae al
	# if $31.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# $33.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L42
	jmp .LL42
.LL42:
	# $34.0 @s32 = $01.3
	# ret $34.0
	ret
.LL49:
	# $32.0 @s32 = 8
	.loc 1 48 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L42
	jmp .LL42
.LL46:
	# $22.0 @s32 = 7
	.loc 1 44 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L42
	jmp .LL42
.LL43:
	# $11.0 @s32 = 6
	.loc 1 40 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L42
	jmp .LL42
.size "arkoi_mixed_comparisons", .-"arkoi_mixed_comparisons"

.global "arkoi_small_divisions"
.type "arkoi_small_divisions", @function
"arkoi_small_divisions":
	# $03.0 @u8 = 250
	.loc 1 53 0
	mov al, 250
	# $02.0 @u8 = 250
	mov al, 250
	# $05.0 @u8 = 7
	.loc 1 54 0
	mov al, 7
	# $04.0 @u8 = 7
	mov al, 7
	# $06.0 @u8 = 250
	.loc 1 55 0
	mov al, 250
	# $07.0 @u8 = 7
	mov al, 7
	# $08.0 @u8 = div @u8 250, 7
	mov al, 250
	movzx eax, al
	div BYTE PTR [rip + .Lint12]
	# $09.0 @u8 = 35
	mov cl, 35
	# $10.0 @bool = neq @u8 $08.0, 35
	cmp al, 35
	setne al
	# if $10.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# goto L56
	jmp .LL56
.LL56:
	# $13.0 @s16 = -30000
	.loc 1 57 0
	mov ax, -30000
	# $12.0 @s16 = -30000
	mov ax, -30000
	# $15.0 @s16 = 7
	.loc 1 58 0
	mov ax, 7
	# $14.0 @s16 = 7
	mov ax, 7
	# $16.0 @s16 = -30000
	.loc 1 59 0
	mov ax, -30000
	# $17.0 @s16 = 7
	mov ax, 7
	# $18.0 @s16 = div @s16 -30000, 7
	mov r11, rdx
	mov ax, -30000
	cwd
	idiv WORD PTR [rip + .Lint13]
	mov rdx, r11
	# $19.0 @s16 = -4285
	mov cx, -4285
	# $20.0 @bool = neq @s16 $18.0, -4285
	cmp ax, -4285
	setne al
	# if $20.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L59
	jmp .LL59
.LL59:
	# $23.0 @u16 = 60000
	.loc 1 61 0
	mov ax, 60000
	# $22.0 @u16 = 60000
	mov ax, 60000
	# $25.0 @u16 = 7
	.loc 1 62 0
	mov ax, 7
	# $24.0 @u16 = 7
	mov ax, 7
	# $26.0 @u16 = 60000
	.loc 1 63 0
	mov ax, 60000
	# $27.0 @u16 = 7
	mov ax, 7
	# $28.0 @u16 = div @u16 60000, 7
	mov r10, rax
	mov r11, rdx
	mov ax, 60000
	xor dx, dx
	div WORD PTR [rip + .Lint14]
	mov cx, ax
	mov rax, r10
	mov rdx, r11
	# $29.0 @u16 = 8571
	mov ax, 8571
	# $30.0 @bool = neq @u16 $28.0, 8571
	cmp cx, 8571
	setne al
	# if $30.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# goto L62
	jmp .LL62
.LL62:
	# $33.0 @s8 = -5
	.loc 1 65 0
	mov al, -5
	# $32.0 @s8 = -5
	mov al, -5
	# $35.0 @s8 = 20
	.loc 1 66 0
	mov al, 20
	# $34.0 @s8 = 20
	mov al, 20
	# $36.0 @s8 = -5
	.loc 1 67 0
	mov al, -5
	# $37.0 @s8 = 20
	mov al, 20
	# $38.0 @s8 = mul @s8 -5, 20
	mov r10, rax
	mov al, -5
	imul BYTE PTR [rip + .Lint15]
	mov cl, al
	mov rax, r10
	# $39.0 @bool = status overflow $38.0
	seto al
	# if $39.0 then L66 else L67
	test al, al
	jnz .LL66
	jmp .LL67
.LL67:
	# $40.0 @s8 = -100
	.loc 1 67 0
	mov al, -100
	# $41.0 @bool = neq @s8 $38.0, -100
	cmp cl, -100
	setne al
	# if $41.0 then L63 else L64
	test al, al
	jnz .LL63
	jmp .LL64
.LL64:
	# goto L65
	jmp .LL65
.LL65:
	# $44.0 @s8 = -100
	.loc 1 69 0
	mov al, -100
	# $43.0 @s8 = -100
	mov al, -100
	# $46.0 @s8 = 7
	.loc 1 70 0
	mov al, 7
	# $45.0 @s8 = 7
	mov al, 7
	# $47.0 @s8 = -100
	.loc 1 71 0
	mov al, -100
	# $48.0 @s8 = 7
	mov al, 7
	# $49.0 @s8 = div @s8 -100, 7
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint16]
	# $50.0 @s8 = -14
	mov cl, -14
	# $51.0 @bool = neq @s8 $49.0, -14
	cmp al, -14
	setne al
	# if $51.0 then L68 else L69
	test al, al
	jnz .LL68
	jmp .LL69
.LL69:
	# goto L70
	jmp .LL70
.LL70:
	# $54.0 @u8 = 200
	.loc 1 73 0
	mov al, 200
	# $53.0 @u8 = 200
	mov al, 200
	# $56.0 @u8 = 50
	.loc 1 74 0
	mov al, 50
	# $55.0 @u8 = 50
	mov al, 50
	# $57.0 @u8 = 200
	.loc 1 75 0
	mov al, 200
	# $58.0 @u8 = 50
	mov al, 50
	# $59.0 @u8 = sub @u8 200, 50
	mov r10b, 200
	sub r10b, 50
	mov cl, r10b
	# $60.0 @bool = status overflow $59.0
	setc al
	# if $60.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# $61.0 @u8 = 150
	.loc 1 75 0
	mov al, 150
	# $62.0 @bool = neq @u8 $59.0, 150
	cmp cl, 150
	setne al
	# if $62.0 then L71 else L72
	test al, al
	jnz .LL71
	jmp .LL72
.LL72:
	# $64.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L53
	jmp .LL53
.LL53:
	# $65.0 @s32 = $01.6
	# ret $65.0
	ret
.LL71:
	# $63.0 @s32 = 15
	.loc 1 76 0
	mov eax, 15
	# $01.1 @s32 = 15
	mov eax, 15
	# $01.6 @s32 = $01.1
	# goto L53
	jmp .LL53
.LL74:
	# stop "The difference doesn't fit into @u8"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 91
	jmp .Lstop
.LL68:
	# $52.0 @s32 = 14
	.loc 1 72 0
	mov eax, 14
	# $01.2 @s32 = 14
	mov eax, 14
	# $01.6 @s32 = $01.2
	# goto L53
	jmp .LL53
.LL63:
	# $42.0 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.3 @s32 = 13
	mov eax, 13
	# $01.6 @s32 = $01.3
	# goto L53
	jmp .LL53
.LL66:
	# stop "The product doesn't fit into @s8"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 88
	jmp .Lstop
.LL60:
	# $31.0 @s32 = 12
	.loc 1 64 0
	mov eax, 12
	# $01.4 @s32 = 12
	mov eax, 12
	# $01.6 @s32 = $01.4
	# goto L53
	jmp .LL53
.LL57:
	# $21.0 @s32 = 11
	.loc 1 60 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.6 @s32 = $01.5
	# goto L53
	jmp .LL53
.LL54:
	# $11.0 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.7 @s32 = 10
	mov eax, 10
	# $01.6 @s32 = $01.7
	# goto L53
	jmp .LL53
.size "arkoi_small_divisions", .-"arkoi_small_divisions"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint0: .long	17
	.Lint1: .long	3
	.Lint2: .long	257
	.Lfloat8: .float	0.5
	.Lfloat9: .float	0.5
	.Lfloat10: .float	0.5
	.Lfloat11: .float	0.5
	.Lint12: .long	7
	.Lint13: .long	7
	.Lint14: .long	7
	.Lint15: .long	20
	.Lint16: .long	7
.section .rodata
	.Ltext3: .string	"arkoi_language/e2e/programs/safe_conversions.ark:31:8: The product doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/safe_conversions.ark:28:8: The sum doesn't fit into @u8\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/safe_conversions.ark:24:16: The sum doesn't fit into @s16\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/safe_conversions.ark:21:8: The product doesn't fit into @u16\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/safe_conversions.ark:14:19: The product doesn't fit into @u8\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/safe_conversions.ark:75:8: The difference doesn't fit into @u8\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/safe_conversions.ark:67:8: The product doesn't fit into @s8\012"
