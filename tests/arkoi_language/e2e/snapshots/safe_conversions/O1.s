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
	# $04.0 @bool = neq @s32 $02.0, 0
	.loc 1 2 0
	cmp eax, 0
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
	# $08.0 @bool = neq @s32 $06.0, 0
	.loc 1 4 0
	cmp eax, 0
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
	# $12.0 @bool = neq @s32 $10.0, 0
	.loc 1 6 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# $01.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.3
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
	# $02.0 @u8 = 15
	.loc 1 12 0
	mov cl, 15
	# $09.0 @u8 = mul @u8 15, 17
	.loc 1 14 0
	mov r10b, 15
	imul r10d, 17
	mov al, r10b
	# $12.0 @bool = neq @u8 $09.0, 255
	.loc 1 15 0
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
	# $14.0 @s8 = -100
	.loc 1 17 0
	mov dl, -100
	# $18.0 @s8 = div @s8 -100, 3
	.loc 1 18 0
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint0]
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
	# $26.0 @u16 = mul @u16 255, 257
	.loc 1 21 0
	mov r10w, 255
	imul r10w, 257
	mov ax, r10w
	# $28.0 @bool = neq @u16 $26.0, 65535
	cmp ax, 65535
	setne al
	# if $28.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $35.0 @s16 = cast @s8 $14.0
	.loc 1 24 0
	movsx ax, dl
	# $36.0 @s16 = add @s16 -300, $35.0
	mov r10w, -300
	add r10w, ax
	mov ax, r10w
	# $39.0 @bool = neq @s16 $36.0, -400
	.loc 1 25 0
	cmp ax, -400
	setne al
	# if $39.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $46.0 @u8 = add @u8 1, $02.0
	.loc 1 28 0
	mov r10b, 1
	add r10b, cl
	mov al, r10b
	# $48.0 @bool = neq @u8 $46.0, 16
	cmp al, 16
	setne al
	# if $48.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $52.0 @s32 = mul @s32 100, 3
	.loc 1 31 0
	mov r10d, 100
	imul r10d, 3
	mov eax, r10d
	# $54.0 @bool = neq @s32 $52.0, 300
	cmp eax, 300
	setne al
	# if $54.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $01.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# ret $01.6
	ret
.LL28:
	# $01.1 @s32 = 9
	.loc 1 32 0
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL25:
	# $01.2 @s32 = 5
	.loc 1 29 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL22:
	# $01.3 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L12
	jmp .LL12
.LL19:
	# $01.4 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L12
	jmp .LL12
.LL16:
	# $01.5 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L12
	jmp .LL12
.LL13:
	# $01.7 @s32 = 1
	.loc 1 16 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L12
	jmp .LL12
.size "arkoi_small_integers", .-"arkoi_small_integers"

.global "arkoi_mixed_comparisons"
.type "arkoi_mixed_comparisons", @function
"arkoi_mixed_comparisons":
	# $10.0 @bool = goe @s64 -1, 1
	.loc 1 39 0
	mov r10, -1
	cmp r10, 1
	setge al
	# if $10.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $20.0 @bool = lth @s16 -1, 200
	.loc 1 43 0
	mov r10w, -1
	cmp r10w, 200
	setl al
	# $21.0 @bool = equ @bool $20.0, 0
	cmp al, 0
	sete al
	# if $21.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $31.0 @bool = goe @f64 0.5, 1
	.loc 1 47 0
	movsd xmm10, QWORD PTR [rip + .Lfloat1]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat2]
	setae al
	# if $31.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $01.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# ret $01.3
	ret
.LL39:
	# $01.1 @s32 = 8
	.loc 1 48 0
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L32
	jmp .LL32
.LL36:
	# $01.2 @s32 = 7
	.loc 1 44 0
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L32
	jmp .LL32
.LL33:
	# $01.4 @s32 = 6
	.loc 1 40 0
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L32
	jmp .LL32
.size "arkoi_mixed_comparisons", .-"arkoi_mixed_comparisons"

.global "arkoi_small_divisions"
.type "arkoi_small_divisions", @function
"arkoi_small_divisions":
	# $08.0 @u8 = div @u8 250, 7
	.loc 1 55 0
	mov r10, rax
	mov al, 250
	movzx eax, al
	div BYTE PTR [rip + .Lint3]
	# $10.0 @bool = neq @u8 $08.0, 35
	cmp al, 35
	setne al
	# if $10.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $18.0 @s16 = div @s16 -30000, 7
	.loc 1 59 0
	mov r10, rax
	mov r11, rdx
	mov ax, -30000
	cwd
	idiv WORD PTR [rip + .Lint4]
	mov rdx, r11
	# $20.0 @bool = neq @s16 $18.0, -4285
	cmp ax, -4285
	setne al
	# if $20.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $28.0 @u16 = div @u16 60000, 7
	.loc 1 63 0
	mov r10, rax
	mov r11, rdx
	mov ax, 60000
	xor dx, dx
	div WORD PTR [rip + .Lint5]
	mov rdx, r11
	# $30.0 @bool = neq @u16 $28.0, 8571
	cmp ax, 8571
	setne al
	# if $30.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $38.0 @s8 = mul @s8 -5, 20
	.loc 1 67 0
	mov r10b, -5
	imul r10d, 20
	mov al, r10b
	# $40.0 @bool = neq @s8 $38.0, -100
	cmp al, -100
	setne al
	# if $40.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $48.0 @s8 = div @s8 -100, 7
	.loc 1 71 0
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint6]
	# $50.0 @bool = neq @s8 $48.0, -14
	cmp al, -14
	setne al
	# if $50.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $58.0 @u8 = sub @u8 200, 50
	.loc 1 75 0
	mov r10b, 200
	sub r10b, 50
	mov al, r10b
	# $60.0 @bool = neq @u8 $58.0, 150
	cmp al, 150
	setne al
	# if $60.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# $01.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# ret $01.6
	ret
.LL59:
	# $01.1 @s32 = 15
	.loc 1 76 0
	mov eax, 15
	# $01.6 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL56:
	# $01.2 @s32 = 14
	.loc 1 72 0
	mov eax, 14
	# $01.6 @s32 = $01.2
	# goto L43
	jmp .LL43
.LL53:
	# $01.3 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.6 @s32 = $01.3
	# goto L43
	jmp .LL43
.LL50:
	# $01.4 @s32 = 12
	.loc 1 64 0
	mov eax, 12
	# $01.6 @s32 = $01.4
	# goto L43
	jmp .LL43
.LL47:
	# $01.5 @s32 = 11
	.loc 1 60 0
	mov eax, 11
	# $01.6 @s32 = $01.5
	# goto L43
	jmp .LL43
.LL44:
	# $01.7 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.6 @s32 = $01.7
	# goto L43
	jmp .LL43
.size "arkoi_small_divisions", .-"arkoi_small_divisions"

.section .data
	.Lint0: .long	3
	.Lfloat1: .double	0.5
	.Lfloat2: .double	1
	.Lint3: .long	7
	.Lint4: .long	7
	.Lint5: .long	7
	.Lint6: .long	7
