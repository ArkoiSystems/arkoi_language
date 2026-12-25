.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/recursion_and_loops.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] factorial_recursive, 1
	.loc 1 2 0
	mov edi, 5
	call "arkoi_factorial_recursive"
	# $06.0 @bool = neq @s32 $04.0, 120
	.loc 1 2 0
	cmp eax, 120
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] factorial_while, 1
	.loc 1 4 0
	mov edi, 5
	call "arkoi_factorial_while"
	# $12.0 @bool = neq @s32 $10.0, 120
	.loc 1 4 0
	cmp eax, 120
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 10
	# $16.0 @s32 = call[arkoi] fibonacci, 1
	.loc 1 6 0
	mov edi, 10
	call "arkoi_fibonacci"
	# $18.0 @bool = neq @s32 $16.0, 55
	.loc 1 6 0
	cmp eax, 55
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 1
	# $22.0 @s32 = call[arkoi] classify, 1
	.loc 1 8 0
	mov edi, 1
	call "arkoi_classify"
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
	# arg @s32 2
	# $28.0 @s32 = call[arkoi] classify, 1
	.loc 1 10 0
	mov edi, 2
	call "arkoi_classify"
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
	# arg @s32 3
	# $34.0 @s32 = call[arkoi] classify, 1
	.loc 1 12 0
	mov edi, 3
	call "arkoi_classify"
	# $36.0 @bool = neq @s32 $34.0, 30
	.loc 1 12 0
	cmp eax, 30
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
	# $40.0 @s32 = call[arkoi] sum_of_even, 1
	.loc 1 14 0
	mov edi, 10
	call "arkoi_sum_of_even"
	# $42.0 @bool = neq @s32 $40.0, 30
	.loc 1 14 0
	cmp eax, 30
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# $01.0 @s32 = 0
	.loc 1 16 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.7
	leave
	ret
.LL20:
	# $01.1 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.7 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL17:
	# $01.2 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.7 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL14:
	# $01.3 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.7 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL11:
	# $01.4 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.7 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL8:
	# $01.5 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.7 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL5:
	# $01.6 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.7 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL2:
	# $01.8 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.7 @s32 = $01.8
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_factorial_recursive"
.type "arkoi_factorial_recursive", @function
"arkoi_factorial_recursive":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $n.0
	mov ebx, edi
	# $05.0 @bool = loe @s32 $02.0, 1
	.loc 1 19 0
	cmp ebx, 1
	setle al
	# if $05.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $10.0 @s32 = sub @s32 $02.0, 1
	.loc 1 21 0
	mov r10d, ebx
	sub r10d, 1
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# arg @s32 $10.0
	# $13.0 @s32 = call[arkoi] factorial_recursive, 1
	.loc 1 21 0
	mov edi, ecx
	call "arkoi_factorial_recursive"
	# $14.0 @s32 = mul @s32 $02.0, $13.0
	.loc 1 21 0
	mov r10d, ebx
	imul r10d, eax
	mov eax, r10d
	# $01.1 @s32 = $14.0
	# goto L24
	jmp .LL24
.LL24:
	# ret $01.1
	pop rbx
	leave
	ret
.LL28:
	# stop "The difference doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 96
	jmp .Lstop
.LL25:
	# $01.2 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $01.1 @s32 = $01.2
	# goto L24
	jmp .LL24
.size "arkoi_factorial_recursive", .-"arkoi_factorial_recursive"

.global "arkoi_factorial_while"
.type "arkoi_factorial_while", @function
"arkoi_factorial_while":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @s32 = 1
	.loc 1 24 0
	mov eax, 1
	# $03.1 @s32 = $03.0
	mov edx, eax
	# $02.1 @s32 = $02.0
	# goto L32
	jmp .LL32
.LL32:
	# $07.0 @bool = gth @s32 $02.1, 1
	.loc 1 25 0
	cmp ecx, 1
	setg al
	# if $07.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# ret $03.1
	mov eax, edx
	ret
.LL33:
	# $10.0 @s32 = mul @s32 $03.1, $02.1
	.loc 1 26 0
	mov r10d, edx
	imul r10d, ecx
	mov eax, r10d
	# $03.2 @s32 = $10.0
	mov edx, eax
	# $13.0 @s32 = sub @s32 $02.1, 1
	.loc 1 27 0
	sub ecx, 1
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $02.2 @s32 = $13.0
	.loc 1 27 0
	mov eax, ecx
	# $03.1 @s32 = $03.2
	# $02.1 @s32 = $02.2
	mov ecx, eax
	# goto L32
	jmp .LL32
.LL35:
	# stop "The difference doesn't fit into @s32"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 96
	jmp .Lstop
.size "arkoi_factorial_while", .-"arkoi_factorial_while"

.global "arkoi_fibonacci"
.type "arkoi_fibonacci", @function
"arkoi_fibonacci":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = $n.0
	mov ebx, edi
	# $05.0 @bool = loe @s32 $02.0, 1
	.loc 1 31 0
	cmp ebx, 1
	setle al
	# if $05.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# goto L41
	jmp .LL41
.LL41:
	# $09.0 @s32 = sub @s32 $02.0, 1
	.loc 1 33 0
	mov r10d, ebx
	sub r10d, 1
	mov ecx, r10d
	# $10.0 @bool = status overflow $09.0
	seto al
	# if $10.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# arg @s32 $09.0
	# $12.0 @s32 = call[arkoi] fibonacci, 1
	.loc 1 33 0
	mov edi, ecx
	call "arkoi_fibonacci"
	mov r12d, eax
	# $15.0 @s32 = sub @s32 $02.0, 2
	.loc 1 33 0
	mov r10d, ebx
	sub r10d, 2
	mov ecx, r10d
	# $16.0 @bool = status overflow $15.0
	seto al
	# if $16.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# arg @s32 $15.0
	# $18.0 @s32 = call[arkoi] fibonacci, 1
	.loc 1 33 0
	mov edi, ecx
	call "arkoi_fibonacci"
	# $19.0 @s32 = add @s32 $12.0, $18.0
	.loc 1 33 0
	mov r10d, r12d
	add r10d, eax
	mov eax, r10d
	# $20.0 @bool = status overflow $19.0
	seto cl
	# if $20.0 then L46 else L47
	test cl, cl
	jnz .LL46
	jmp .LL47
.LL47:
	# $01.1 @s32 = $19.0
	# goto L38
	.loc 1 33 0
	jmp .LL38
.LL38:
	# ret $01.1
	pop r12
	pop rbx
	leave
	ret
.LL46:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 89
	jmp .Lstop
.LL44:
	# stop "The difference doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 96
	jmp .Lstop
.LL42:
	# stop "The difference doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 96
	jmp .Lstop
.LL39:
	# $01.2 @s32 = $02.0
	.loc 1 32 0
	mov eax, ebx
	# $01.1 @s32 = $01.2
	# goto L38
	jmp .LL38
.size "arkoi_fibonacci", .-"arkoi_fibonacci"

.global "arkoi_classify"
.type "arkoi_classify", @function
"arkoi_classify":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $05.0 @bool = equ @s32 $02.0, 1
	.loc 1 37 0
	cmp ecx, 1
	sete al
	# if $05.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $09.0 @bool = equ @s32 $02.0, 2
	.loc 1 39 0
	cmp ecx, 2
	sete al
	# if $09.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $01.0 @s32 = 30
	.loc 1 42 0
	mov eax, 30
	# $01.2 @s32 = $01.0
	# goto L49
	jmp .LL49
.LL49:
	# ret $01.2
	ret
.LL53:
	# $01.1 @s32 = 20
	.loc 1 40 0
	mov eax, 20
	# $01.2 @s32 = $01.1
	# goto L49
	jmp .LL49
.LL50:
	# $01.3 @s32 = 10
	.loc 1 38 0
	mov eax, 10
	# $01.2 @s32 = $01.3
	# goto L49
	jmp .LL49
.size "arkoi_classify", .-"arkoi_classify"

.global "arkoi_sum_of_even"
.type "arkoi_sum_of_even", @function
"arkoi_sum_of_even":
	# $02.0 @s32 = $limit.0
	mov ecx, edi
	# $03.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $05.0 @s32 = 0
	.loc 1 47 0
	mov edx, 0
	# $05.1 @s32 = $05.0
	# $03.1 @s32 = $03.0
	mov esi, eax
	# goto L58
	jmp .LL58
.LL58:
	# $09.0 @bool = loe @s32 $05.1, $02.0
	.loc 1 48 0
	cmp edx, ecx
	setle al
	# if $09.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# ret $03.1
	mov eax, esi
	ret
.LL59:
	# $13.0 @s32 = div @s32 $05.1, 2
	.loc 1 49 0
	mov r10, rax
	mov r11, rdx
	mov eax, edx
	cdq
	idiv DWORD PTR [rip + .Lint5]
	mov rdx, r11
	# $15.0 @s32 = mul @s32 $13.0, 2
	imul eax, 2
	# $16.0 @s32 = sub @s32 $05.1, $15.0
	mov r10d, edx
	sub r10d, eax
	mov eax, r10d
	# $17.0 @bool = status overflow $16.0
	seto dil
	# if $17.0 then L64 else L65
	test dil, dil
	jnz .LL64
	jmp .LL65
.LL65:
	# $19.0 @bool = equ @s32 $16.0, 0
	.loc 1 49 0
	cmp eax, 0
	sete al
	# if $19.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $03.2 @s32 = $03.1
	# goto L63
	jmp .LL63
.LL63:
	# $26.0 @s32 = add @s32 $05.1, 1
	.loc 1 51 0
	mov r10d, edx
	add r10d, 1
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	seto dl
	# if $27.0 then L68 else L69
	test dl, dl
	jnz .LL68
	jmp .LL69
.LL69:
	# $05.2 @s32 = $26.0
	.loc 1 51 0
	# $05.1 @s32 = $05.2
	mov edx, eax
	# $03.1 @s32 = $03.2
	# goto L58
	jmp .LL58
.LL68:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 89
	jmp .Lstop
.LL61:
	# $22.0 @s32 = add @s32 $03.1, $05.1
	.loc 1 50 0
	mov r10d, esi
	add r10d, edx
	mov eax, r10d
	# $23.0 @bool = status overflow $22.0
	seto sil
	# if $23.0 then L66 else L67
	test sil, sil
	jnz .LL66
	jmp .LL67
.LL67:
	# $03.3 @s32 = $22.0
	.loc 1 50 0
	# $03.2 @s32 = $03.3
	mov esi, eax
	# goto L63
	jmp .LL63
.LL66:
	# stop "The sum doesn't fit into @s32"
	.loc 1 50 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL64:
	# stop "The difference doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 96
	jmp .Lstop
.size "arkoi_sum_of_even", .-"arkoi_sum_of_even"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint5: .long	2
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:21:36: The difference doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:27:13: The difference doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:12: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:41: The difference doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:22: The difference doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:51:13: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:50:19: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:49:12: The difference doesn't fit into @s32\012"
