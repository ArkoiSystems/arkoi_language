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
	mov r10b, 15
	imul r10d, 17
	mov al, r10b
	# $06.0 @u8 = $09.0
	# $10.0 @u8 = $06.0
	.loc 1 15 0
	# $11.0 @u8 = 255
	mov cl, 255
	# $12.0 @bool = neq @u8 $10.0, 255
	cmp al, 255
	setne al
	# if $12.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $15.0 @s8 = -100
	.loc 1 17 0
	mov al, -100
	# $14.0 @s8 = -100
	mov al, -100
	# $16.0 @s8 = -100
	.loc 1 18 0
	mov al, -100
	# $17.0 @s8 = 3
	mov al, 3
	# $18.0 @s8 = div @s8 -100, 3
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint0]
	# $19.0 @s8 = -33
	mov cl, -33
	# $20.0 @bool = neq @s8 $18.0, -33
	cmp al, -33
	setne al
	# if $20.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $23.0 @u16 = 255
	.loc 1 20 0
	mov ax, 255
	# $22.0 @u16 = 255
	mov ax, 255
	# $24.0 @u16 = 255
	.loc 1 21 0
	mov ax, 255
	# $25.0 @u16 = 257
	mov ax, 257
	# $26.0 @u16 = mul @u16 255, 257
	mov r10w, 255
	imul r10w, 257
	mov cx, r10w
	# $27.0 @u16 = 65535
	mov ax, 65535
	# $28.0 @bool = neq @u16 $26.0, 65535
	cmp cx, 65535
	setne al
	# if $28.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $31.0 @s16 = -300
	.loc 1 23 0
	mov ax, -300
	# $30.0 @s16 = -300
	mov ax, -300
	# $33.0 @s16 = -300
	.loc 1 24 0
	mov ax, -300
	# $34.0 @s8 = -100
	mov al, -100
	# $35.0 @s16 = cast @s8 -100
	mov r10b, -100
	movsx ax, r10b
	# $36.0 @s16 = add @s16 -300, $35.0
	mov r10w, -300
	add r10w, ax
	mov cx, r10w
	# $37.0 @bool = status overflow $36.0
	seto al
	# if $37.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $32.0 @s16 = $36.0
	.loc 1 24 0
	mov ax, cx
	# $38.0 @s16 = $32.0
	.loc 1 25 0
	# $39.0 @s16 = -400
	mov cx, -400
	# $40.0 @bool = neq @s16 $38.0, -400
	cmp ax, -400
	setne al
	# if $40.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# goto L26
	jmp .LL26
.LL26:
	# $43.0 @bool = 1
	.loc 1 27 0
	mov al, 1
	# $42.0 @bool = 1
	mov al, 1
	# $44.0 @bool = 1
	.loc 1 28 0
	mov al, 1
	# $45.0 @u8 = cast @bool 1
	mov cl, 1
	# $46.0 @u8 = 15
	mov al, 15
	# $47.0 @u8 = add @u8 $45.0, 15
	add cl, 15
	# $48.0 @bool = status overflow $47.0
	setc al
	# if $48.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# $49.0 @u8 = 16
	.loc 1 28 0
	mov al, 16
	# $50.0 @bool = neq @u8 $47.0, 16
	cmp cl, 16
	setne al
	# if $50.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $52.0 @s32 = 100
	.loc 1 31 0
	mov eax, 100
	# $53.0 @s32 = 3
	mov eax, 3
	# $54.0 @s32 = mul @s32 100, 3
	mov r10d, 100
	imul r10d, 3
	mov eax, r10d
	# $55.0 @s32 = 300
	mov ecx, 300
	# $56.0 @bool = neq @s32 $54.0, 300
	cmp eax, 300
	setne al
	# if $56.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# $58.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $59.0 @s32 = $01.6
	# ret $59.0
	ret
.LL32:
	# $57.0 @s32 = 9
	.loc 1 32 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL27:
	# $51.0 @s32 = 5
	.loc 1 29 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL30:
	# stop "The sum doesn't fit into @u8"
	.loc 1 28 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 84
	jmp .Lstop
.LL24:
	# $41.0 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L12
	jmp .LL12
.LL22:
	# stop "The sum doesn't fit into @s16"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 86
	jmp .Lstop
.LL19:
	# $29.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L12
	jmp .LL12
.LL16:
	# $21.0 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L12
	jmp .LL12
.LL13:
	# $13.0 @s32 = 1
	.loc 1 16 0
	mov eax, 1
	# $01.7 @s32 = 1
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L12
	jmp .LL12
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
	# if $10.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# goto L39
	jmp .LL39
.LL39:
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
	# if $21.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# goto L42
	jmp .LL42
.LL42:
	# $24.0 @f32 = 0.5
	.loc 1 45 0
	movss xmm8, DWORD PTR [rip + .Lfloat3]
	# $23.0 @f32 = 0.5
	movss xmm8, DWORD PTR [rip + .Lfloat4]
	# $26.0 @s32 = 1
	.loc 1 46 0
	mov eax, 1
	# $25.0 @s32 = 1
	mov eax, 1
	# $27.0 @f32 = 0.5
	.loc 1 47 0
	movss xmm8, DWORD PTR [rip + .Lfloat5]
	# $28.0 @f64 = cast @f32 0.5
	movss xmm10, DWORD PTR [rip + .Lfloat6]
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
	# if $31.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# $33.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L36
	jmp .LL36
.LL36:
	# $34.0 @s32 = $01.3
	# ret $34.0
	ret
.LL43:
	# $32.0 @s32 = 8
	.loc 1 48 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L36
	jmp .LL36
.LL40:
	# $22.0 @s32 = 7
	.loc 1 44 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L36
	jmp .LL36
.LL37:
	# $11.0 @s32 = 6
	.loc 1 40 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L36
	jmp .LL36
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
	mov r10, rax
	mov al, 250
	movzx eax, al
	div BYTE PTR [rip + .Lint7]
	# $09.0 @u8 = 35
	mov cl, 35
	# $10.0 @bool = neq @u8 $08.0, 35
	cmp al, 35
	setne al
	# if $10.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# goto L50
	jmp .LL50
.LL50:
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
	mov r10, rax
	mov r11, rdx
	mov ax, -30000
	cwd
	idiv WORD PTR [rip + .Lint8]
	mov rdx, r11
	# $19.0 @s16 = -4285
	mov cx, -4285
	# $20.0 @bool = neq @s16 $18.0, -4285
	cmp ax, -4285
	setne al
	# if $20.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# goto L53
	jmp .LL53
.LL53:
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
	div WORD PTR [rip + .Lint9]
	mov cx, ax
	mov rax, r10
	mov rdx, r11
	# $29.0 @u16 = 8571
	mov ax, 8571
	# $30.0 @bool = neq @u16 $28.0, 8571
	cmp cx, 8571
	setne al
	# if $30.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# goto L56
	jmp .LL56
.LL56:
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
	mov r10b, -5
	imul r10d, 20
	mov cl, r10b
	# $39.0 @s8 = -100
	mov al, -100
	# $40.0 @bool = neq @s8 $38.0, -100
	cmp cl, -100
	setne al
	# if $40.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L59
	jmp .LL59
.LL59:
	# $43.0 @s8 = -100
	.loc 1 69 0
	mov al, -100
	# $42.0 @s8 = -100
	mov al, -100
	# $45.0 @s8 = 7
	.loc 1 70 0
	mov al, 7
	# $44.0 @s8 = 7
	mov al, 7
	# $46.0 @s8 = -100
	.loc 1 71 0
	mov al, -100
	# $47.0 @s8 = 7
	mov al, 7
	# $48.0 @s8 = div @s8 -100, 7
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint10]
	# $49.0 @s8 = -14
	mov cl, -14
	# $50.0 @bool = neq @s8 $48.0, -14
	cmp al, -14
	setne al
	# if $50.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# goto L62
	jmp .LL62
.LL62:
	# $53.0 @u8 = 200
	.loc 1 73 0
	mov al, 200
	# $52.0 @u8 = 200
	mov al, 200
	# $55.0 @u8 = 50
	.loc 1 74 0
	mov al, 50
	# $54.0 @u8 = 50
	mov al, 50
	# $56.0 @u8 = 200
	.loc 1 75 0
	mov al, 200
	# $57.0 @u8 = 50
	mov al, 50
	# $58.0 @u8 = sub @u8 200, 50
	mov r10b, 200
	sub r10b, 50
	mov al, r10b
	# $59.0 @bool = status overflow $58.0
	setc cl
	# if $59.0 then L66 else L67
	test cl, cl
	jnz .LL66
	jmp .LL67
.LL67:
	# $60.0 @u8 = 150
	.loc 1 75 0
	mov cl, 150
	# $61.0 @bool = neq @u8 $58.0, 150
	cmp al, 150
	setne al
	# if $61.0 then L63 else L64
	test al, al
	jnz .LL63
	jmp .LL64
.LL64:
	# $63.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L47
	jmp .LL47
.LL47:
	# $64.0 @s32 = $01.6
	# ret $64.0
	ret
.LL63:
	# $62.0 @s32 = 15
	.loc 1 76 0
	mov eax, 15
	# $01.1 @s32 = 15
	mov eax, 15
	# $01.6 @s32 = $01.1
	# goto L47
	jmp .LL47
.LL66:
	# stop "The difference doesn't fit into @u8"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 91
	jmp .Lstop
.LL60:
	# $51.0 @s32 = 14
	.loc 1 72 0
	mov eax, 14
	# $01.2 @s32 = 14
	mov eax, 14
	# $01.6 @s32 = $01.2
	# goto L47
	jmp .LL47
.LL57:
	# $41.0 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.3 @s32 = 13
	mov eax, 13
	# $01.6 @s32 = $01.3
	# goto L47
	jmp .LL47
.LL54:
	# $31.0 @s32 = 12
	.loc 1 64 0
	mov eax, 12
	# $01.4 @s32 = 12
	mov eax, 12
	# $01.6 @s32 = $01.4
	# goto L47
	jmp .LL47
.LL51:
	# $21.0 @s32 = 11
	.loc 1 60 0
	mov eax, 11
	# $01.5 @s32 = 11
	mov eax, 11
	# $01.6 @s32 = $01.5
	# goto L47
	jmp .LL47
.LL48:
	# $11.0 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.7 @s32 = 10
	mov eax, 10
	# $01.6 @s32 = $01.7
	# goto L47
	jmp .LL47
.size "arkoi_small_divisions", .-"arkoi_small_divisions"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint0: .long	3
	.Lfloat3: .float	0.5
	.Lfloat4: .float	0.5
	.Lfloat5: .float	0.5
	.Lfloat6: .float	0.5
	.Lint7: .long	7
	.Lint8: .long	7
	.Lint9: .long	7
	.Lint10: .long	7
.section .rodata
	.Ltext1: .string	"arkoi_language/e2e/programs/safe_conversions.ark:28:8: The sum doesn't fit into @u8\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/safe_conversions.ark:24:16: The sum doesn't fit into @s16\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/safe_conversions.ark:75:8: The difference doesn't fit into @u8\012"
