.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/numeric_literals.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# $06.0 @s32 = add @s32 41, 1
	.loc 1 4 0
	mov r10d, 41
	add r10d, 1
	mov eax, r10d
	# $07.0 @bool = status overflow $06.0
	seto cl
	# if $07.0 then L5 else L6
	test cl, cl
	jnz .LL5
	jmp .LL6
.LL6:
	# $09.0 @bool = neq @s32 $06.0, 42
	.loc 1 4 0
	cmp eax, 42
	setne al
	# if $09.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $13.0 @s32 = sub @s32 41, 1
	.loc 1 7 0
	mov r10d, 41
	sub r10d, 1
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L10 else L11
	test cl, cl
	jnz .LL10
	jmp .LL11
.LL11:
	# $16.0 @bool = neq @s32 $13.0, 40
	.loc 1 7 0
	cmp eax, 40
	setne al
	# if $16.0 then L7 else L8
	test al, al
	jnz .LL7
	jmp .LL8
.LL8:
	# goto L9
	jmp .LL9
.LL9:
	# $20.0 @s32 = sub @s32 41, -1
	.loc 1 10 0
	mov r10d, 41
	sub r10d, -1
	mov eax, r10d
	# $21.0 @bool = status overflow $20.0
	seto cl
	# if $21.0 then L15 else L16
	test cl, cl
	jnz .LL15
	jmp .LL16
.LL16:
	# $23.0 @bool = neq @s32 $20.0, 42
	.loc 1 10 0
	cmp eax, 42
	setne al
	# if $23.0 then L12 else L13
	test al, al
	jnz .LL12
	jmp .LL13
.LL13:
	# goto L14
	jmp .LL14
.LL14:
	# $27.0 @s32 = add @s32 -1, 1
	.loc 1 13 0
	mov r10d, -1
	add r10d, 1
	mov ecx, r10d
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# $30.0 @bool = neq @s32 $27.0, 0
	.loc 1 13 0
	cmp ecx, 0
	setne al
	# if $30.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $35.0 @bool = neq @s32 101, 101
	.loc 1 16 0
	mov r10d, 101
	cmp r10d, 101
	setne al
	# if $35.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $40.0 @bool = neq @s32 46, 46
	.loc 1 19 0
	mov r10d, 46
	cmp r10d, 46
	setne al
	# if $40.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $45.0 @bool = neq @s32 69, 69
	.loc 1 22 0
	mov r10d, 69
	cmp r10d, 69
	setne al
	# if $45.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $51.0 @bool = neq @u32 0, 0
	.loc 1 26 0
	mov r10d, 0
	cmp r10d, 0
	setne al
	# if $51.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $55.0 @s32 = add @s32 255, 10
	.loc 1 29 0
	mov r10d, 255
	add r10d, 10
	mov eax, r10d
	# $56.0 @bool = status overflow $55.0
	seto cl
	# if $56.0 then L37 else L38
	test cl, cl
	jnz .LL37
	jmp .LL38
.LL38:
	# $58.0 @s32 = add @s32 $55.0, 15
	.loc 1 29 0
	add eax, 15
	# $59.0 @bool = status overflow $58.0
	seto cl
	# if $59.0 then L39 else L40
	test cl, cl
	jnz .LL39
	jmp .LL40
.LL40:
	# $62.0 @s32 = sub @s32 1000, 720
	.loc 1 29 0
	mov r10d, 1000
	sub r10d, 720
	mov ecx, r10d
	# $63.0 @bool = status overflow $62.0
	seto dl
	# if $63.0 then L41 else L42
	test dl, dl
	jnz .LL41
	jmp .LL42
.LL42:
	# $64.0 @bool = neq @s32 $58.0, $62.0
	.loc 1 29 0
	cmp eax, ecx
	setne al
	# if $64.0 then L34 else L35
	test al, al
	jnz .LL34
	jmp .LL35
.LL35:
	# goto L36
	jmp .LL36
.LL36:
	# $69.0 @u8 = sub @u8 5, 1
	.loc 1 32 0
	mov r10b, 5
	sub r10b, 1
	mov al, r10b
	# $70.0 @bool = status overflow $69.0
	setc cl
	# if $70.0 then L46 else L47
	test cl, cl
	jnz .LL46
	jmp .LL47
.LL47:
	# $72.0 @bool = neq @u8 $69.0, 4
	.loc 1 32 0
	cmp al, 4
	setne al
	# if $72.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# goto L45
	jmp .LL45
.LL45:
	# $76.0 @f64 = add @f64 0.1, 0.2
	.loc 1 36 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	addsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $78.0 @bool = equ @f64 $76.0, 0.3
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	sete al
	setnp r10b
	and al, r10b
	# if $78.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# goto L50
	jmp .LL50
.LL50:
	# $80.0 @bool = 0
	.loc 1 39 0
	mov cl, 0
	# $84.0 @bool = neq @s32 10, 10
	mov r10d, 10
	cmp r10d, 10
	setne al
	# if $84.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $88.0 @bool = neq @s32 0, 0
	.loc 1 39 0
	mov r10d, 0
	cmp r10d, 0
	setne al
	# $80.1 @bool = $80.0
	# if $88.0 then L54 else L56
	test al, al
	jnz .LL54
	jmp .LL56
.LL56:
	# if $80.1 then L51 else L52
	.loc 1 39 0
	test cl, cl
	jnz .LL51
	jmp .LL52
.LL52:
	# goto L53
	jmp .LL53
.LL53:
	# $91.0 @bool = 0
	.loc 1 42 0
	mov al, 0
	# $95.0 @bool = neq @s32 92, 92
	mov r10d, 92
	cmp r10d, 92
	setne cl
	# if $95.0 then L60 else L61
	test cl, cl
	jnz .LL60
	jmp .LL61
.LL61:
	# $99.0 @bool = neq @s32 39, 39
	.loc 1 42 0
	mov r10d, 39
	cmp r10d, 39
	setne cl
	# $91.1 @bool = $91.0
	# if $99.0 then L60 else L62
	test cl, cl
	jnz .LL60
	jmp .LL62
.LL62:
	# if $91.1 then L57 else L58
	.loc 1 42 0
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# $01.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.13
	ret
.LL57:
	# $01.1 @s32 = 13
	.loc 1 43 0
	mov eax, 13
	# $01.13 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL60:
	# $91.2 @bool = 1
	.loc 1 42 0
	mov al, 1
	# $91.1 @bool = $91.2
	# goto L62
	jmp .LL62
.LL51:
	# $01.2 @s32 = 12
	.loc 1 40 0
	mov eax, 12
	# $01.13 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL54:
	# $80.2 @bool = 1
	.loc 1 39 0
	mov al, 1
	# $80.1 @bool = $80.2
	mov cl, al
	# goto L56
	jmp .LL56
.LL48:
	# $01.3 @s32 = 11
	.loc 1 37 0
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL43:
	# $01.4 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL46:
	# stop "The difference doesn't fit into @u8"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 91
	jmp .Lstop
.LL34:
	# $01.5 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL41:
	# stop "The difference doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 93
	jmp .Lstop
.LL39:
	# stop "The sum doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.LL31:
	# $01.6 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL28:
	# $01.7 @s32 = 7
	.loc 1 23 0
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL25:
	# $01.8 @s32 = 6
	.loc 1 20 0
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL22:
	# $01.9 @s32 = 5
	.loc 1 17 0
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL17:
	# $01.10 @s32 = 4
	.loc 1 14 0
	mov eax, 4
	# $01.13 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL20:
	# stop "The sum doesn't fit into @s32"
	.loc 1 13 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 85
	jmp .Lstop
.LL12:
	# $01.11 @s32 = 3
	.loc 1 11 0
	mov eax, 3
	# $01.13 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL15:
	# stop "The difference doesn't fit into @s32"
	.loc 1 10 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 92
	jmp .Lstop
.LL7:
	# $01.12 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.13 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL10:
	# stop "The difference doesn't fit into @s32"
	.loc 1 7 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 91
	jmp .Lstop
.LL2:
	# $01.14 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.13 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL5:
	# stop "The sum doesn't fit into @s32"
	.loc 1 4 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 84
	jmp .Lstop
.size "main", .-"main"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	0.1
	.Lfloat1: .double	0.2
	.Lfloat2: .double	0.3
.section .rodata
	.Ltext3: .string	"arkoi_language/e2e/programs/numeric_literals.ark:32:8: The difference doesn't fit into @u8\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/numeric_literals.ark:29:32: The difference doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/numeric_literals.ark:29:8: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/numeric_literals.ark:13:9: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/numeric_literals.ark:10:8: The difference doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/numeric_literals.ark:7:8: The difference doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/numeric_literals.ark:4:8: The sum doesn't fit into @s32\012"
