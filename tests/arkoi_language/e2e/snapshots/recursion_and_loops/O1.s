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
	# $10.0 @s32 = sub @s32 $02.0, 1
	.loc 1 21 0
	mov r10d, ebx
	sub r10d, 1
	mov eax, r10d
	# arg @s32 $10.0
	# $12.0 @s32 = call[arkoi] factorial_recursive, 1
	mov edi, eax
	call "arkoi_factorial_recursive"
	# $13.0 @s32 = mul @s32 $02.0, $12.0
	.loc 1 21 0
	mov r10d, ebx
	imul r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $13.0
	# $01.1 @s32 = $01.0
	# goto L24
	jmp .LL24
.LL24:
	# ret $01.1
	pop rbx
	leave
	ret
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
	mov edx, edi
	# $03.0 @s32 = 1
	.loc 1 24 0
	mov eax, 1
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# $02.1 @s32 = $02.0
	# goto L30
	jmp .LL30
.LL30:
	# $07.0 @bool = gth @s32 $02.1, 1
	.loc 1 25 0
	cmp edx, 1
	setg al
	# if $07.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# ret $03.1
	mov eax, ecx
	ret
.LL31:
	# $10.0 @s32 = mul @s32 $03.1, $02.1
	.loc 1 26 0
	mov r10d, ecx
	imul r10d, edx
	mov eax, r10d
	# $03.2 @s32 = $10.0
	mov ecx, eax
	# $13.0 @s32 = sub @s32 $02.1, 1
	.loc 1 27 0
	mov r10d, edx
	sub r10d, 1
	mov eax, r10d
	# $02.2 @s32 = $13.0
	# $03.1 @s32 = $03.2
	# $02.1 @s32 = $02.2
	mov edx, eax
	# goto L30
	jmp .LL30
.size "arkoi_factorial_while", .-"arkoi_factorial_while"

.global "arkoi_fibonacci"
.type "arkoi_fibonacci", @function
"arkoi_fibonacci":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = $n.0
	mov r12d, edi
	# $05.0 @bool = loe @s32 $02.0, 1
	.loc 1 31 0
	cmp r12d, 1
	setle al
	# if $05.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $09.0 @s32 = sub @s32 $02.0, 1
	.loc 1 33 0
	mov r10d, r12d
	sub r10d, 1
	mov eax, r10d
	# arg @s32 $09.0
	# $11.0 @s32 = call[arkoi] fibonacci, 1
	mov edi, eax
	call "arkoi_fibonacci"
	mov ebx, eax
	# $14.0 @s32 = sub @s32 $02.0, 2
	.loc 1 33 0
	mov r10d, r12d
	sub r10d, 2
	mov eax, r10d
	# arg @s32 $14.0
	# $16.0 @s32 = call[arkoi] fibonacci, 1
	mov edi, eax
	call "arkoi_fibonacci"
	# $17.0 @s32 = add @s32 $11.0, $16.0
	.loc 1 33 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $17.0
	# $01.1 @s32 = $01.0
	# goto L34
	jmp .LL34
.LL34:
	# ret $01.1
	pop r12
	pop rbx
	leave
	ret
.LL35:
	# $01.2 @s32 = $02.0
	.loc 1 32 0
	mov eax, r12d
	# $01.1 @s32 = $01.2
	# goto L34
	jmp .LL34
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
	# if $05.0 then L40 else L41
	test al, al
	jnz .LL40
	jmp .LL41
.LL41:
	# $09.0 @bool = equ @s32 $02.0, 2
	.loc 1 39 0
	cmp ecx, 2
	sete al
	# if $09.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# $01.0 @s32 = 30
	.loc 1 42 0
	mov eax, 30
	# $01.2 @s32 = $01.0
	# goto L39
	jmp .LL39
.LL39:
	# ret $01.2
	ret
.LL43:
	# $01.1 @s32 = 20
	.loc 1 40 0
	mov eax, 20
	# $01.2 @s32 = $01.1
	# goto L39
	jmp .LL39
.LL40:
	# $01.3 @s32 = 10
	.loc 1 38 0
	mov eax, 10
	# $01.2 @s32 = $01.3
	# goto L39
	jmp .LL39
.size "arkoi_classify", .-"arkoi_classify"

.global "arkoi_sum_of_even"
.type "arkoi_sum_of_even", @function
"arkoi_sum_of_even":
	# $02.0 @s32 = $limit.0
	mov ecx, edi
	# $03.0 @s32 = 0
	.loc 1 46 0
	mov edx, 0
	# $05.0 @s32 = 0
	.loc 1 47 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov esi, eax
	# $03.1 @s32 = $03.0
	# goto L48
	jmp .LL48
.LL48:
	# $09.0 @bool = loe @s32 $05.1, $02.0
	.loc 1 48 0
	cmp esi, ecx
	setle al
	# if $09.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# ret $03.1
	mov eax, edx
	ret
.LL49:
	# $13.0 @s32 = div @s32 $05.1, 2
	.loc 1 49 0
	mov r10, rax
	mov r11, rdx
	mov eax, esi
	cdq
	idiv DWORD PTR [rip + .Lint0]
	mov rdx, r11
	# $15.0 @s32 = mul @s32 $13.0, 2
	imul eax, 2
	# $16.0 @s32 = sub @s32 $05.1, $15.0
	mov r10d, esi
	sub r10d, eax
	mov eax, r10d
	# $18.0 @bool = equ @s32 $16.0, 0
	cmp eax, 0
	sete al
	# if $18.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# $03.2 @s32 = $03.1
	# goto L53
	jmp .LL53
.LL53:
	# $24.0 @s32 = add @s32 $05.1, 1
	.loc 1 51 0
	mov r10d, esi
	add r10d, 1
	mov eax, r10d
	# $05.2 @s32 = $24.0
	# $05.1 @s32 = $05.2
	mov esi, eax
	# $03.1 @s32 = $03.2
	# goto L48
	jmp .LL48
.LL51:
	# $21.0 @s32 = add @s32 $03.1, $05.1
	.loc 1 50 0
	mov r10d, edx
	add r10d, esi
	mov eax, r10d
	# $03.3 @s32 = $21.0
	# $03.2 @s32 = $03.3
	mov edx, eax
	# goto L53
	jmp .LL53
.size "arkoi_sum_of_even", .-"arkoi_sum_of_even"

.section .data
	.Lint0: .long	2
