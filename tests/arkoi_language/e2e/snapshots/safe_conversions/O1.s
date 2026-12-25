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
	# $36.0 @s16 = add @s16 -300, -100
	.loc 1 24 0
	mov r10w, -300
	add r10w, -100
	mov ax, r10w
	# $37.0 @bool = status overflow $36.0
	seto cl
	# if $37.0 then L22 else L23
	test cl, cl
	jnz .LL22
	jmp .LL23
.LL23:
	# $40.0 @bool = neq @s16 $36.0, -400
	.loc 1 25 0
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
	# $47.0 @u8 = add @u8 1, 15
	.loc 1 28 0
	mov r10b, 1
	add r10b, 15
	mov cl, r10b
	# $48.0 @bool = status overflow $47.0
	setc al
	# if $48.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# $50.0 @bool = neq @u8 $47.0, 16
	.loc 1 28 0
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
	# $54.0 @s32 = mul @s32 100, 3
	.loc 1 31 0
	mov r10d, 100
	imul r10d, 3
	mov eax, r10d
	# $56.0 @bool = neq @s32 $54.0, 300
	cmp eax, 300
	setne al
	# if $56.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# $01.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# ret $01.6
	ret
.LL32:
	# $01.1 @s32 = 9
	.loc 1 32 0
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL27:
	# $01.2 @s32 = 5
	.loc 1 29 0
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
	# $01.3 @s32 = 4
	.loc 1 26 0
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
	# if $10.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# goto L39
	jmp .LL39
.LL39:
	# $20.0 @bool = lth @s16 -1, 200
	.loc 1 43 0
	mov r10w, -1
	cmp r10w, 200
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
	# $31.0 @bool = goe @f64 0.5, 1
	.loc 1 47 0
	movsd xmm10, QWORD PTR [rip + .Lfloat3]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat4]
	setae al
	# if $31.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# $01.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L36
	jmp .LL36
.LL36:
	# ret $01.3
	ret
.LL43:
	# $01.1 @s32 = 8
	.loc 1 48 0
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L36
	jmp .LL36
.LL40:
	# $01.2 @s32 = 7
	.loc 1 44 0
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L36
	jmp .LL36
.LL37:
	# $01.4 @s32 = 6
	.loc 1 40 0
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L36
	jmp .LL36
.size "arkoi_mixed_comparisons", .-"arkoi_mixed_comparisons"

.global "arkoi_small_divisions"
.type "arkoi_small_divisions", @function
"arkoi_small_divisions":
	# $08.0 @u8 = div @u8 250, 7
	.loc 1 55 0
	mov r10, rax
	mov al, 250
	movzx eax, al
	div BYTE PTR [rip + .Lint5]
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
	# $18.0 @s16 = div @s16 -30000, 7
	.loc 1 59 0
	mov r10, rax
	mov r11, rdx
	mov ax, -30000
	cwd
	idiv WORD PTR [rip + .Lint6]
	mov rdx, r11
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
	# $28.0 @u16 = div @u16 60000, 7
	.loc 1 63 0
	mov r10, rax
	mov r11, rdx
	mov ax, 60000
	xor dx, dx
	div WORD PTR [rip + .Lint7]
	mov rdx, r11
	# $30.0 @bool = neq @u16 $28.0, 8571
	cmp ax, 8571
	setne al
	# if $30.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# goto L56
	jmp .LL56
.LL56:
	# $38.0 @s8 = mul @s8 -5, 20
	.loc 1 67 0
	mov r10b, -5
	imul r10d, 20
	mov al, r10b
	# $40.0 @bool = neq @s8 $38.0, -100
	cmp al, -100
	setne al
	# if $40.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L59
	jmp .LL59
.LL59:
	# $48.0 @s8 = div @s8 -100, 7
	.loc 1 71 0
	mov r10, rax
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint8]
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
	# $58.0 @u8 = sub @u8 200, 50
	.loc 1 75 0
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
	# $61.0 @bool = neq @u8 $58.0, 150
	.loc 1 75 0
	cmp al, 150
	setne al
	# if $61.0 then L63 else L64
	test al, al
	jnz .LL63
	jmp .LL64
.LL64:
	# $01.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L47
	jmp .LL47
.LL47:
	# ret $01.6
	ret
.LL63:
	# $01.1 @s32 = 15
	.loc 1 76 0
	mov eax, 15
	# $01.6 @s32 = $01.1
	# goto L47
	jmp .LL47
.LL66:
	# stop "The difference doesn't fit into @u8"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 91
	jmp .Lstop
.LL60:
	# $01.2 @s32 = 14
	.loc 1 72 0
	mov eax, 14
	# $01.6 @s32 = $01.2
	# goto L47
	jmp .LL47
.LL57:
	# $01.3 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.6 @s32 = $01.3
	# goto L47
	jmp .LL47
.LL54:
	# $01.4 @s32 = 12
	.loc 1 64 0
	mov eax, 12
	# $01.6 @s32 = $01.4
	# goto L47
	jmp .LL47
.LL51:
	# $01.5 @s32 = 11
	.loc 1 60 0
	mov eax, 11
	# $01.6 @s32 = $01.5
	# goto L47
	jmp .LL47
.LL48:
	# $01.7 @s32 = 10
	.loc 1 56 0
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
	.Lfloat3: .double	0.5
	.Lfloat4: .double	1
	.Lint5: .long	7
	.Lint6: .long	7
	.Lint7: .long	7
	.Lint8: .long	7
.section .rodata
	.Ltext1: .string	"arkoi_language/e2e/programs/safe_conversions.ark:28:8: The sum doesn't fit into @u8\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/safe_conversions.ark:24:16: The sum doesn't fit into @s16\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/safe_conversions.ark:75:8: The difference doesn't fit into @u8\012"
