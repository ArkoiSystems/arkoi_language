.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/calling_conventions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 40
	# arg @s32 2
	# $06.0 @s32 = call[c] add, 2
	.loc 1 2 0
	mov edi, 40
	mov esi, 2
	call "add"
	# $08.0 @bool = neq @s32 $06.0, 42
	.loc 1 2 0
	cmp eax, 42
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 21
	# $12.0 @s32 = call[arkoi] twice, 1
	.loc 1 4 0
	mov edi, 21
	call "arkoi_twice"
	# $14.0 @bool = neq @s32 $12.0, 42
	.loc 1 4 0
	cmp eax, 42
	setne al
	# if $14.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @f64 1.5
	# $18.0 @f64 = call[c] rax, 1
	.loc 1 6 0
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	call "rax"
	movsd xmm8, xmm0
	# $20.0 @bool = neq @f64 $18.0, 3
	.loc 1 6 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 5
	# $24.0 @s32 = call[c] mod, 1
	.loc 1 8 0
	mov edi, 5
	call "mod"
	# $26.0 @bool = neq @s32 $24.0, 42
	.loc 1 8 0
	cmp eax, 42
	setne al
	# if $26.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 70
	# arg @s64 8
	# $44.0 @s64 = call[c] stack_arguments, 8
	.loc 1 10 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 70
	mov QWORD PTR [rsp + 8], 8
	call "stack_arguments"
	add rsp, 16
	# $46.0 @bool = neq @s64 $44.0, 99
	.loc 1 10 0
	cmp rax, 99
	setne al
	# if $46.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 5
	# $50.0 @s32 = call[c] countdown, 1
	.loc 1 12 0
	mov edi, 5
	call "countdown"
	# $52.0 @bool = neq @s32 $50.0, 15
	.loc 1 12 0
	cmp eax, 15
	setne al
	# if $52.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $54.0 @s32 = call[c] L1, 0
	.loc 1 14 0
	call "L1"
	# $56.0 @bool = neq @s32 $54.0, 7
	.loc 1 14 0
	cmp eax, 7
	setne al
	# if $56.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $58.0 @f64 = call[c] float0, 0
	.loc 1 16 0
	call "float0"
	movsd xmm8, xmm0
	# $60.0 @bool = neq @f64 $58.0, 0.5
	.loc 1 16 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	setne al
	setp r10b
	or al, r10b
	# if $60.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @s64 9
	# $64.0 @s64 = call[c] int0, 1
	.loc 1 18 0
	mov rdi, 9
	call "int0"
	# $66.0 @bool = neq @s64 $64.0, 3
	.loc 1 18 0
	cmp rax, 3
	setne al
	# if $66.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $01.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.9 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.9
	leave
	ret
.LL26:
	# $01.1 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.9 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL23:
	# $01.2 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.9 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL20:
	# $01.3 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.9 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL17:
	# $01.4 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.9 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL14:
	# $01.5 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.9 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL11:
	# $01.6 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.9 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL8:
	# $01.7 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.9 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL5:
	# $01.8 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.9 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL2:
	# $01.10 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.9 @s32 = $01.10
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "add"
.type "add", @function
"add":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = $a.0
	mov r12d, edi
	# $03.0 @s32 = $b.0
	mov ebx, esi
	# arg @s32 $02.0
	# $06.0 @s32 = call[arkoi] twice, 1
	.loc 1 24 0
	mov edi, r12d
	call "arkoi_twice"
	# $08.0 @s32 = sub @s32 $06.0, $02.0
	.loc 1 24 0
	mov r10d, eax
	sub r10d, r12d
	mov ecx, r10d
	# $09.0 @bool = status overflow $08.0
	seto al
	# if $09.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $11.0 @s32 = add @s32 $08.0, $03.0
	.loc 1 24 0
	add ecx, ebx
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# ret $11.0
	mov eax, ecx
	pop r12
	pop rbx
	leave
	ret
.LL33:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL31:
	# stop "The difference doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 96
	jmp .Lstop
.size "add", .-"add"

.global "arkoi_twice"
.type "arkoi_twice", @function
"arkoi_twice":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $05.0 @s32 = mul @s32 $02.0, 2
	.loc 1 27 0
	imul eax, 2
	# $06.0 @bool = status overflow $05.0
	seto cl
	# if $06.0 then L37 else L38
	test cl, cl
	jnz .LL37
	jmp .LL38
.LL38:
	# ret $05.0
	ret
.LL37:
	# stop "The product doesn't fit into @s32"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 93
	jmp .Lstop
.size "arkoi_twice", .-"arkoi_twice"

.global "rax"
.type "rax", @function
"rax":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $05.0 @f64 = mul @f64 $02.0, 2
	.loc 1 31 0
	mulsd xmm8, QWORD PTR [rip + .Lfloat6]
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "rax", .-"rax"

.global "mod"
.type "mod", @function
"mod":
	enter 0, 0
	# $02.0 @s32 = $x.0
	mov eax, edi
	# arg @s32 $02.0
	# arg @s32 37
	# $07.0 @s32 = call[c] add, 2
	.loc 1 34 0
	mov edi, eax
	mov esi, 37
	call "add"
	# ret $07.0
	leave
	ret
.size "mod", .-"mod"

.global "stack_arguments"
.type "stack_arguments", @function
"stack_arguments":
	enter 16, 0
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	# $04.0 @s64 = $c.0
	mov QWORD PTR [rbp - 8], rdx
	# $05.0 @s64 = $d.0
	mov rdx, rcx
	# $06.0 @s64 = $e.0
	mov rax, r8
	# $07.0 @s64 = $f.0
	# $08.0 @s64 = $g.0
	mov r8, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rcx, QWORD PTR [rbp + 24]
	# $12.0 @s64 = add @s64 $02.0, $03.0
	.loc 1 37 0
	add rdi, rsi
	# $13.0 @bool = status overflow $12.0
	seto sil
	# if $13.0 then L45 else L46
	test sil, sil
	jnz .LL45
	jmp .LL46
.LL46:
	# $15.0 @s64 = add @s64 $12.0, $04.0
	.loc 1 37 0
	mov r10, rdi
	add r10, QWORD PTR [rbp - 8]
	mov rsi, r10
	# $16.0 @bool = status overflow $15.0
	seto dil
	# if $16.0 then L47 else L48
	test dil, dil
	jnz .LL47
	jmp .LL48
.LL48:
	# $18.0 @s64 = add @s64 $15.0, $05.0
	.loc 1 37 0
	add rsi, rdx
	# $19.0 @bool = status overflow $18.0
	seto dl
	# if $19.0 then L49 else L50
	test dl, dl
	jnz .LL49
	jmp .LL50
.LL50:
	# $21.0 @s64 = add @s64 $18.0, $06.0
	.loc 1 37 0
	mov r10, rsi
	add r10, rax
	mov rax, r10
	# $22.0 @bool = status overflow $21.0
	seto dl
	# if $22.0 then L51 else L52
	test dl, dl
	jnz .LL51
	jmp .LL52
.LL52:
	# $24.0 @s64 = add @s64 $21.0, $07.0
	.loc 1 37 0
	mov r10, rax
	add r10, r9
	mov rdx, r10
	# $25.0 @bool = status overflow $24.0
	seto al
	# if $25.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $27.0 @s64 = add @s64 $24.0, $08.0
	.loc 1 37 0
	mov r10, rdx
	add r10, r8
	mov rax, r10
	# $28.0 @bool = status overflow $27.0
	seto dl
	# if $28.0 then L55 else L56
	test dl, dl
	jnz .LL55
	jmp .LL56
.LL56:
	# $30.0 @s64 = add @s64 $27.0, $09.0
	.loc 1 37 0
	add rax, rcx
	# $31.0 @bool = status overflow $30.0
	seto cl
	# if $31.0 then L57 else L58
	test cl, cl
	jnz .LL57
	jmp .LL58
.LL58:
	# ret $30.0
	leave
	ret
.LL57:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL55:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL53:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL51:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL49:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL47:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL45:
	# stop "The sum doesn't fit into @s64"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.size "stack_arguments", .-"stack_arguments"

.global "countdown"
.type "countdown", @function
"countdown":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $n.0
	mov ebx, edi
	# $05.0 @bool = equ @s32 $02.0, 0
	.loc 1 41 0
	cmp ebx, 0
	sete al
	# if $05.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# goto L63
	jmp .LL63
.LL63:
	# $10.0 @s32 = sub @s32 $02.0, 1
	.loc 1 43 0
	mov r10d, ebx
	sub r10d, 1
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L64 else L65
	test al, al
	jnz .LL64
	jmp .LL65
.LL65:
	# arg @s32 $10.0
	# $13.0 @s32 = call[arkoi] arkoi_countdown, 1
	.loc 1 43 0
	mov edi, ecx
	call "arkoi_arkoi_countdown"
	# $14.0 @s32 = add @s32 $02.0, $13.0
	.loc 1 43 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $15.0 @bool = status overflow $14.0
	seto cl
	# if $15.0 then L66 else L67
	test cl, cl
	jnz .LL66
	jmp .LL67
.LL67:
	# $01.1 @s32 = $14.0
	# goto L60
	.loc 1 43 0
	jmp .LL60
.LL60:
	# ret $01.1
	pop rbx
	leave
	ret
.LL66:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 89
	jmp .Lstop
.LL64:
	# stop "The difference doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 96
	jmp .Lstop
.LL61:
	# $01.2 @s32 = 0
	.loc 1 42 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L60
	jmp .LL60
.size "countdown", .-"countdown"

.global "arkoi_arkoi_countdown"
.type "arkoi_arkoi_countdown", @function
"arkoi_arkoi_countdown":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $n.0
	mov ebx, edi
	# $05.0 @bool = equ @s32 $02.0, 0
	.loc 1 46 0
	cmp ebx, 0
	sete al
	# if $05.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL71:
	# goto L72
	jmp .LL72
.LL72:
	# $10.0 @s32 = sub @s32 $02.0, 1
	.loc 1 48 0
	mov r10d, ebx
	sub r10d, 1
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# arg @s32 $10.0
	# $13.0 @s32 = call[c] countdown, 1
	.loc 1 48 0
	mov edi, ecx
	call "countdown"
	# $14.0 @s32 = add @s32 $02.0, $13.0
	.loc 1 48 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $15.0 @bool = status overflow $14.0
	seto cl
	# if $15.0 then L75 else L76
	test cl, cl
	jnz .LL75
	jmp .LL76
.LL76:
	# $01.1 @s32 = $14.0
	# goto L69
	.loc 1 48 0
	jmp .LL69
.LL69:
	# ret $01.1
	pop rbx
	leave
	ret
.LL75:
	# stop "The sum doesn't fit into @s32"
	.loc 1 48 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 89
	jmp .Lstop
.LL73:
	# stop "The difference doesn't fit into @s32"
	.loc 1 48 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 96
	jmp .Lstop
.LL70:
	# $01.2 @s32 = 0
	.loc 1 47 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L69
	jmp .LL69
.size "arkoi_arkoi_countdown", .-"arkoi_arkoi_countdown"

.global "L1"
.type "L1", @function
"L1":
	# ret 7
	mov eax, 7
	ret
.size "L1", .-"L1"

.global "float0"
.type "float0", @function
"float0":
	# ret 0.5
	movsd xmm0, QWORD PTR [rip + .Lfloat12]
	ret
.size "float0", .-"float0"

.global "int0"
.type "int0", @function
"int0":
	# $02.0 @s64 = $x.0
	mov rcx, rdi
	# $05.0 @bool = equ @s64 3, 0
	.loc 1 58 0
	mov r10, 3
	cmp r10, 0
	sete al
	# if $05.0 then L83 else L84
	test al, al
	jnz .LL83
	jmp .LL84
.LL84:
	# $06.0 @bool = equ @s64 3, -1
	.loc 1 58 0
	mov r10, 3
	cmp r10, -1
	sete al
	# if $06.0 then L87 else L86
	test al, al
	jnz .LL87
	jmp .LL86
.LL86:
	# $08.0 @s64 = div @s64 $02.0, 3
	.loc 1 58 0
	mov r11, rdx
	mov rax, rcx
	cqo
	idiv QWORD PTR [rip + .Lint13]
	mov rdx, r11
	# ret $08.0
	ret
.LL87:
	# $07.0 @bool = equ @s64 $02.0, -9223372036854775808
	.loc 1 58 0
	mov r11, -9223372036854775808
	cmp rcx, r11
	sete al
	# if $07.0 then L85 else L86
	test al, al
	jnz .LL85
	jmp .LL86
.LL85:
	# stop "The quotient doesn't fit into @s64"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 94
	jmp .Lstop
.LL83:
	# stop "Division by zero"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 76
	jmp .Lstop
.size "int0", .-"int0"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	1.5
	.Lfloat1: .double	3
	.Lfloat2: .double	0.5
	.Lfloat6: .double	2
	.Lfloat12: .double	0.5
	.Lint13: .quad	3
.section .rodata
	.Ltext3: .string	"arkoi_language/e2e/programs/calling_conventions.ark:24:12: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/calling_conventions.ark:24:12: The difference doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/calling_conventions.ark:27:12: The product doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/calling_conventions.ark:37:12: The sum doesn't fit into @s64\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/calling_conventions.ark:43:12: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/calling_conventions.ark:43:32: The difference doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/calling_conventions.ark:48:12: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/calling_conventions.ark:48:26: The difference doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/calling_conventions.ark:58:12: The quotient doesn't fit into @s64\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/calling_conventions.ark:58:12: Division by zero\012"
