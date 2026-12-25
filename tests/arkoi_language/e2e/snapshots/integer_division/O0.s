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
	# $06.0 @s32 = div @s32 -7, 2
	mov r10, rax
	mov r11, rdx
	mov eax, -7
	cdq
	idiv DWORD PTR [rip + .Lint0]
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $07.0 @s32 = -3
	mov eax, -3
	# $08.0 @bool = neq @s32 $06.0, -3
	cmp ecx, -3
	setne al
	# if $08.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $10.0 @s32 = 7
	.loc 1 19 0
	mov eax, 7
	# $11.0 @s32 = -2
	mov eax, -2
	# $12.0 @s32 = div @s32 7, -2
	mov r10, rax
	mov r11, rdx
	mov eax, 7
	cdq
	idiv DWORD PTR [rip + .Lint1]
	mov rdx, r11
	# $13.0 @s32 = -3
	mov ecx, -3
	# $14.0 @bool = neq @s32 $12.0, -3
	cmp eax, -3
	setne al
	# if $14.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $16.0 @s32 = -7
	.loc 1 21 0
	mov eax, -7
	# $17.0 @s32 = -7
	mov eax, -7
	# $18.0 @s32 = div @s32 -7, -7
	mov r10, rax
	mov r11, rdx
	mov eax, -7
	cdq
	idiv DWORD PTR [rip + .Lint2]
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $19.0 @s32 = 1
	mov eax, 1
	# $20.0 @bool = neq @s32 $18.0, 1
	cmp ecx, 1
	setne al
	# if $20.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# $22.0 @s32 = 0
	.loc 1 23 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L18
	jmp .LL18
.LL18:
	# $23.0 @s32 = $01.3
	# ret $23.0
	ret
.LL25:
	# $21.0 @s32 = 3
	.loc 1 22 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L18
	jmp .LL18
.LL22:
	# $15.0 @s32 = 2
	.loc 1 20 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L18
	jmp .LL18
.LL19:
	# $09.0 @s32 = 1
	.loc 1 18 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L18
	jmp .LL18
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
	# $06.0 @u32 = div @u32 4000000000, 2
	mov r10, rax
	mov r11, rdx
	mov eax, 4000000000
	xor edx, edx
	div DWORD PTR [rip + .Lint3]
	mov rdx, r11
	# $07.0 @u32 = 2000000000
	mov ecx, 2000000000
	# $08.0 @bool = neq @u32 $06.0, 2000000000
	cmp eax, 2000000000
	setne al
	# if $08.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# goto L32
	jmp .LL32
.LL32:
	# $10.0 @u32 = 4000000000
	.loc 1 30 0
	mov eax, 4000000000
	# $11.0 @u32 = 4000000000
	mov eax, 4000000000
	# $12.0 @u32 = div @u32 4000000000, 4000000000
	mov r10, rax
	mov r11, rdx
	mov eax, 4000000000
	xor edx, edx
	div DWORD PTR [rip + .Lint4]
	mov rdx, r11
	# $13.0 @u32 = 1
	mov ecx, 1
	# $14.0 @bool = neq @u32 $12.0, 1
	cmp eax, 1
	setne al
	# if $14.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# $16.0 @s32 = 0
	.loc 1 32 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L29
	jmp .LL29
.LL29:
	# $17.0 @s32 = $01.2
	# ret $17.0
	ret
.LL33:
	# $15.0 @s32 = 5
	.loc 1 31 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.2 @s32 = $01.1
	# goto L29
	jmp .LL29
.LL30:
	# $09.0 @s32 = 4
	.loc 1 29 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.2 @s32 = $01.3
	# goto L29
	jmp .LL29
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
	# $06.0 @s64 = div @s64 5000000000, 1000000000
	mov r10, rax
	mov r11, rdx
	mov rax, 5000000000
	cqo
	idiv QWORD PTR [rip + .Lint5]
	mov rcx, rax
	mov rax, r10
	mov rdx, r11
	# $07.0 @s64 = 5
	mov rax, 5
	# $08.0 @bool = neq @s64 $06.0, 5
	cmp rcx, 5
	setne al
	# if $08.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $11.0 @s64 = -9000000000
	.loc 1 38 0
	mov rax, -9000000000
	# $10.0 @s64 = -9000000000
	mov rax, -9000000000
	# $12.0 @s64 = -9000000000
	.loc 1 39 0
	mov rax, -9000000000
	# $13.0 @s64 = 5000000000
	mov rax, 5000000000
	# $14.0 @s64 = div @s64 -9000000000, 5000000000
	mov r10, rax
	mov r11, rdx
	mov rax, -9000000000
	cqo
	idiv QWORD PTR [rip + .Lint6]
	mov rcx, rax
	mov rax, r10
	mov rdx, r11
	# $15.0 @s64 = -1
	mov rax, -1
	# $16.0 @bool = neq @s64 $14.0, -1
	cmp rcx, -1
	setne al
	# if $16.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $19.0 @u64 = 18446744073709551615
	.loc 1 41 0
	mov rax, 18446744073709551615
	# $18.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# $20.0 @u64 = 18446744073709551615
	.loc 1 42 0
	mov rax, 18446744073709551615
	# $21.0 @u64 = 4294967295
	mov rax, 4294967295
	# $22.0 @u64 = div @u64 18446744073709551615, 4294967295
	mov r10, rax
	mov r11, rdx
	mov rax, 18446744073709551615
	xor rdx, rdx
	div QWORD PTR [rip + .Lint7]
	mov rcx, rax
	mov rax, r10
	mov rdx, r11
	# $23.0 @u64 = 4294967297
	mov rax, 4294967297
	# $24.0 @bool = neq @u64 $22.0, 4294967297
	mov r11, 4294967297
	cmp rcx, r11
	setne al
	# if $24.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $26.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L37
	jmp .LL37
.LL37:
	# $27.0 @s32 = $01.3
	# ret $27.0
	ret
.LL44:
	# $25.0 @s32 = 8
	.loc 1 43 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.1
	# goto L37
	jmp .LL37
.LL41:
	# $17.0 @s32 = 7
	.loc 1 40 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.2
	# goto L37
	jmp .LL37
.LL38:
	# $09.0 @s32 = 6
	.loc 1 37 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.4
	# goto L37
	jmp .LL37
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
	# $13.0 @s32 = div @s32 600, 3
	mov r10, rax
	mov r11, rdx
	mov eax, 600
	cdq
	idiv DWORD PTR [rip + .Lint8]
	mov rdx, r11
	# $10.0 @s32 = $13.0
	mov edx, eax
	# $14.0 @s32 = 1
	.loc 1 53 0
	mov eax, 1
	# $15.0 @s32 = 2
	mov eax, 2
	# $16.0 @s32 = add @s32 1, 2
	mov r10d, 1
	add r10d, 2
	mov ecx, r10d
	# $17.0 @bool = status overflow $16.0
	seto al
	# if $17.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $18.0 @s32 = 3
	.loc 1 53 0
	mov eax, 3
	# $19.0 @s32 = add @s32 $16.0, 3
	add ecx, 3
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $21.0 @s32 = 600
	.loc 1 53 0
	mov eax, 600
	# $22.0 @s32 = add @s32 $19.0, 600
	mov r10d, ecx
	add r10d, 600
	mov eax, r10d
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L56 else L57
	test cl, cl
	jnz .LL56
	jmp .LL57
.LL57:
	# $24.0 @s32 = $10.0
	.loc 1 53 0
	mov ecx, edx
	# $25.0 @s32 = add @s32 $22.0, $24.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# $27.0 @s32 = 806
	.loc 1 53 0
	mov eax, 806
	# $28.0 @bool = neq @s32 $25.0, 806
	cmp ecx, 806
	setne al
	# if $28.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# $30.0 @s32 = 0
	.loc 1 55 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L48
	jmp .LL48
.LL48:
	# $31.0 @s32 = $01.1
	# ret $31.0
	ret
.LL49:
	# $29.0 @s32 = 9
	.loc 1 54 0
	mov eax, 9
	# $01.2 @s32 = 9
	mov eax, 9
	# $01.1 @s32 = $01.2
	# goto L48
	jmp .LL48
.LL58:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL56:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL54:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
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
	# $05.0 @s32 = div @s32 20, 3
	mov r10, rax
	mov r11, rdx
	mov eax, 20
	cdq
	idiv DWORD PTR [rip + .Lint10]
	mov rdx, r11
	# $06.0 @s32 = div @s32 100, $05.0
	mov r10, rax
	mov r11, rdx
	mov eax, 100
	cdq
	idiv r10d
	mov ecx, eax
	mov rax, r10
	mov rdx, r11
	# $07.0 @s32 = 16
	mov eax, 16
	# $08.0 @bool = neq @s32 $06.0, 16
	cmp ecx, 16
	setne al
	# if $08.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# $10.0 @s32 = 0
	.loc 1 61 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L61
	jmp .LL61
.LL61:
	# $11.0 @s32 = $01.1
	# ret $11.0
	ret
.LL62:
	# $09.0 @s32 = 10
	.loc 1 60 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L61
	jmp .LL61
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
	.Lint3: .long	2
	.Lint4: .long	4000000000
	.Lint5: .quad	1000000000
	.Lint6: .quad	5000000000
	.Lint7: .quad	4294967295
	.Lint8: .long	3
	.Lint10: .long	3
.section .rodata
	.Ltext9: .string	"arkoi_language/e2e/programs/integer_division.ark:53:8: The sum doesn't fit into @s32\012"
