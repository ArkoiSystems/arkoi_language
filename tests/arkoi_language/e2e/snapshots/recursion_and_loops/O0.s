.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/recursion_and_loops.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 5
	.loc 1 2 0
	mov eax, 5
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] factorial_recursive, 1
	mov edi, 5
	call "arkoi_factorial_recursive"
	# $05.0 @s32 = 120
	.loc 1 2 0
	mov ecx, 120
	# $06.0 @bool = neq @s32 $04.0, 120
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
	# $08.0 @s32 = 5
	.loc 1 4 0
	mov eax, 5
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] factorial_while, 1
	mov edi, 5
	call "arkoi_factorial_while"
	mov ecx, eax
	# $11.0 @s32 = 120
	.loc 1 4 0
	mov eax, 120
	# $12.0 @bool = neq @s32 $10.0, 120
	cmp ecx, 120
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $14.0 @s32 = 10
	.loc 1 6 0
	mov eax, 10
	# arg @s32 10
	# $16.0 @s32 = call[arkoi] fibonacci, 1
	mov edi, 10
	call "arkoi_fibonacci"
	# $17.0 @s32 = 55
	.loc 1 6 0
	mov ecx, 55
	# $18.0 @bool = neq @s32 $16.0, 55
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
	# $20.0 @s32 = 1
	.loc 1 8 0
	mov eax, 1
	# arg @s32 1
	# $22.0 @s32 = call[arkoi] classify, 1
	mov edi, 1
	call "arkoi_classify"
	# $23.0 @s32 = 10
	.loc 1 8 0
	mov ecx, 10
	# $24.0 @bool = neq @s32 $22.0, 10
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
	# $26.0 @s32 = 2
	.loc 1 10 0
	mov eax, 2
	# arg @s32 2
	# $28.0 @s32 = call[arkoi] classify, 1
	mov edi, 2
	call "arkoi_classify"
	mov ecx, eax
	# $29.0 @s32 = 20
	.loc 1 10 0
	mov eax, 20
	# $30.0 @bool = neq @s32 $28.0, 20
	cmp ecx, 20
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $32.0 @s32 = 3
	.loc 1 12 0
	mov eax, 3
	# arg @s32 3
	# $34.0 @s32 = call[arkoi] classify, 1
	mov edi, 3
	call "arkoi_classify"
	# $35.0 @s32 = 30
	.loc 1 12 0
	mov ecx, 30
	# $36.0 @bool = neq @s32 $34.0, 30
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
	# $38.0 @s32 = 10
	.loc 1 14 0
	mov eax, 10
	# arg @s32 10
	# $40.0 @s32 = call[arkoi] sum_of_even, 1
	mov edi, 10
	call "arkoi_sum_of_even"
	# $41.0 @s32 = 30
	.loc 1 14 0
	mov ecx, 30
	# $42.0 @bool = neq @s32 $40.0, 30
	cmp eax, 30
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# $44.0 @s32 = 0
	.loc 1 16 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $45.0 @s32 = $01.7
	# ret $45.0
	leave
	ret
.LL20:
	# $43.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.1 @s32 = 7
	mov eax, 7
	# $01.7 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.2 @s32 = 6
	mov eax, 6
	# $01.7 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.3 @s32 = 5
	mov eax, 5
	# $01.7 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.4 @s32 = 4
	mov eax, 4
	# $01.7 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.5 @s32 = 3
	mov eax, 3
	# $01.7 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.6 @s32 = 2
	mov eax, 2
	# $01.7 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.8 @s32 = 1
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
	mov edx, edi
	# $03.0 @s32 = $02.0
	.loc 1 19 0
	mov ecx, edx
	# $04.0 @s32 = 1
	mov eax, 1
	# $05.0 @bool = loe @s32 $03.0, 1
	cmp ecx, 1
	setle al
	# if $05.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $07.0 @s32 = $02.0
	.loc 1 21 0
	mov ebx, edx
	# $08.0 @s32 = $02.0
	mov ecx, edx
	# $09.0 @s32 = 1
	mov eax, 1
	# $10.0 @s32 = sub @s32 $08.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# $11.0 @bool = status overflow $10.0
	seto cl
	# if $11.0 then L28 else L29
	test cl, cl
	jnz .LL28
	jmp .LL29
.LL29:
	# arg @s32 $10.0
	# $13.0 @s32 = call[arkoi] factorial_recursive, 1
	.loc 1 21 0
	mov edi, eax
	call "arkoi_factorial_recursive"
	# $14.0 @s32 = mul @s32 $07.0, $13.0
	.loc 1 21 0
	mov r10d, ebx
	imul r10d, eax
	mov eax, r10d
	# $15.0 @bool = status overflow $14.0
	seto cl
	# if $15.0 then L30 else L31
	test cl, cl
	jnz .LL30
	jmp .LL31
.LL31:
	# $01.0 @s32 = $14.0
	.loc 1 21 0
	# $01.1 @s32 = $01.0
	# goto L24
	jmp .LL24
.LL24:
	# $16.0 @s32 = $01.1
	# ret $16.0
	pop rbx
	leave
	ret
.LL30:
	# stop "The product doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 93
	jmp .Lstop
.LL28:
	# stop "The difference doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 96
	jmp .Lstop
.LL25:
	# $06.0 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $01.2 @s32 = 1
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
	# $04.0 @s32 = 1
	.loc 1 24 0
	mov eax, 1
	# $03.0 @s32 = 1
	mov eax, 1
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# $02.1 @s32 = $02.0
	# goto L34
	jmp .LL34
.LL34:
	# $05.0 @s32 = $02.1
	.loc 1 25 0
	mov eax, edx
	# $06.0 @s32 = 1
	mov esi, 1
	# $07.0 @bool = gth @s32 $05.0, 1
	cmp eax, 1
	setg al
	# if $07.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $16.0 @s32 = $03.1
	.loc 1 28 0
	mov eax, ecx
	# $01.0 @s32 = $16.0
	# $17.0 @s32 = $01.0
	# ret $17.0
	ret
.LL35:
	# $08.0 @s32 = $03.1
	.loc 1 26 0
	mov eax, ecx
	# $09.0 @s32 = $02.1
	mov ecx, edx
	# $10.0 @s32 = mul @s32 $08.0, $09.0
	mov r10d, eax
	imul r10d, ecx
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# $03.2 @s32 = $10.0
	.loc 1 26 0
	mov esi, ecx
	# $12.0 @s32 = $02.1
	.loc 1 27 0
	mov eax, edx
	# $13.0 @s32 = 1
	mov ecx, 1
	# $14.0 @s32 = sub @s32 $12.0, 1
	mov r10d, eax
	sub r10d, 1
	mov ecx, r10d
	# $15.0 @bool = status overflow $14.0
	seto al
	# if $15.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $02.2 @s32 = $14.0
	.loc 1 27 0
	mov eax, ecx
	# $03.1 @s32 = $03.2
	mov ecx, esi
	# $02.1 @s32 = $02.2
	mov edx, eax
	# goto L34
	jmp .LL34
.LL39:
	# stop "The difference doesn't fit into @s32"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 96
	jmp .Lstop
.LL37:
	# stop "The product doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 93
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
	# $03.0 @s32 = $02.0
	.loc 1 31 0
	mov eax, ebx
	# $04.0 @s32 = 1
	mov ecx, 1
	# $05.0 @bool = loe @s32 $03.0, 1
	cmp eax, 1
	setle al
	# if $05.0 then L43 else L44
	test al, al
	jnz .LL43
	jmp .LL44
.LL44:
	# goto L45
	jmp .LL45
.LL45:
	# $07.0 @s32 = $02.0
	.loc 1 33 0
	mov ecx, ebx
	# $08.0 @s32 = 1
	mov eax, 1
	# $09.0 @s32 = sub @s32 $07.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# $10.0 @bool = status overflow $09.0
	seto cl
	# if $10.0 then L46 else L47
	test cl, cl
	jnz .LL46
	jmp .LL47
.LL47:
	# arg @s32 $09.0
	# $12.0 @s32 = call[arkoi] fibonacci, 1
	.loc 1 33 0
	mov edi, eax
	call "arkoi_fibonacci"
	mov r12d, eax
	# $13.0 @s32 = $02.0
	.loc 1 33 0
	mov ecx, ebx
	# $14.0 @s32 = 2
	mov eax, 2
	# $15.0 @s32 = sub @s32 $13.0, 2
	sub ecx, 2
	# $16.0 @bool = status overflow $15.0
	seto al
	# if $16.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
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
	# if $20.0 then L50 else L51
	test cl, cl
	jnz .LL50
	jmp .LL51
.LL51:
	# $01.0 @s32 = $19.0
	.loc 1 33 0
	# $01.1 @s32 = $01.0
	# goto L42
	jmp .LL42
.LL42:
	# $21.0 @s32 = $01.1
	# ret $21.0
	pop r12
	pop rbx
	leave
	ret
.LL50:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 89
	jmp .Lstop
.LL48:
	# stop "The difference doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 96
	jmp .Lstop
.LL46:
	# stop "The difference doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 96
	jmp .Lstop
.LL43:
	# $06.0 @s32 = $02.0
	.loc 1 32 0
	mov eax, ebx
	# $01.2 @s32 = $06.0
	# $01.1 @s32 = $01.2
	# goto L42
	jmp .LL42
.size "arkoi_fibonacci", .-"arkoi_fibonacci"

.global "arkoi_classify"
.type "arkoi_classify", @function
"arkoi_classify":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $03.0 @s32 = $02.0
	.loc 1 37 0
	mov eax, ecx
	# $04.0 @s32 = 1
	mov edx, 1
	# $05.0 @bool = equ @s32 $03.0, 1
	cmp eax, 1
	sete al
	# if $05.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $07.0 @s32 = $02.0
	.loc 1 39 0
	mov eax, ecx
	# $08.0 @s32 = 2
	mov ecx, 2
	# $09.0 @bool = equ @s32 $07.0, 2
	cmp eax, 2
	sete al
	# if $09.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# $11.0 @s32 = 30
	.loc 1 42 0
	mov eax, 30
	# $01.0 @s32 = 30
	mov eax, 30
	# $01.2 @s32 = $01.0
	# goto L53
	jmp .LL53
.LL53:
	# $12.0 @s32 = $01.2
	# ret $12.0
	ret
.LL57:
	# $10.0 @s32 = 20
	.loc 1 40 0
	mov eax, 20
	# $01.1 @s32 = 20
	mov eax, 20
	# $01.2 @s32 = $01.1
	# goto L53
	jmp .LL53
.LL54:
	# $06.0 @s32 = 10
	.loc 1 38 0
	mov eax, 10
	# $01.3 @s32 = 10
	mov eax, 10
	# $01.2 @s32 = $01.3
	# goto L53
	jmp .LL53
.size "arkoi_classify", .-"arkoi_classify"

.global "arkoi_sum_of_even"
.type "arkoi_sum_of_even", @function
"arkoi_sum_of_even":
	# $02.0 @s32 = $limit.0
	mov edx, edi
	# $04.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov ecx, 0
	# $06.0 @s32 = 0
	.loc 1 47 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov edi, eax
	# $03.1 @s32 = $03.0
	mov esi, ecx
	# goto L62
	jmp .LL62
.LL62:
	# $07.0 @s32 = $05.1
	.loc 1 48 0
	mov ecx, edi
	# $08.0 @s32 = $02.0
	mov eax, edx
	# $09.0 @bool = loe @s32 $07.0, $08.0
	cmp ecx, eax
	setle al
	# if $09.0 then L63 else L64
	test al, al
	jnz .LL63
	jmp .LL64
.LL64:
	# $32.0 @s32 = $03.1
	.loc 1 52 0
	mov eax, esi
	# $01.0 @s32 = $32.0
	# $33.0 @s32 = $01.0
	# ret $33.0
	ret
.LL63:
	# $10.0 @s32 = $05.1
	.loc 1 49 0
	mov r8d, edi
	# $11.0 @s32 = $05.1
	mov ecx, edi
	# $12.0 @s32 = 2
	mov eax, 2
	# $13.0 @bool = equ @s32 2, 0
	mov r10d, 2
	cmp r10d, 0
	sete al
	# if $13.0 then L68 else L69
	test al, al
	jnz .LL68
	jmp .LL69
.LL69:
	# $14.0 @bool = equ @s32 2, -1
	.loc 1 49 0
	mov r10d, 2
	cmp r10d, -1
	sete al
	# if $14.0 then L72 else L71
	test al, al
	jnz .LL72
	jmp .LL71
.LL71:
	# $16.0 @s32 = div @s32 $11.0, 2
	.loc 1 49 0
	mov r11, rdx
	mov eax, ecx
	cdq
	idiv DWORD PTR [rip + .Lint7]
	mov rdx, r11
	# $17.0 @s32 = 2
	mov ecx, 2
	# $18.0 @s32 = mul @s32 $16.0, 2
	imul eax, 2
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L73 else L74
	test cl, cl
	jnz .LL73
	jmp .LL74
.LL74:
	# $20.0 @s32 = sub @s32 $10.0, $18.0
	.loc 1 49 0
	mov r10d, r8d
	sub r10d, eax
	mov eax, r10d
	# $21.0 @bool = status overflow $20.0
	seto cl
	# if $21.0 then L75 else L76
	test cl, cl
	jnz .LL75
	jmp .LL76
.LL76:
	# $22.0 @s32 = 0
	.loc 1 49 0
	mov ecx, 0
	# $23.0 @bool = equ @s32 $20.0, 0
	cmp eax, 0
	sete al
	# if $23.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# $03.2 @s32 = $03.1
	# goto L67
	jmp .LL67
.LL67:
	# $28.0 @s32 = $05.1
	.loc 1 51 0
	mov ecx, edi
	# $29.0 @s32 = 1
	mov eax, 1
	# $30.0 @s32 = add @s32 $28.0, 1
	add ecx, 1
	# $31.0 @bool = status overflow $30.0
	seto al
	# if $31.0 then L79 else L80
	test al, al
	jnz .LL79
	jmp .LL80
.LL80:
	# $05.2 @s32 = $30.0
	.loc 1 51 0
	mov eax, ecx
	# $05.1 @s32 = $05.2
	mov edi, eax
	# $03.1 @s32 = $03.2
	# goto L62
	jmp .LL62
.LL79:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 89
	jmp .Lstop
.LL65:
	# $24.0 @s32 = $03.1
	.loc 1 50 0
	mov eax, esi
	# $25.0 @s32 = $05.1
	mov ecx, edi
	# $26.0 @s32 = add @s32 $24.0, $25.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $27.0 @bool = status overflow $26.0
	seto al
	# if $27.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# $03.3 @s32 = $26.0
	.loc 1 50 0
	mov eax, ecx
	# $03.2 @s32 = $03.3
	mov esi, eax
	# goto L67
	jmp .LL67
.LL77:
	# stop "The sum doesn't fit into @s32"
	.loc 1 50 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 89
	jmp .Lstop
.LL75:
	# stop "The difference doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 96
	jmp .Lstop
.LL73:
	# stop "The product doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 93
	jmp .Lstop
.LL72:
	# $15.0 @bool = equ @s32 $11.0, -2147483648
	.loc 1 49 0
	cmp ecx, -2147483648
	sete al
	# if $15.0 then L70 else L71
	test al, al
	jnz .LL70
	jmp .LL71
.LL70:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 94
	jmp .Lstop
.LL68:
	# stop "Division by zero"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 76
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
	.Lint7: .long	2
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:21:12: The product doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:21:36: The difference doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:27:13: The difference doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:26:18: The product doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:12: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:41: The difference doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:33:22: The difference doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:51:13: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:50:19: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:49:12: The difference doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:49:16: The product doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:49:16: The quotient doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/recursion_and_loops.ark:49:16: Division by zero\012"
