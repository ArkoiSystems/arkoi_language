.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/integer_division.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] signed_division, 0
	.loc 1 2 0
	call "arkoi_signed_division"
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
	# $06.0 @s32 = call[arkoi] unsigned_division, 0
	.loc 1 4 0
	call "arkoi_unsigned_division"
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
	# $10.0 @s32 = call[arkoi] wide_division, 0
	.loc 1 6 0
	call "arkoi_wide_division"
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
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @s32 = call[arkoi] live_values, 0
	.loc 1 8 0
	call "arkoi_live_values"
	# $15.0 @s32 = 0
	.loc 1 8 0
	mov ecx, 0
	# $16.0 @bool = neq @s32 $14.0, 0
	cmp eax, 0
	setne al
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $18.0 @s32 = call[arkoi] nested_division, 0
	.loc 1 10 0
	call "arkoi_nested_division"
	mov ecx, eax
	# $19.0 @s32 = 0
	.loc 1 10 0
	mov eax, 0
	# $20.0 @bool = neq @s32 $18.0, 0
	cmp ecx, 0
	setne al
	# if $20.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $22.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $23.0 @s32 = $01.5
	# ret $23.0
	leave
	ret
.LL14:
	# $21.0 @s32 = call[arkoi] nested_division, 0
	.loc 1 11 0
	call "arkoi_nested_division"
	# $01.1 @s32 = $21.0
	.loc 1 11 0
	# $01.5 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL11:
	# $17.0 @s32 = call[arkoi] live_values, 0
	.loc 1 9 0
	call "arkoi_live_values"
	# $01.2 @s32 = $17.0
	.loc 1 9 0
	# $01.5 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] wide_division, 0
	.loc 1 7 0
	call "arkoi_wide_division"
	# $01.3 @s32 = $13.0
	.loc 1 7 0
	# $01.5 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] unsigned_division, 0
	.loc 1 5 0
	call "arkoi_unsigned_division"
	# $01.4 @s32 = $09.0
	.loc 1 5 0
	# $01.5 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] signed_division, 0
	.loc 1 3 0
	call "arkoi_signed_division"
	# $01.6 @s32 = $05.0
	.loc 1 3 0
	# $01.5 @s32 = $01.6
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_signed_division"
.type "arkoi_signed_division", @function
"arkoi_signed_division":
	# $03.0 @s32 = -7
	.loc 1 16 0
	mov eax, -7
	# $02.0 @s32 = -7
	mov eax, -7
	# $04.0 @s32 = -7
	.loc 1 17 0
	mov eax, -7
	# $05.0 @s32 = 2
	mov eax, 2
	# $06.0 @bool = equ @s32 2, 0
	mov r10d, 2
	cmp r10d, 0
	sete al
	# if $06.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $07.0 @bool = equ @s32 2, -1
	.loc 1 17 0
	mov r10d, 2
	cmp r10d, -1
	sete al
	# if $07.0 then L26 else L25
	test al, al
	jnz .LL26
	jmp .LL25
.LL25:
	# $09.0 @s32 = div @s32 -7, 2
	.loc 1 17 0
	mov r10, rax
	mov r11, rdx
	mov eax, -7
	cdq
	idiv DWORD PTR [rip + .Lint0]
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $10.0 @s32 = -3
	mov eax, -3
	# $11.0 @bool = neq @s32 $09.0, -3
	cmp ecx, -3
	setne al
	# if $11.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $13.0 @s32 = 7
	.loc 1 19 0
	mov eax, 7
	# $14.0 @s32 = -2
	mov eax, -2
	# $15.0 @bool = equ @s32 -2, 0
	mov r10d, -2
	cmp r10d, 0
	sete al
	# if $15.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# $16.0 @bool = equ @s32 -2, -1
	.loc 1 19 0
	mov r10d, -2
	cmp r10d, -1
	sete al
	# if $16.0 then L34 else L33
	test al, al
	jnz .LL34
	jmp .LL33
.LL33:
	# $18.0 @s32 = div @s32 7, -2
	.loc 1 19 0
	mov r10, rax
	mov r11, rdx
	mov eax, 7
	cdq
	idiv DWORD PTR [rip + .Lint1]
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $19.0 @s32 = -3
	mov eax, -3
	# $20.0 @bool = neq @s32 $18.0, -3
	cmp ecx, -3
	setne al
	# if $20.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $22.0 @s32 = -7
	.loc 1 21 0
	mov eax, -7
	# $23.0 @s32 = -7
	mov eax, -7
	# $24.0 @bool = equ @s32 -7, 0
	mov r10d, -7
	cmp r10d, 0
	sete al
	# if $24.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# $25.0 @bool = equ @s32 -7, -1
	.loc 1 21 0
	mov r10d, -7
	cmp r10d, -1
	sete al
	# if $25.0 then L42 else L41
	test al, al
	jnz .LL42
	jmp .LL41
.LL41:
	# $27.0 @s32 = div @s32 -7, -7
	.loc 1 21 0
	mov r11, rdx
	mov eax, -7
	cdq
	idiv DWORD PTR [rip + .Lint2]
	mov rdx, r11
	# $28.0 @s32 = 1
	mov ecx, 1
	# $29.0 @bool = neq @s32 $27.0, 1
	cmp eax, 1
	setne al
	# if $29.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $31.0 @s32 = 0
	.loc 1 23 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L18
	jmp .LL18
.LL18:
	# $32.0 @s32 = $01.3
	# ret $32.0
	ret
.LL35:
	# $30.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L18
	jmp .LL18
.LL42:
	# $26.0 @bool = equ @s32 -7, -2147483648
	.loc 1 21 0
	mov r10d, -7
	cmp r10d, -2147483648
	sete al
	# if $26.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL40:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 90
	jmp .Lstop
.LL38:
	# stop "Division by zero"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 72
	jmp .Lstop
.LL27:
	# $21.0 @s32 = 2
	.loc 1 20 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L18
	jmp .LL18
.LL34:
	# $17.0 @bool = equ @s32 7, -2147483648
	.loc 1 19 0
	mov r10d, 7
	cmp r10d, -2147483648
	sete al
	# if $17.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL32:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 90
	jmp .Lstop
.LL30:
	# stop "Division by zero"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 72
	jmp .Lstop
.LL19:
	# $12.0 @s32 = 1
	.loc 1 18 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L18
	jmp .LL18
.LL26:
	# $08.0 @bool = equ @s32 -7, -2147483648
	.loc 1 17 0
	mov r10d, -7
	cmp r10d, -2147483648
	sete al
	# if $08.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL24:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 17 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 90
	jmp .Lstop
.LL22:
	# stop "Division by zero"
	.loc 1 17 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 72
	jmp .Lstop
.size "arkoi_signed_division", .-"arkoi_signed_division"

.global "arkoi_unsigned_division"
.type "arkoi_unsigned_division", @function
"arkoi_unsigned_division":
	# $03.0 @u32 = 4000000000
	.loc 1 27 0
	mov eax, 4000000000
	# $02.0 @u32 = 4000000000
	mov eax, 4000000000
	# $04.0 @u32 = 4000000000
	.loc 1 28 0
	mov eax, 4000000000
	# $05.0 @u32 = 2
	mov eax, 2
	# $06.0 @bool = equ @u32 2, 0
	mov r10d, 2
	cmp r10d, 0
	sete al
	# if $06.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# $07.0 @u32 = div @u32 4000000000, 2
	.loc 1 28 0
	mov r11, rdx
	mov eax, 4000000000
	xor edx, edx
	div DWORD PTR [rip + .Lint9]
	mov rdx, r11
	# $08.0 @u32 = 2000000000
	mov ecx, 2000000000
	# $09.0 @bool = neq @u32 $07.0, 2000000000
	cmp eax, 2000000000
	setne al
	# if $09.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# goto L47
	jmp .LL47
.LL47:
	# $11.0 @u32 = 4000000000
	.loc 1 30 0
	mov eax, 4000000000
	# $12.0 @u32 = 4000000000
	mov eax, 4000000000
	# $13.0 @bool = equ @u32 4000000000, 0
	mov r10d, 4000000000
	cmp r10d, 0
	sete al
	# if $13.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $14.0 @u32 = div @u32 4000000000, 4000000000
	.loc 1 30 0
	mov r11, rdx
	mov eax, 4000000000
	xor edx, edx
	div DWORD PTR [rip + .Lint10]
	mov rdx, r11
	# $15.0 @u32 = 1
	mov ecx, 1
	# $16.0 @bool = neq @u32 $14.0, 1
	cmp eax, 1
	setne al
	# if $16.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $18.0 @s32 = 0
	.loc 1 32 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L44
	jmp .LL44
.LL44:
	# $19.0 @s32 = $01.2
	# ret $19.0
	ret
.LL50:
	# $17.0 @s32 = 5
	.loc 1 31 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.2 @s32 = $01.1
	# goto L44
	jmp .LL44
.LL53:
	# stop "Division by zero"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 72
	jmp .Lstop
.LL45:
	# $10.0 @s32 = 4
	.loc 1 29 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.2 @s32 = $01.3
	# goto L44
	jmp .LL44
.LL48:
	# stop "Division by zero"
	.loc 1 28 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 72
	jmp .Lstop
.size "arkoi_unsigned_division", .-"arkoi_unsigned_division"

.global "arkoi_wide_division"
.type "arkoi_wide_division", @function
"arkoi_wide_division":
	# $03.0 @s64 = 5000000000
	.loc 1 35 0
	mov rax, 5000000000
	# $02.0 @s64 = 5000000000
	mov rax, 5000000000
	# $04.0 @s64 = 5000000000
	.loc 1 36 0
	mov rax, 5000000000
	# $05.0 @s64 = 1000000000
	mov rax, 1000000000
	# $06.0 @bool = equ @s64 1000000000, 0
	mov r10, 1000000000
	cmp r10, 0
	sete al
	# if $06.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $07.0 @bool = equ @s64 1000000000, -1
	.loc 1 36 0
	mov r10, 1000000000
	cmp r10, -1
	sete al
	# if $07.0 then L64 else L63
	test al, al
	jnz .LL64
	jmp .LL63
.LL63:
	# $09.0 @s64 = div @s64 5000000000, 1000000000
	.loc 1 36 0
	mov r11, rdx
	mov rax, 5000000000
	cqo
	idiv QWORD PTR [rip + .Lint13]
	mov rdx, r11
	# $10.0 @s64 = 5
	mov rcx, 5
	# $11.0 @bool = neq @s64 $09.0, 5
	cmp rax, 5
	setne al
	# if $11.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L59
	jmp .LL59
.LL59:
	# $14.0 @s64 = -9000000000
	.loc 1 38 0
	mov rax, -9000000000
	# $13.0 @s64 = -9000000000
	mov rax, -9000000000
	# $15.0 @s64 = -9000000000
	.loc 1 39 0
	mov rax, -9000000000
	# $16.0 @s64 = 5000000000
	mov rax, 5000000000
	# $17.0 @bool = equ @s64 5000000000, 0
	mov r10, 5000000000
	cmp r10, 0
	sete al
	# if $17.0 then L68 else L69
	test al, al
	jnz .LL68
	jmp .LL69
.LL69:
	# $18.0 @bool = equ @s64 5000000000, -1
	.loc 1 39 0
	mov r10, 5000000000
	cmp r10, -1
	sete al
	# if $18.0 then L72 else L71
	test al, al
	jnz .LL72
	jmp .LL71
.LL71:
	# $20.0 @s64 = div @s64 -9000000000, 5000000000
	.loc 1 39 0
	mov r10, rax
	mov r11, rdx
	mov rax, -9000000000
	cqo
	idiv QWORD PTR [rip + .Lint14]
	mov rcx, rax
	mov rax, r10
	mov rdx, r11
	# $21.0 @s64 = -1
	mov rax, -1
	# $22.0 @bool = neq @s64 $20.0, -1
	cmp rcx, -1
	setne al
	# if $22.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# goto L67
	jmp .LL67
.LL67:
	# $25.0 @u64 = 18446744073709551615
	.loc 1 41 0
	mov rax, 18446744073709551615
	# $24.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# $26.0 @u64 = 18446744073709551615
	.loc 1 42 0
	mov rax, 18446744073709551615
	# $27.0 @u64 = 4294967295
	mov rax, 4294967295
	# $28.0 @bool = equ @u64 4294967295, 0
	mov r10, 4294967295
	cmp r10, 0
	sete al
	# if $28.0 then L76 else L77
	test al, al
	jnz .LL76
	jmp .LL77
.LL77:
	# $29.0 @u64 = div @u64 18446744073709551615, 4294967295
	.loc 1 42 0
	mov r11, rdx
	mov rax, 18446744073709551615
	xor rdx, rdx
	div QWORD PTR [rip + .Lint15]
	mov rdx, r11
	# $30.0 @u64 = 4294967297
	mov rcx, 4294967297
	# $31.0 @bool = neq @u64 $29.0, 4294967297
	mov r11, 4294967297
	cmp rax, r11
	setne al
	# if $31.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# $33.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L56
	jmp .LL56
.LL56:
	# $34.0 @s32 = $01.3
	# ret $34.0
	ret
.LL73:
	# $32.0 @s32 = 8
	.loc 1 43 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L56
	jmp .LL56
.LL76:
	# stop "Division by zero"
	.loc 1 42 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 72
	jmp .Lstop
.LL65:
	# $23.0 @s32 = 7
	.loc 1 40 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L56
	jmp .LL56
.LL72:
	# $19.0 @bool = equ @s64 -9000000000, -9223372036854775808
	.loc 1 39 0
	mov r10, -9000000000
	mov r11, -9223372036854775808
	cmp r10, r11
	sete al
	# if $19.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL70:
	# stop "The quotient doesn't fit into @s64"
	.loc 1 39 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 90
	jmp .Lstop
.LL68:
	# stop "Division by zero"
	.loc 1 39 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 72
	jmp .Lstop
.LL57:
	# $12.0 @s32 = 6
	.loc 1 37 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L56
	jmp .LL56
.LL64:
	# $08.0 @bool = equ @s64 5000000000, -9223372036854775808
	.loc 1 36 0
	mov r10, 5000000000
	mov r11, -9223372036854775808
	cmp r10, r11
	sete al
	# if $08.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL62:
	# stop "The quotient doesn't fit into @s64"
	.loc 1 36 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 90
	jmp .Lstop
.LL60:
	# stop "Division by zero"
	.loc 1 36 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 72
	jmp .Lstop
.size "arkoi_wide_division", .-"arkoi_wide_division"

.global "arkoi_live_values"
.type "arkoi_live_values", @function
"arkoi_live_values":
	# $03.0 @s32 = 1
	.loc 1 48 0
	mov eax, 1
	# $02.0 @s32 = 1
	mov eax, 1
	# $05.0 @s32 = 2
	.loc 1 49 0
	mov eax, 2
	# $04.0 @s32 = 2
	mov eax, 2
	# $07.0 @s32 = 3
	.loc 1 50 0
	mov eax, 3
	# $06.0 @s32 = 3
	mov eax, 3
	# $09.0 @s32 = 600
	.loc 1 51 0
	mov eax, 600
	# $08.0 @s32 = 600
	mov eax, 600
	# $11.0 @s32 = 600
	.loc 1 52 0
	mov eax, 600
	# $12.0 @s32 = 3
	mov eax, 3
	# $13.0 @bool = equ @s32 3, 0
	mov r10d, 3
	cmp r10d, 0
	sete al
	# if $13.0 then L80 else L81
	test al, al
	jnz .LL80
	jmp .LL81
.LL81:
	# $14.0 @bool = equ @s32 3, -1
	.loc 1 52 0
	mov r10d, 3
	cmp r10d, -1
	sete al
	# if $14.0 then L84 else L83
	test al, al
	jnz .LL84
	jmp .LL83
.LL83:
	# $16.0 @s32 = div @s32 600, 3
	.loc 1 52 0
	mov r11, rdx
	mov eax, 600
	cdq
	idiv DWORD PTR [rip + .Lint21]
	mov rdx, r11
	# $10.0 @s32 = $16.0
	mov edx, eax
	# $17.0 @s32 = 1
	.loc 1 53 0
	mov eax, 1
	# $18.0 @s32 = 2
	mov eax, 2
	# $19.0 @s32 = add @s32 1, 2
	mov r10d, 1
	add r10d, 2
	mov ecx, r10d
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L88 else L89
	test al, al
	jnz .LL88
	jmp .LL89
.LL89:
	# $21.0 @s32 = 3
	.loc 1 53 0
	mov eax, 3
	# $22.0 @s32 = add @s32 $19.0, 3
	mov r10d, ecx
	add r10d, 3
	mov eax, r10d
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L90 else L91
	test cl, cl
	jnz .LL90
	jmp .LL91
.LL91:
	# $24.0 @s32 = 600
	.loc 1 53 0
	mov ecx, 600
	# $25.0 @s32 = add @s32 $22.0, 600
	mov r10d, eax
	add r10d, 600
	mov ecx, r10d
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L92 else L93
	test al, al
	jnz .LL92
	jmp .LL93
.LL93:
	# $27.0 @s32 = $10.0
	.loc 1 53 0
	mov eax, edx
	# $28.0 @s32 = add @s32 $25.0, $27.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $29.0 @bool = status overflow $28.0
	seto cl
	# if $29.0 then L94 else L95
	test cl, cl
	jnz .LL94
	jmp .LL95
.LL95:
	# $30.0 @s32 = 806
	.loc 1 53 0
	mov ecx, 806
	# $31.0 @bool = neq @s32 $28.0, 806
	cmp eax, 806
	setne al
	# if $31.0 then L85 else L86
	test al, al
	jnz .LL85
	jmp .LL86
.LL86:
	# $33.0 @s32 = 0
	.loc 1 55 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L79
	jmp .LL79
.LL79:
	# $34.0 @s32 = $01.1
	# ret $34.0
	ret
.LL85:
	# $32.0 @s32 = 9
	.loc 1 54 0
	mov eax, 9
	# $01.2 @s32 = 9
	mov eax, 9
	# $01.1 @s32 = $01.2
	# goto L79
	jmp .LL79
.LL94:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL92:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL90:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL88:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL84:
	# $15.0 @bool = equ @s32 600, -2147483648
	.loc 1 52 0
	mov r10d, 600
	cmp r10d, -2147483648
	sete al
	# if $15.0 then L82 else L83
	test al, al
	jnz .LL82
	jmp .LL83
.LL82:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 91
	jmp .Lstop
.LL80:
	# stop "Division by zero"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 73
	jmp .Lstop
.size "arkoi_live_values", .-"arkoi_live_values"

.global "arkoi_nested_division"
.type "arkoi_nested_division", @function
"arkoi_nested_division":
	# $02.0 @s32 = 100
	.loc 1 59 0
	mov eax, 100
	# $03.0 @s32 = 20
	mov eax, 20
	# $04.0 @s32 = 3
	mov eax, 3
	# $05.0 @bool = equ @s32 3, 0
	mov r10d, 3
	cmp r10d, 0
	sete al
	# if $05.0 then L101 else L102
	test al, al
	jnz .LL101
	jmp .LL102
.LL102:
	# $06.0 @bool = equ @s32 3, -1
	.loc 1 59 0
	mov r10d, 3
	cmp r10d, -1
	sete al
	# if $06.0 then L105 else L104
	test al, al
	jnz .LL105
	jmp .LL104
.LL104:
	# $08.0 @s32 = div @s32 20, 3
	.loc 1 59 0
	mov r10, rax
	mov r11, rdx
	mov eax, 20
	cdq
	idiv DWORD PTR [rip + .Lint25]
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $09.0 @bool = equ @s32 $08.0, 0
	cmp ecx, 0
	sete al
	# if $09.0 then L106 else L107
	test al, al
	jnz .LL106
	jmp .LL107
.LL107:
	# $10.0 @bool = equ @s32 $08.0, -1
	.loc 1 59 0
	cmp ecx, -1
	sete al
	# if $10.0 then L110 else L109
	test al, al
	jnz .LL110
	jmp .LL109
.LL109:
	# $12.0 @s32 = div @s32 100, $08.0
	.loc 1 59 0
	mov r11, rdx
	mov eax, 100
	cdq
	idiv ecx
	mov rdx, r11
	# $13.0 @s32 = 16
	mov ecx, 16
	# $14.0 @bool = neq @s32 $12.0, 16
	cmp eax, 16
	setne al
	# if $14.0 then L98 else L99
	test al, al
	jnz .LL98
	jmp .LL99
.LL99:
	# $16.0 @s32 = 0
	.loc 1 61 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L97
	jmp .LL97
.LL97:
	# $17.0 @s32 = $01.1
	# ret $17.0
	ret
.LL98:
	# $15.0 @s32 = 10
	.loc 1 60 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L97
	jmp .LL97
.LL110:
	# $11.0 @bool = equ @s32 100, -2147483648
	.loc 1 59 0
	mov r10d, 100
	cmp r10d, -2147483648
	sete al
	# if $11.0 then L108 else L109
	test al, al
	jnz .LL108
	jmp .LL109
.LL108:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 90
	jmp .Lstop
.LL106:
	# stop "Division by zero"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 72
	jmp .Lstop
.LL105:
	# $07.0 @bool = equ @s32 20, -2147483648
	.loc 1 59 0
	mov r10d, 20
	cmp r10d, -2147483648
	sete al
	# if $07.0 then L103 else L104
	test al, al
	jnz .LL103
	jmp .LL104
.LL103:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext28]
	mov rdx, 91
	jmp .Lstop
.LL101:
	# stop "Division by zero"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext29]
	mov rdx, 73
	jmp .Lstop
.size "arkoi_nested_division", .-"arkoi_nested_division"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint0: .long	2
	.Lint1: .long	-2
	.Lint2: .long	-7
	.Lint9: .long	2
	.Lint10: .long	4000000000
	.Lint13: .quad	1000000000
	.Lint14: .quad	5000000000
	.Lint15: .quad	4294967295
	.Lint21: .long	3
	.Lint25: .long	3
.section .rodata
	.Ltext3: .string	"arkoi_language/e2e/programs/integer_division.ark:21:8: The quotient doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/integer_division.ark:21:8: Division by zero\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/integer_division.ark:19:8: The quotient doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/integer_division.ark:19:8: Division by zero\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/integer_division.ark:17:8: The quotient doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/integer_division.ark:17:8: Division by zero\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/integer_division.ark:30:8: Division by zero\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/integer_division.ark:28:8: Division by zero\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/integer_division.ark:42:8: Division by zero\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/integer_division.ark:39:8: The quotient doesn't fit into @s64\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/integer_division.ark:39:8: Division by zero\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/integer_division.ark:36:8: The quotient doesn't fit into @s64\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/integer_division.ark:36:8: Division by zero\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/integer_division.ark:53:8: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/integer_division.ark:52:14: The quotient doesn't fit into @s32\012"
	.Ltext24: .string	"arkoi_language/e2e/programs/integer_division.ark:52:14: Division by zero\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/integer_division.ark:59:8: The quotient doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/integer_division.ark:59:8: Division by zero\012"
	.Ltext28: .string	"arkoi_language/e2e/programs/integer_division.ark:59:15: The quotient doesn't fit into @s32\012"
	.Ltext29: .string	"arkoi_language/e2e/programs/integer_division.ark:59:15: Division by zero\012"
