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
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# $08.0 @s32 = 42
	.loc 1 4 0
	mov eax, 42
	# $09.0 @bool = neq @s32 $06.0, 42
	cmp ecx, 42
	setne al
	# if $09.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $11.0 @s32 = 41
	.loc 1 7 0
	mov eax, 41
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = sub @s32 41, 1
	mov r10d, 41
	sub r10d, 1
	mov ecx, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L10 else L11
	test al, al
	jnz .LL10
	jmp .LL11
.LL11:
	# $15.0 @s32 = 40
	.loc 1 7 0
	mov eax, 40
	# $16.0 @bool = neq @s32 $13.0, 40
	cmp ecx, 40
	setne al
	# if $16.0 then L7 else L8
	test al, al
	jnz .LL7
	jmp .LL8
.LL8:
	# goto L9
	jmp .LL9
.LL9:
	# $18.0 @s32 = 41
	.loc 1 10 0
	mov eax, 41
	# $19.0 @s32 = -1
	mov eax, -1
	# $20.0 @s32 = sub @s32 41, -1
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
	# $22.0 @s32 = 42
	.loc 1 10 0
	mov ecx, 42
	# $23.0 @bool = neq @s32 $20.0, 42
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
	# $25.0 @s32 = -1
	.loc 1 13 0
	mov eax, -1
	# $26.0 @s32 = 1
	mov eax, 1
	# $27.0 @s32 = add @s32 -1, 1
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
	# $29.0 @s32 = 0
	.loc 1 13 0
	mov eax, 0
	# $30.0 @bool = neq @s32 $27.0, 0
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
	# $32.0 @u8 = 101
	.loc 1 16 0
	mov al, 101
	# $33.0 @s32 = cast @u8 101
	mov r10b, 101
	movzx eax, r10b
	# $34.0 @s32 = 101
	mov ecx, 101
	# $35.0 @bool = neq @s32 $33.0, 101
	cmp eax, 101
	setne al
	# if $35.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $37.0 @u8 = 46
	.loc 1 19 0
	mov al, 46
	# $38.0 @s32 = cast @u8 46
	mov r10b, 46
	movzx ecx, r10b
	# $39.0 @s32 = 46
	mov eax, 46
	# $40.0 @bool = neq @s32 $38.0, 46
	cmp ecx, 46
	setne al
	# if $40.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $42.0 @u8 = 69
	.loc 1 22 0
	mov al, 69
	# $43.0 @s32 = cast @u8 69
	mov r10b, 69
	movzx ecx, r10b
	# $44.0 @s32 = 69
	mov eax, 69
	# $45.0 @bool = neq @s32 $43.0, 69
	cmp ecx, 69
	setne al
	# if $45.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $48.0 @u32 = 0
	.loc 1 25 0
	mov eax, 0
	# $47.0 @u32 = 0
	mov eax, 0
	# $49.0 @u32 = 0
	.loc 1 26 0
	mov eax, 0
	# $50.0 @u32 = 0
	mov eax, 0
	# $51.0 @bool = neq @u32 0, 0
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
	# $53.0 @s32 = 255
	.loc 1 29 0
	mov eax, 255
	# $54.0 @s32 = 10
	mov eax, 10
	# $55.0 @s32 = add @s32 255, 10
	mov r10d, 255
	add r10d, 10
	mov ecx, r10d
	# $56.0 @bool = status overflow $55.0
	seto al
	# if $56.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# $57.0 @s32 = 15
	.loc 1 29 0
	mov eax, 15
	# $58.0 @s32 = add @s32 $55.0, 15
	add ecx, 15
	# $59.0 @bool = status overflow $58.0
	seto al
	# if $59.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $60.0 @s32 = 1000
	.loc 1 29 0
	mov eax, 1000
	# $61.0 @s32 = 720
	mov eax, 720
	# $62.0 @s32 = sub @s32 1000, 720
	mov r10d, 1000
	sub r10d, 720
	mov edx, r10d
	# $63.0 @bool = status overflow $62.0
	seto al
	# if $63.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $64.0 @bool = neq @s32 $58.0, $62.0
	.loc 1 29 0
	cmp ecx, edx
	setne al
	# if $64.0 then L34 else L35
	test al, al
	jnz .LL34
	jmp .LL35
.LL35:
	# goto L36
	jmp .LL36
.LL36:
	# $66.0 @u8 = 5
	.loc 1 32 0
	mov al, 5
	# $67.0 @u8 = cast @u8 5
	mov al, 5
	# $68.0 @u8 = 1
	mov cl, 1
	# $69.0 @u8 = sub @u8 $67.0, 1
	mov r10b, al
	sub r10b, 1
	mov cl, r10b
	# $70.0 @bool = status overflow $69.0
	setc al
	# if $70.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $71.0 @u8 = 4
	.loc 1 32 0
	mov al, 4
	# $72.0 @bool = neq @u8 $69.0, 4
	cmp cl, 4
	setne al
	# if $72.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# goto L45
	jmp .LL45
.LL45:
	# $74.0 @f64 = 0.1
	.loc 1 36 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $75.0 @f64 = 0.2
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $76.0 @f64 = add @f64 0.1, 0.2
	movsd xmm10, QWORD PTR [rip + .Lfloat2]
	addsd xmm10, QWORD PTR [rip + .Lfloat3]
	movsd xmm8, xmm10
	# $77.0 @f64 = 0.3
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $78.0 @bool = equ @f64 $76.0, 0.3
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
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
	mov dl, 0
	# $81.0 @u8 = 10
	mov al, 10
	# $82.0 @s32 = cast @u8 10
	mov r10b, 10
	movzx ecx, r10b
	# $83.0 @s32 = 10
	mov eax, 10
	# $84.0 @bool = neq @s32 $82.0, 10
	cmp ecx, 10
	setne al
	# if $84.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $85.0 @u8 = 0
	.loc 1 39 0
	mov al, 0
	# $86.0 @s32 = cast @u8 0
	mov r10b, 0
	movzx eax, r10b
	# $87.0 @s32 = 0
	mov ecx, 0
	# $88.0 @bool = neq @s32 $86.0, 0
	cmp eax, 0
	setne al
	# $80.1 @bool = $80.0
	mov cl, dl
	# if $88.0 then L54 else L56
	test al, al
	jnz .LL54
	jmp .LL56
.LL56:
	# $89.0 @bool = $80.1
	.loc 1 39 0
	mov al, cl
	# if $89.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# goto L53
	jmp .LL53
.LL53:
	# $91.0 @bool = 0
	.loc 1 42 0
	mov dl, 0
	# $92.0 @u8 = 92
	mov al, 92
	# $93.0 @s32 = cast @u8 92
	mov r10b, 92
	movzx eax, r10b
	# $94.0 @s32 = 92
	mov ecx, 92
	# $95.0 @bool = neq @s32 $93.0, 92
	cmp eax, 92
	setne al
	# if $95.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $96.0 @u8 = 39
	.loc 1 42 0
	mov al, 39
	# $97.0 @s32 = cast @u8 39
	mov r10b, 39
	movzx eax, r10b
	# $98.0 @s32 = 39
	mov ecx, 39
	# $99.0 @bool = neq @s32 $97.0, 39
	cmp eax, 39
	setne cl
	# $91.1 @bool = $91.0
	mov al, dl
	# if $99.0 then L60 else L62
	test cl, cl
	jnz .LL60
	jmp .LL62
.LL62:
	# $100.0 @bool = $91.1
	.loc 1 42 0
	# if $100.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# $102.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $103.0 @s32 = $01.13
	# ret $103.0
	ret
.LL57:
	# $101.0 @s32 = 13
	.loc 1 43 0
	mov eax, 13
	# $01.1 @s32 = 13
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
	# $90.0 @s32 = 12
	.loc 1 40 0
	mov eax, 12
	# $01.2 @s32 = 12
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
	# $79.0 @s32 = 11
	.loc 1 37 0
	mov eax, 11
	# $01.3 @s32 = 11
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL43:
	# $73.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.4 @s32 = 10
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL46:
	# stop "The difference doesn't fit into @u8"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 91
	jmp .Lstop
.LL34:
	# $65.0 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.5 @s32 = 9
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL41:
	# stop "The difference doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 93
	jmp .Lstop
.LL39:
	# stop "The sum doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 29 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL31:
	# $52.0 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.6 @s32 = 8
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL28:
	# $46.0 @s32 = 7
	.loc 1 23 0
	mov eax, 7
	# $01.7 @s32 = 7
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL25:
	# $41.0 @s32 = 6
	.loc 1 20 0
	mov eax, 6
	# $01.8 @s32 = 6
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL22:
	# $36.0 @s32 = 5
	.loc 1 17 0
	mov eax, 5
	# $01.9 @s32 = 5
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL17:
	# $31.0 @s32 = 4
	.loc 1 14 0
	mov eax, 4
	# $01.10 @s32 = 4
	mov eax, 4
	# $01.13 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL20:
	# stop "The sum doesn't fit into @s32"
	.loc 1 13 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL12:
	# $24.0 @s32 = 3
	.loc 1 11 0
	mov eax, 3
	# $01.11 @s32 = 3
	mov eax, 3
	# $01.13 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL15:
	# stop "The difference doesn't fit into @s32"
	.loc 1 10 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 92
	jmp .Lstop
.LL7:
	# $17.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.12 @s32 = 2
	mov eax, 2
	# $01.13 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL10:
	# stop "The difference doesn't fit into @s32"
	.loc 1 7 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 91
	jmp .Lstop
.LL2:
	# $10.0 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.14 @s32 = 1
	mov eax, 1
	# $01.13 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL5:
	# stop "The sum doesn't fit into @s32"
	.loc 1 4 0
	lea rsi, QWORD PTR [rip + .Ltext12]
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
	.Lfloat2: .double	0.1
	.Lfloat3: .double	0.2
	.Lfloat4: .double	0.3
	.Lfloat5: .double	0.3
.section .rodata
	.Ltext6: .string	"arkoi_language/e2e/programs/numeric_literals.ark:32:8: The difference doesn't fit into @u8\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/numeric_literals.ark:29:32: The difference doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/numeric_literals.ark:29:8: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/numeric_literals.ark:13:9: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/numeric_literals.ark:10:8: The difference doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/numeric_literals.ark:7:8: The difference doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/numeric_literals.ark:4:8: The sum doesn't fit into @s32\012"
