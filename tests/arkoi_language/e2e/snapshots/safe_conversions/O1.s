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
	mov al, 15
	mul BYTE PTR [rip + .Lint0]
	# $10.0 @bool = status overflow $09.0
	setc cl
	# if $10.0 then L13 else L14
	test cl, cl
	jnz .LL13
	jmp .LL14
.LL14:
	# $13.0 @bool = neq @u8 $09.0, 255
	.loc 1 15 0
	cmp al, 255
	setne al
	# if $13.0 then L15 else L16
	test al, al
	jnz .LL15
	jmp .LL16
.LL16:
	# goto L17
	jmp .LL17
.LL17:
	# $19.0 @bool = equ @s8 3, 0
	.loc 1 18 0
	mov r10b, 3
	cmp r10b, 0
	sete al
	# if $19.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# $20.0 @bool = equ @s8 3, -1
	.loc 1 18 0
	mov r10b, 3
	cmp r10b, -1
	sete al
	# if $20.0 then L25 else L24
	test al, al
	jnz .LL25
	jmp .LL24
.LL24:
	# $22.0 @s8 = div @s8 -100, 3
	.loc 1 18 0
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint1]
	# $24.0 @bool = neq @s8 $22.0, -33
	cmp al, -33
	setne al
	# if $24.0 then L18 else L19
	test al, al
	jnz .LL18
	jmp .LL19
.LL19:
	# goto L20
	jmp .LL20
.LL20:
	# $30.0 @u16 = mul @u16 255, 257
	.loc 1 21 0
	mov r11, rdx
	mov ax, 255
	mul WORD PTR [rip + .Lint2]
	mov rdx, r11
	# $31.0 @bool = status overflow $30.0
	setc cl
	# if $31.0 then L29 else L30
	test cl, cl
	jnz .LL29
	jmp .LL30
.LL30:
	# $33.0 @bool = neq @u16 $30.0, 65535
	.loc 1 21 0
	cmp ax, 65535
	setne al
	# if $33.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $41.0 @s16 = add @s16 -300, -100
	.loc 1 24 0
	mov r10w, -300
	add r10w, -100
	mov ax, r10w
	# $42.0 @bool = status overflow $41.0
	seto cl
	# if $42.0 then L31 else L32
	test cl, cl
	jnz .LL31
	jmp .LL32
.LL32:
	# $45.0 @bool = neq @s16 $41.0, -400
	.loc 1 25 0
	cmp ax, -400
	setne al
	# if $45.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $52.0 @u8 = add @u8 1, 15
	.loc 1 28 0
	mov r10b, 1
	add r10b, 15
	mov cl, r10b
	# $53.0 @bool = status overflow $52.0
	setc al
	# if $53.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $55.0 @bool = neq @u8 $52.0, 16
	.loc 1 28 0
	cmp cl, 16
	setne al
	# if $55.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $59.0 @s32 = mul @s32 100, 3
	.loc 1 31 0
	mov r10d, 100
	imul r10d, 3
	mov ecx, r10d
	# $60.0 @bool = status overflow $59.0
	seto al
	# if $60.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $62.0 @bool = neq @s32 $59.0, 300
	.loc 1 31 0
	cmp ecx, 300
	setne al
	# if $62.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $01.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# ret $01.6
	ret
.LL41:
	# $01.1 @s32 = 9
	.loc 1 32 0
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL44:
	# stop "The product doesn't fit into @s32"
	.loc 1 31 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL36:
	# $01.2 @s32 = 5
	.loc 1 29 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL39:
	# stop "The sum doesn't fit into @u8"
	.loc 1 28 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 84
	jmp .Lstop
.LL33:
	# $01.3 @s32 = 4
	.loc 1 26 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L12
	jmp .LL12
.LL31:
	# stop "The sum doesn't fit into @s16"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 86
	jmp .Lstop
.LL26:
	# $01.4 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L12
	jmp .LL12
.LL29:
	# stop "The product doesn't fit into @u16"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 89
	jmp .Lstop
.LL18:
	# $01.5 @s32 = 2
	.loc 1 19 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L12
	jmp .LL12
.LL25:
	# $21.0 @bool = equ @s8 -100, -128
	.loc 1 18 0
	mov r10b, -100
	cmp r10b, -128
	sete al
	# if $21.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL23:
	# stop "The quotient doesn't fit into @s8"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL21:
	# stop "Division by zero"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 72
	jmp .Lstop
.LL15:
	# $01.7 @s32 = 1
	.loc 1 16 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L12
	jmp .LL12
.LL13:
	# stop "The product doesn't fit into @u8"
	.loc 1 14 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_small_integers", .-"arkoi_small_integers"

.global "arkoi_mixed_comparisons"
.type "arkoi_mixed_comparisons", @function
"arkoi_mixed_comparisons":
	# $10.0 @bool = goe @s64 -1, 1
	.loc 1 39 0
	mov r10, -1
	cmp r10, 1
	setge al
	# if $10.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# goto L50
	jmp .LL50
.LL50:
	# $20.0 @bool = lth @s16 -1, 200
	.loc 1 43 0
	mov r10w, -1
	cmp r10w, 200
	setl al
	# $21.0 @bool = equ @bool $20.0, 0
	cmp al, 0
	sete al
	# if $21.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# goto L53
	jmp .LL53
.LL53:
	# $31.0 @bool = goe @f64 0.5, 1
	.loc 1 47 0
	movsd xmm10, QWORD PTR [rip + .Lfloat10]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat11]
	setae al
	# if $31.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $01.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L47
	jmp .LL47
.LL47:
	# ret $01.3
	ret
.LL54:
	# $01.1 @s32 = 8
	.loc 1 48 0
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L47
	jmp .LL47
.LL51:
	# $01.2 @s32 = 7
	.loc 1 44 0
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L47
	jmp .LL47
.LL48:
	# $01.4 @s32 = 6
	.loc 1 40 0
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L47
	jmp .LL47
.size "arkoi_mixed_comparisons", .-"arkoi_mixed_comparisons"

.global "arkoi_small_divisions"
.type "arkoi_small_divisions", @function
"arkoi_small_divisions":
	# $08.0 @bool = equ @u8 7, 0
	.loc 1 55 0
	mov r10b, 7
	cmp r10b, 0
	sete al
	# if $08.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# $09.0 @u8 = div @u8 250, 7
	.loc 1 55 0
	mov al, 250
	movzx eax, al
	div BYTE PTR [rip + .Lint12]
	# $11.0 @bool = neq @u8 $09.0, 35
	cmp al, 35
	setne al
	# if $11.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# goto L61
	jmp .LL61
.LL61:
	# $19.0 @bool = equ @s16 7, 0
	.loc 1 59 0
	mov r10w, 7
	cmp r10w, 0
	sete al
	# if $19.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# $20.0 @bool = equ @s16 7, -1
	.loc 1 59 0
	mov r10w, 7
	cmp r10w, -1
	sete al
	# if $20.0 then L71 else L70
	test al, al
	jnz .LL71
	jmp .LL70
.LL70:
	# $22.0 @s16 = div @s16 -30000, 7
	.loc 1 59 0
	mov r11, rdx
	mov ax, -30000
	cwd
	idiv WORD PTR [rip + .Lint13]
	mov rdx, r11
	# $24.0 @bool = neq @s16 $22.0, -4285
	cmp ax, -4285
	setne al
	# if $24.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# goto L66
	jmp .LL66
.LL66:
	# $32.0 @bool = equ @u16 7, 0
	.loc 1 63 0
	mov r10w, 7
	cmp r10w, 0
	sete al
	# if $32.0 then L75 else L76
	test al, al
	jnz .LL75
	jmp .LL76
.LL76:
	# $33.0 @u16 = div @u16 60000, 7
	.loc 1 63 0
	mov r11, rdx
	mov ax, 60000
	xor dx, dx
	div WORD PTR [rip + .Lint14]
	mov rdx, r11
	# $35.0 @bool = neq @u16 $33.0, 8571
	cmp ax, 8571
	setne al
	# if $35.0 then L72 else L73
	test al, al
	jnz .LL72
	jmp .LL73
.LL73:
	# goto L74
	jmp .LL74
.LL74:
	# $43.0 @s8 = mul @s8 -5, 20
	.loc 1 67 0
	mov al, -5
	imul BYTE PTR [rip + .Lint15]
	# $44.0 @bool = status overflow $43.0
	seto cl
	# if $44.0 then L80 else L81
	test cl, cl
	jnz .LL80
	jmp .LL81
.LL81:
	# $46.0 @bool = neq @s8 $43.0, -100
	.loc 1 67 0
	cmp al, -100
	setne al
	# if $46.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# goto L79
	jmp .LL79
.LL79:
	# $54.0 @bool = equ @s8 7, 0
	.loc 1 71 0
	mov r10b, 7
	cmp r10b, 0
	sete al
	# if $54.0 then L85 else L86
	test al, al
	jnz .LL85
	jmp .LL86
.LL86:
	# $55.0 @bool = equ @s8 7, -1
	.loc 1 71 0
	mov r10b, 7
	cmp r10b, -1
	sete al
	# if $55.0 then L89 else L88
	test al, al
	jnz .LL89
	jmp .LL88
.LL88:
	# $57.0 @s8 = div @s8 -100, 7
	.loc 1 71 0
	mov al, -100
	cbw
	idiv BYTE PTR [rip + .Lint16]
	# $59.0 @bool = neq @s8 $57.0, -14
	cmp al, -14
	setne al
	# if $59.0 then L82 else L83
	test al, al
	jnz .LL82
	jmp .LL83
.LL83:
	# goto L84
	jmp .LL84
.LL84:
	# $67.0 @u8 = sub @u8 200, 50
	.loc 1 75 0
	mov r10b, 200
	sub r10b, 50
	mov al, r10b
	# $68.0 @bool = status overflow $67.0
	setc cl
	# if $68.0 then L93 else L94
	test cl, cl
	jnz .LL93
	jmp .LL94
.LL94:
	# $70.0 @bool = neq @u8 $67.0, 150
	.loc 1 75 0
	cmp al, 150
	setne al
	# if $70.0 then L90 else L91
	test al, al
	jnz .LL90
	jmp .LL91
.LL91:
	# $01.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L58
	jmp .LL58
.LL58:
	# ret $01.6
	ret
.LL90:
	# $01.1 @s32 = 15
	.loc 1 76 0
	mov eax, 15
	# $01.6 @s32 = $01.1
	# goto L58
	jmp .LL58
.LL93:
	# stop "The difference doesn't fit into @u8"
	.loc 1 75 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 91
	jmp .Lstop
.LL82:
	# $01.2 @s32 = 14
	.loc 1 72 0
	mov eax, 14
	# $01.6 @s32 = $01.2
	# goto L58
	jmp .LL58
.LL89:
	# $56.0 @bool = equ @s8 -100, -128
	.loc 1 71 0
	mov r10b, -100
	cmp r10b, -128
	sete al
	# if $56.0 then L87 else L88
	test al, al
	jnz .LL87
	jmp .LL88
.LL87:
	# stop "The quotient doesn't fit into @s8"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 89
	jmp .Lstop
.LL85:
	# stop "Division by zero"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 72
	jmp .Lstop
.LL77:
	# $01.3 @s32 = 13
	.loc 1 68 0
	mov eax, 13
	# $01.6 @s32 = $01.3
	# goto L58
	jmp .LL58
.LL80:
	# stop "The product doesn't fit into @s8"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 88
	jmp .Lstop
.LL72:
	# $01.4 @s32 = 12
	.loc 1 64 0
	mov eax, 12
	# $01.6 @s32 = $01.4
	# goto L58
	jmp .LL58
.LL75:
	# stop "Division by zero"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 72
	jmp .Lstop
.LL64:
	# $01.5 @s32 = 11
	.loc 1 60 0
	mov eax, 11
	# $01.6 @s32 = $01.5
	# goto L58
	jmp .LL58
.LL71:
	# $21.0 @bool = equ @s16 -30000, -32768
	.loc 1 59 0
	mov r10w, -30000
	cmp r10w, -32768
	sete al
	# if $21.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL69:
	# stop "The quotient doesn't fit into @s16"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 90
	jmp .Lstop
.LL67:
	# stop "Division by zero"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 72
	jmp .Lstop
.LL59:
	# $01.7 @s32 = 10
	.loc 1 56 0
	mov eax, 10
	# $01.6 @s32 = $01.7
	# goto L58
	jmp .LL58
.LL62:
	# stop "Division by zero"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 72
	jmp .Lstop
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
	.Lfloat10: .double	0.5
	.Lfloat11: .double	1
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
	.Ltext7: .string	"arkoi_language/e2e/programs/safe_conversions.ark:18:8: The quotient doesn't fit into @s8\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/safe_conversions.ark:18:8: Division by zero\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/safe_conversions.ark:14:19: The product doesn't fit into @u8\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/safe_conversions.ark:75:8: The difference doesn't fit into @u8\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/safe_conversions.ark:71:8: The quotient doesn't fit into @s8\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/safe_conversions.ark:71:8: Division by zero\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/safe_conversions.ark:67:8: The product doesn't fit into @s8\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/safe_conversions.ark:63:8: Division by zero\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/safe_conversions.ark:59:8: The quotient doesn't fit into @s16\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/safe_conversions.ark:59:8: Division by zero\012"
	.Ltext24: .string	"arkoi_language/e2e/programs/safe_conversions.ark:55:8: Division by zero\012"
