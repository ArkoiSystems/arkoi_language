.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/block_endings.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] return_in_loop, 1
	.loc 1 2 0
	mov edi, 5
	call "arkoi_return_in_loop"
	# $06.0 @bool = neq @s32 $04.0, 5
	.loc 1 2 0
	cmp eax, 5
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 20
	# $10.0 @s32 = call[arkoi] return_in_loop, 1
	.loc 1 4 0
	mov edi, 20
	call "arkoi_return_in_loop"
	# $12.0 @bool = neq @s32 $10.0, 99
	.loc 1 4 0
	cmp eax, 99
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] return_after_loop_body, 1
	.loc 1 6 0
	mov edi, 5
	call "arkoi_return_after_loop_body"
	# $18.0 @bool = neq @s32 $16.0, 6
	.loc 1 6 0
	cmp eax, 6
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 0
	# $22.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 8 0
	mov edi, 0
	call "arkoi_loop_in_branches"
	# $24.0 @bool = neq @s32 $22.0, 10
	.loc 1 8 0
	cmp eax, 10
	setne al
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 1
	# $28.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 10 0
	mov edi, 1
	call "arkoi_loop_in_branches"
	# $30.0 @bool = neq @s32 $28.0, 20
	.loc 1 10 0
	cmp eax, 20
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 2
	# $34.0 @s32 = call[arkoi] loop_in_branches, 1
	.loc 1 12 0
	mov edi, 2
	call "arkoi_loop_in_branches"
	# $36.0 @bool = neq @s32 $34.0, 2
	.loc 1 12 0
	cmp eax, 2
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @s32 10
	# $40.0 @s32 = call[arkoi] branch_ends_loop, 1
	.loc 1 14 0
	mov edi, 10
	call "arkoi_branch_ends_loop"
	# $42.0 @bool = neq @s32 $40.0, 5
	.loc 1 14 0
	cmp eax, 5
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @s32 4
	# $46.0 @s32 = call[arkoi] nested_loops, 1
	.loc 1 16 0
	mov edi, 4
	call "arkoi_nested_loops"
	# $48.0 @bool = neq @s32 $46.0, 12
	.loc 1 16 0
	cmp eax, 12
	setne al
	# if $48.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @s32 1
	# $52.0 @s32 = call[arkoi] unreachable_code, 1
	.loc 1 18 0
	mov edi, 1
	call "arkoi_unreachable_code"
	# $54.0 @bool = neq @s32 $52.0, 10
	.loc 1 18 0
	cmp eax, 10
	setne al
	# if $54.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @s32 2
	# $58.0 @s32 = call[arkoi] unreachable_code, 1
	.loc 1 20 0
	mov edi, 2
	call "arkoi_unreachable_code"
	# $60.0 @bool = neq @s32 $58.0, 20
	.loc 1 20 0
	cmp eax, 20
	setne al
	# if $60.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $01.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.10
	leave
	ret
.LL29:
	# $01.1 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $01.2 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $01.3 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $01.4 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $01.5 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $01.6 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $01.7 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $01.8 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $01.9 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $01.11 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_return_in_loop"
.type "arkoi_return_in_loop", @function
"arkoi_return_in_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L34
	jmp .LL34
.LL34:
	# $05.0 @bool = lth @s32 $02.0, 10
	.loc 1 26 0
	cmp ecx, 10
	setl al
	# if $05.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $01.0 @s32 = 99
	.loc 1 28 0
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L33
	jmp .LL33
.LL33:
	# ret $01.1
	ret
.LL35:
	# $01.2 @s32 = $02.0
	.loc 1 27 0
	mov eax, ecx
	# $01.1 @s32 = $01.2
	# goto L33
	jmp .LL33
.size "arkoi_return_in_loop", .-"arkoi_return_in_loop"

.global "arkoi_return_after_loop_body"
.type "arkoi_return_after_loop_body", @function
"arkoi_return_after_loop_body":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# goto L39
	jmp .LL39
.LL39:
	# $05.0 @bool = lth @s32 $02.0, 10
	.loc 1 31 0
	cmp ecx, 10
	setl al
	# if $05.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# $01.0 @s32 = 99
	.loc 1 34 0
	mov eax, 99
	# $01.1 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# ret $01.1
	ret
.LL40:
	# $08.0 @s32 = add @s32 $02.0, 1
	.loc 1 32 0
	add ecx, 1
	# $09.0 @bool = status overflow $08.0
	seto al
	# if $09.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# $01.2 @s32 = $08.0
	.loc 1 33 0
	mov eax, ecx
	# $01.1 @s32 = $01.2
	# goto L38
	jmp .LL38
.LL42:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_return_after_loop_body", .-"arkoi_return_after_loop_body"

.global "arkoi_loop_in_branches"
.type "arkoi_loop_in_branches", @function
"arkoi_loop_in_branches":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $07.0 @bool = equ @s32 $02.0, 0
	.loc 1 39 0
	cmp ecx, 0
	sete al
	# if $07.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $17.0 @bool = equ @s32 $02.0, 1
	.loc 1 42 0
	cmp ecx, 1
	sete al
	# if $17.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $03.1 @s32 = $02.0
	mov eax, ecx
	# goto L56
	jmp .LL56
.LL56:
	# $03.4 @s32 = $03.1
	# goto L48
	jmp .LL48
.LL48:
	# ret $03.4
	ret
.LL54:
	# $03.2 @s32 = $02.0
	mov eax, ecx
	# goto L57
	jmp .LL57
.LL57:
	# $20.0 @bool = lth @s32 $03.2, 20
	.loc 1 43 0
	cmp eax, 20
	setl cl
	# if $20.0 then L58 else L59
	test cl, cl
	jnz .LL58
	jmp .LL59
.LL59:
	# $03.1 @s32 = $03.2
	# goto L56
	jmp .LL56
.LL58:
	# $23.0 @s32 = add @s32 $03.2, 1
	.loc 1 44 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $03.3 @s32 = $23.0
	.loc 1 44 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	# goto L57
	jmp .LL57
.LL60:
	# stop "The sum doesn't fit into @s32"
	.loc 1 44 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 83
	jmp .Lstop
.LL46:
	# $03.5 @s32 = $02.0
	mov eax, ecx
	# goto L49
	jmp .LL49
.LL49:
	# $10.0 @bool = lth @s32 $03.5, 10
	.loc 1 40 0
	cmp eax, 10
	setl cl
	# if $10.0 then L50 else L51
	test cl, cl
	jnz .LL50
	jmp .LL51
.LL51:
	# $03.4 @s32 = $03.5
	# goto L48
	jmp .LL48
.LL50:
	# $13.0 @s32 = add @s32 $03.5, 1
	.loc 1 41 0
	add eax, 1
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L52 else L53
	test cl, cl
	jnz .LL52
	jmp .LL53
.LL53:
	# $03.6 @s32 = $13.0
	.loc 1 41 0
	# $03.5 @s32 = $03.6
	# goto L49
	jmp .LL49
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 41 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_loop_in_branches", .-"arkoi_loop_in_branches"

.global "arkoi_branch_ends_loop"
.type "arkoi_branch_ends_loop", @function
"arkoi_branch_ends_loop":
	# $02.0 @s32 = $limit.0
	mov ecx, edi
	# $03.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $05.0 @s32 = 0
	.loc 1 50 0
	mov edx, 0
	# $05.1 @s32 = $05.0
	mov esi, edx
	# $03.1 @s32 = $03.0
	mov edx, eax
	# goto L64
	jmp .LL64
.LL64:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 51 0
	cmp esi, ecx
	setl al
	# if $09.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# ret $03.1
	mov eax, edx
	ret
.LL65:
	# $12.0 @s32 = add @s32 $05.1, 1
	.loc 1 52 0
	mov r10d, esi
	add r10d, 1
	mov edi, r10d
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# $05.2 @s32 = $12.0
	.loc 1 52 0
	mov esi, edi
	# $16.0 @bool = equ @s32 2, 0
	.loc 1 53 0
	mov r10d, 2
	cmp r10d, 0
	sete al
	# if $16.0 then L72 else L73
	test al, al
	jnz .LL72
	jmp .LL73
.LL73:
	# $17.0 @bool = equ @s32 2, -1
	.loc 1 53 0
	mov r10d, 2
	cmp r10d, -1
	sete al
	# if $17.0 then L76 else L75
	test al, al
	jnz .LL76
	jmp .LL75
.LL75:
	# $19.0 @s32 = div @s32 $12.0, 2
	.loc 1 53 0
	mov r11, rdx
	mov eax, edi
	cdq
	idiv DWORD PTR [rip + .Lint3]
	mov rdx, r11
	# $21.0 @s32 = mul @s32 $19.0, 2
	mov r10d, eax
	imul r10d, 2
	mov r8d, r10d
	# $22.0 @bool = status overflow $21.0
	seto al
	# if $22.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# $24.0 @bool = equ @s32 $21.0, $12.0
	.loc 1 53 0
	cmp r8d, edi
	sete al
	# if $24.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL70:
	# $03.2 @s32 = $03.1
	mov eax, edx
	# goto L71
	jmp .LL71
.LL71:
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	mov edx, eax
	# goto L64
	jmp .LL64
.LL69:
	# $27.0 @s32 = add @s32 $03.1, 1
	.loc 1 54 0
	add edx, 1
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L79 else L80
	test al, al
	jnz .LL79
	jmp .LL80
.LL80:
	# $03.3 @s32 = $27.0
	.loc 1 54 0
	mov eax, edx
	# $03.2 @s32 = $03.3
	# goto L71
	jmp .LL71
.LL79:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 83
	jmp .Lstop
.LL77:
	# stop "The product doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 87
	jmp .Lstop
.LL76:
	# $18.0 @bool = equ @s32 $12.0, -2147483648
	.loc 1 53 0
	cmp edi, -2147483648
	sete al
	# if $18.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL74:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 88
	jmp .Lstop
.LL72:
	# stop "Division by zero"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 70
	jmp .Lstop
.LL67:
	# stop "The sum doesn't fit into @s32"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_branch_ends_loop", .-"arkoi_branch_ends_loop"

.global "arkoi_nested_loops"
.type "arkoi_nested_loops", @function
"arkoi_nested_loops":
	# $02.0 @s32 = $n.0
	mov edx, edi
	# $03.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $05.0 @s32 = 0
	.loc 1 59 0
	mov ecx, 0
	# $05.1 @s32 = $05.0
	# $03.1 @s32 = $03.0
	mov esi, eax
	# goto L83
	jmp .LL83
.LL83:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 60 0
	cmp ecx, edx
	setl al
	# if $09.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# ret $03.1
	mov eax, esi
	ret
.LL84:
	# $12.0 @s32 = add @s32 $05.1, 1
	.loc 1 61 0
	add ecx, 1
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $05.2 @s32 = $12.0
	.loc 1 61 0
	# $14.0 @s32 = 0
	.loc 1 62 0
	mov eax, 0
	# $14.1 @s32 = $14.0
	mov edi, eax
	# $03.2 @s32 = $03.1
	# goto L88
	jmp .LL88
.LL88:
	# $18.0 @bool = lth @s32 $14.1, 3
	.loc 1 63 0
	cmp edi, 3
	setl al
	# if $18.0 then L89 else L90
	test al, al
	jnz .LL89
	jmp .LL90
.LL90:
	# $05.1 @s32 = $05.2
	# $03.1 @s32 = $03.2
	# goto L83
	jmp .LL83
.LL89:
	# $21.0 @s32 = add @s32 $14.1, 1
	.loc 1 64 0
	mov r10d, edi
	add r10d, 1
	mov eax, r10d
	# $22.0 @bool = status overflow $21.0
	seto dil
	# if $22.0 then L91 else L92
	test dil, dil
	jnz .LL91
	jmp .LL92
.LL92:
	# $14.2 @s32 = $21.0
	.loc 1 64 0
	# $25.0 @s32 = add @s32 $03.2, 1
	.loc 1 65 0
	add esi, 1
	# $26.0 @bool = status overflow $25.0
	seto dil
	# if $26.0 then L93 else L94
	test dil, dil
	jnz .LL93
	jmp .LL94
.LL94:
	# $03.3 @s32 = $25.0
	.loc 1 65 0
	# $14.1 @s32 = $14.2
	mov edi, eax
	# $03.2 @s32 = $03.3
	# goto L88
	jmp .LL88
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 83
	jmp .Lstop
.LL91:
	# stop "The sum doesn't fit into @s32"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 83
	jmp .Lstop
.LL86:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_nested_loops", .-"arkoi_nested_loops"

.global "arkoi_unreachable_code"
.type "arkoi_unreachable_code", @function
"arkoi_unreachable_code":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $05.0 @bool = equ @s32 $02.0, 1
	.loc 1 70 0
	cmp eax, 1
	sete al
	# if $05.0 then L97 else L98
	test al, al
	jnz .LL97
	jmp .LL98
.LL98:
	# $01.0 @s32 = 20
	.loc 1 73 0
	mov eax, 20
	# $01.1 @s32 = $01.0
	# goto L96
	jmp .LL96
.LL96:
	# ret $01.1
	ret
.LL97:
	# $01.2 @s32 = 10
	.loc 1 71 0
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L96
	jmp .LL96
.size "arkoi_unreachable_code", .-"arkoi_unreachable_code"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint3: .long	2
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/block_endings.ark:32:13: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/block_endings.ark:44:17: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/block_endings.ark:41:17: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/block_endings.ark:54:21: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: The product doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: The quotient doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/block_endings.ark:53:12: Division by zero\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/block_endings.ark:52:13: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/block_endings.ark:65:21: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/block_endings.ark:64:17: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/block_endings.ark:61:13: The sum doesn't fit into @s32\012"
