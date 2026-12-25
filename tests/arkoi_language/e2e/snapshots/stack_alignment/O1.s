.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/stack_alignment.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s64 = call[arkoi] saved_0_stack_0, 0
	.loc 1 2 0
	call "arkoi_saved_0_stack_0"
	# $04.0 @bool = neq @s64 $02.0, 21
	.loc 1 2 0
	cmp rax, 21
	setne al
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s64 = call[arkoi] saved_0_stack_1, 0
	.loc 1 4 0
	call "arkoi_saved_0_stack_1"
	# $08.0 @bool = neq @s64 $06.0, 28
	.loc 1 4 0
	cmp rax, 28
	setne al
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s64 = call[arkoi] saved_0_stack_2, 0
	.loc 1 6 0
	call "arkoi_saved_0_stack_2"
	# $12.0 @bool = neq @s64 $10.0, 36
	.loc 1 6 0
	cmp rax, 36
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @s64 = call[arkoi] saved_0_stack_3, 0
	.loc 1 8 0
	call "arkoi_saved_0_stack_3"
	# $16.0 @bool = neq @s64 $14.0, 45
	.loc 1 8 0
	cmp rax, 45
	setne al
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s64 10
	# $20.0 @s64 = call[arkoi] saved_1_stack_0, 1
	.loc 1 10 0
	mov rdi, 10
	call "arkoi_saved_1_stack_0"
	# $22.0 @bool = neq @s64 $20.0, 31
	.loc 1 10 0
	cmp rax, 31
	setne al
	# if $22.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s64 10
	# $26.0 @s64 = call[arkoi] saved_1_stack_1, 1
	.loc 1 12 0
	mov rdi, 10
	call "arkoi_saved_1_stack_1"
	# $28.0 @bool = neq @s64 $26.0, 38
	.loc 1 12 0
	cmp rax, 38
	setne al
	# if $28.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @s64 10
	# $32.0 @s64 = call[arkoi] saved_1_stack_2, 1
	.loc 1 14 0
	mov rdi, 10
	call "arkoi_saved_1_stack_2"
	# $34.0 @bool = neq @s64 $32.0, 46
	.loc 1 14 0
	cmp rax, 46
	setne al
	# if $34.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @s64 10
	# $38.0 @s64 = call[arkoi] saved_1_stack_3, 1
	.loc 1 16 0
	mov rdi, 10
	call "arkoi_saved_1_stack_3"
	# $40.0 @bool = neq @s64 $38.0, 55
	.loc 1 16 0
	cmp rax, 55
	setne al
	# if $40.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @s64 10
	# arg @s64 20
	# $46.0 @s64 = call[arkoi] saved_2_stack_0, 2
	.loc 1 18 0
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_0"
	# $48.0 @bool = neq @s64 $46.0, 51
	.loc 1 18 0
	cmp rax, 51
	setne al
	# if $48.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @s64 10
	# arg @s64 20
	# $54.0 @s64 = call[arkoi] saved_2_stack_1, 2
	.loc 1 20 0
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_1"
	# $56.0 @bool = neq @s64 $54.0, 58
	.loc 1 20 0
	cmp rax, 58
	setne al
	# if $56.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# arg @s64 10
	# arg @s64 20
	# $62.0 @s64 = call[arkoi] saved_2_stack_2, 2
	.loc 1 22 0
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_2"
	# $64.0 @bool = neq @s64 $62.0, 66
	.loc 1 22 0
	cmp rax, 66
	setne al
	# if $64.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# arg @s64 10
	# arg @s64 20
	# $70.0 @s64 = call[arkoi] saved_2_stack_3, 2
	.loc 1 24 0
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_3"
	# $72.0 @bool = neq @s64 $70.0, 75
	.loc 1 24 0
	cmp rax, 75
	setne al
	# if $72.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $80.0 @s64 = call[arkoi] saved_3_stack_0, 3
	.loc 1 26 0
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_0"
	# $82.0 @bool = neq @s64 $80.0, 81
	.loc 1 26 0
	cmp rax, 81
	setne al
	# if $82.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $90.0 @s64 = call[arkoi] saved_3_stack_1, 3
	.loc 1 28 0
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_1"
	# $92.0 @bool = neq @s64 $90.0, 88
	.loc 1 28 0
	cmp rax, 88
	setne al
	# if $92.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $100.0 @s64 = call[arkoi] saved_3_stack_2, 3
	.loc 1 30 0
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_2"
	# $102.0 @bool = neq @s64 $100.0, 96
	.loc 1 30 0
	cmp rax, 96
	setne al
	# if $102.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $110.0 @s64 = call[arkoi] saved_3_stack_3, 3
	.loc 1 32 0
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_3"
	# $112.0 @bool = neq @s64 $110.0, 105
	.loc 1 32 0
	cmp rax, 105
	setne al
	# if $112.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $01.0 @s32 = 0
	.loc 1 34 0
	mov eax, 0
	# $01.16 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.16
	leave
	ret
.LL47:
	# $01.1 @s32 = 16
	.loc 1 33 0
	mov eax, 16
	# $01.16 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL44:
	# $01.2 @s32 = 15
	.loc 1 31 0
	mov eax, 15
	# $01.16 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL41:
	# $01.3 @s32 = 14
	.loc 1 29 0
	mov eax, 14
	# $01.16 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL38:
	# $01.4 @s32 = 13
	.loc 1 27 0
	mov eax, 13
	# $01.16 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL35:
	# $01.5 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.16 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL32:
	# $01.6 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.16 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL29:
	# $01.7 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.16 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL26:
	# $01.8 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.16 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL23:
	# $01.9 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.16 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL20:
	# $01.10 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.16 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL17:
	# $01.11 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.16 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL14:
	# $01.12 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.16 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL11:
	# $01.13 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.16 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL8:
	# $01.14 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.16 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL5:
	# $01.15 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.16 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL2:
	# $01.17 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.16 @s32 = $01.17
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_saved_0_stack_0"
.type "arkoi_saved_0_stack_0", @function
"arkoi_saved_0_stack_0":
	enter 0, 0
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $14.0 @s64 = call[arkoi] six, 6
	.loc 1 37 0
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# ret $14.0
	leave
	ret
.size "arkoi_saved_0_stack_0", .-"arkoi_saved_0_stack_0"

.global "arkoi_saved_0_stack_1"
.type "arkoi_saved_0_stack_1", @function
"arkoi_saved_0_stack_1":
	enter 0, 0
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $16.0 @s64 = call[arkoi] seven, 7
	.loc 1 40 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_seven"
	add rsp, 16
	# ret $16.0
	leave
	ret
.size "arkoi_saved_0_stack_1", .-"arkoi_saved_0_stack_1"

.global "arkoi_saved_0_stack_2"
.type "arkoi_saved_0_stack_2", @function
"arkoi_saved_0_stack_2":
	enter 0, 0
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $18.0 @s64 = call[arkoi] eight, 8
	.loc 1 43 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_eight"
	add rsp, 16
	# ret $18.0
	leave
	ret
.size "arkoi_saved_0_stack_2", .-"arkoi_saved_0_stack_2"

.global "arkoi_saved_0_stack_3"
.type "arkoi_saved_0_stack_3", @function
"arkoi_saved_0_stack_3":
	enter 0, 0
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# arg @s64 9
	# $20.0 @s64 = call[arkoi] nine, 9
	.loc 1 46 0
	sub rsp, 32
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	mov QWORD PTR [rsp + 16], 9
	call "arkoi_nine"
	add rsp, 32
	# ret $20.0
	leave
	ret
.size "arkoi_saved_0_stack_3", .-"arkoi_saved_0_stack_3"

.global "arkoi_saved_1_stack_0"
.type "arkoi_saved_1_stack_0", @function
"arkoi_saved_1_stack_0":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $15.0 @s64 = call[arkoi] six, 6
	.loc 1 49 0
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $17.0 @s64 = add @s64 $15.0, $02.0
	.loc 1 49 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# ret $17.0
	mov rax, rcx
	pop rbx
	leave
	ret
.LL60:
	# stop "The sum doesn't fit into @s64"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_1_stack_0", .-"arkoi_saved_1_stack_0"

.global "arkoi_saved_1_stack_1"
.type "arkoi_saved_1_stack_1", @function
"arkoi_saved_1_stack_1":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $17.0 @s64 = call[arkoi] seven, 7
	.loc 1 52 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_seven"
	add rsp, 16
	# $19.0 @s64 = add @s64 $17.0, $02.0
	.loc 1 52 0
	add rax, rbx
	# $20.0 @bool = status overflow $19.0
	seto cl
	# if $20.0 then L64 else L65
	test cl, cl
	jnz .LL64
	jmp .LL65
.LL65:
	# ret $19.0
	pop rbx
	leave
	ret
.LL64:
	# stop "The sum doesn't fit into @s64"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_1_stack_1", .-"arkoi_saved_1_stack_1"

.global "arkoi_saved_1_stack_2"
.type "arkoi_saved_1_stack_2", @function
"arkoi_saved_1_stack_2":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $19.0 @s64 = call[arkoi] eight, 8
	.loc 1 55 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_eight"
	add rsp, 16
	# $21.0 @s64 = add @s64 $19.0, $02.0
	.loc 1 55 0
	add rax, rbx
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L68 else L69
	test cl, cl
	jnz .LL68
	jmp .LL69
.LL69:
	# ret $21.0
	pop rbx
	leave
	ret
.LL68:
	# stop "The sum doesn't fit into @s64"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_1_stack_2", .-"arkoi_saved_1_stack_2"

.global "arkoi_saved_1_stack_3"
.type "arkoi_saved_1_stack_3", @function
"arkoi_saved_1_stack_3":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# arg @s64 9
	# $21.0 @s64 = call[arkoi] nine, 9
	.loc 1 58 0
	sub rsp, 32
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	mov QWORD PTR [rsp + 16], 9
	call "arkoi_nine"
	add rsp, 32
	# $23.0 @s64 = add @s64 $21.0, $02.0
	.loc 1 58 0
	add rax, rbx
	# $24.0 @bool = status overflow $23.0
	seto cl
	# if $24.0 then L72 else L73
	test cl, cl
	jnz .LL72
	jmp .LL73
.LL73:
	# ret $23.0
	pop rbx
	leave
	ret
.LL72:
	# stop "The sum doesn't fit into @s64"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_1_stack_3", .-"arkoi_saved_1_stack_3"

.global "arkoi_saved_2_stack_0"
.type "arkoi_saved_2_stack_0", @function
"arkoi_saved_2_stack_0":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s64 = $a.0
	mov r12, rdi
	# $03.0 @s64 = $b.0
	mov rbx, rsi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $16.0 @s64 = call[arkoi] six, 6
	.loc 1 61 0
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $18.0 @s64 = add @s64 $16.0, $02.0
	.loc 1 61 0
	add rax, r12
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L76 else L77
	test cl, cl
	jnz .LL76
	jmp .LL77
.LL77:
	# $21.0 @s64 = add @s64 $18.0, $03.0
	.loc 1 61 0
	add rax, rbx
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L78 else L79
	test cl, cl
	jnz .LL78
	jmp .LL79
.LL79:
	# ret $21.0
	pop r12
	pop rbx
	leave
	ret
.LL78:
	# stop "The sum doesn't fit into @s64"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 85
	jmp .Lstop
.LL76:
	# stop "The sum doesn't fit into @s64"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_2_stack_0", .-"arkoi_saved_2_stack_0"

.global "arkoi_saved_2_stack_1"
.type "arkoi_saved_2_stack_1", @function
"arkoi_saved_2_stack_1":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s64 = $a.0
	mov r12, rdi
	# $03.0 @s64 = $b.0
	mov rbx, rsi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $18.0 @s64 = call[arkoi] seven, 7
	.loc 1 64 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_seven"
	add rsp, 16
	# $20.0 @s64 = add @s64 $18.0, $02.0
	.loc 1 64 0
	mov r10, rax
	add r10, r12
	mov rcx, r10
	# $21.0 @bool = status overflow $20.0
	seto al
	# if $21.0 then L82 else L83
	test al, al
	jnz .LL82
	jmp .LL83
.LL83:
	# $23.0 @s64 = add @s64 $20.0, $03.0
	.loc 1 64 0
	add rcx, rbx
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# ret $23.0
	mov rax, rcx
	pop r12
	pop rbx
	leave
	ret
.LL84:
	# stop "The sum doesn't fit into @s64"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.LL82:
	# stop "The sum doesn't fit into @s64"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_2_stack_1", .-"arkoi_saved_2_stack_1"

.global "arkoi_saved_2_stack_2"
.type "arkoi_saved_2_stack_2", @function
"arkoi_saved_2_stack_2":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s64 = $a.0
	mov r12, rdi
	# $03.0 @s64 = $b.0
	mov rbx, rsi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $20.0 @s64 = call[arkoi] eight, 8
	.loc 1 67 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_eight"
	add rsp, 16
	# $22.0 @s64 = add @s64 $20.0, $02.0
	.loc 1 67 0
	add rax, r12
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L88 else L89
	test cl, cl
	jnz .LL88
	jmp .LL89
.LL89:
	# $25.0 @s64 = add @s64 $22.0, $03.0
	.loc 1 67 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L90 else L91
	test al, al
	jnz .LL90
	jmp .LL91
.LL91:
	# ret $25.0
	mov rax, rcx
	pop r12
	pop rbx
	leave
	ret
.LL90:
	# stop "The sum doesn't fit into @s64"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 85
	jmp .Lstop
.LL88:
	# stop "The sum doesn't fit into @s64"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_2_stack_2", .-"arkoi_saved_2_stack_2"

.global "arkoi_saved_2_stack_3"
.type "arkoi_saved_2_stack_3", @function
"arkoi_saved_2_stack_3":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s64 = $a.0
	mov r12, rdi
	# $03.0 @s64 = $b.0
	mov rbx, rsi
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# arg @s64 9
	# $22.0 @s64 = call[arkoi] nine, 9
	.loc 1 70 0
	sub rsp, 32
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	mov QWORD PTR [rsp + 16], 9
	call "arkoi_nine"
	add rsp, 32
	# $24.0 @s64 = add @s64 $22.0, $02.0
	.loc 1 70 0
	add rax, r12
	# $25.0 @bool = status overflow $24.0
	seto cl
	# if $25.0 then L94 else L95
	test cl, cl
	jnz .LL94
	jmp .LL95
.LL95:
	# $27.0 @s64 = add @s64 $24.0, $03.0
	.loc 1 70 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L96 else L97
	test al, al
	jnz .LL96
	jmp .LL97
.LL97:
	# ret $27.0
	mov rax, rcx
	pop r12
	pop rbx
	leave
	ret
.LL96:
	# stop "The sum doesn't fit into @s64"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 85
	jmp .Lstop
.LL94:
	# stop "The sum doesn't fit into @s64"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_2_stack_3", .-"arkoi_saved_2_stack_3"

.global "arkoi_saved_3_stack_0"
.type "arkoi_saved_3_stack_0", @function
"arkoi_saved_3_stack_0":
	enter 8, 0
	push rbx
	push r12
	push r13
	# $02.0 @s64 = $a.0
	mov r13, rdi
	# $03.0 @s64 = $b.0
	mov r12, rsi
	# $04.0 @s64 = $c.0
	mov rbx, rdx
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $17.0 @s64 = call[arkoi] six, 6
	.loc 1 73 0
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $19.0 @s64 = add @s64 $17.0, $02.0
	.loc 1 73 0
	mov r10, rax
	add r10, r13
	mov rcx, r10
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L100 else L101
	test al, al
	jnz .LL100
	jmp .LL101
.LL101:
	# $22.0 @s64 = add @s64 $19.0, $03.0
	.loc 1 73 0
	mov r10, rcx
	add r10, r12
	mov rax, r10
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L102 else L103
	test cl, cl
	jnz .LL102
	jmp .LL103
.LL103:
	# $25.0 @s64 = add @s64 $22.0, $04.0
	.loc 1 73 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L104 else L105
	test al, al
	jnz .LL104
	jmp .LL105
.LL105:
	# ret $25.0
	mov rax, rcx
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL104:
	# stop "The sum doesn't fit into @s64"
	.loc 1 73 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL102:
	# stop "The sum doesn't fit into @s64"
	.loc 1 73 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL100:
	# stop "The sum doesn't fit into @s64"
	.loc 1 73 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_3_stack_0", .-"arkoi_saved_3_stack_0"

.global "arkoi_saved_3_stack_1"
.type "arkoi_saved_3_stack_1", @function
"arkoi_saved_3_stack_1":
	enter 8, 0
	push rbx
	push r12
	push r13
	# $02.0 @s64 = $a.0
	mov r13, rdi
	# $03.0 @s64 = $b.0
	mov r12, rsi
	# $04.0 @s64 = $c.0
	mov rbx, rdx
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $19.0 @s64 = call[arkoi] seven, 7
	.loc 1 76 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_seven"
	add rsp, 16
	# $21.0 @s64 = add @s64 $19.0, $02.0
	.loc 1 76 0
	add rax, r13
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L108 else L109
	test cl, cl
	jnz .LL108
	jmp .LL109
.LL109:
	# $24.0 @s64 = add @s64 $21.0, $03.0
	.loc 1 76 0
	add rax, r12
	# $25.0 @bool = status overflow $24.0
	seto cl
	# if $25.0 then L110 else L111
	test cl, cl
	jnz .LL110
	jmp .LL111
.LL111:
	# $27.0 @s64 = add @s64 $24.0, $04.0
	.loc 1 76 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L112 else L113
	test al, al
	jnz .LL112
	jmp .LL113
.LL113:
	# ret $27.0
	mov rax, rcx
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL112:
	# stop "The sum doesn't fit into @s64"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL110:
	# stop "The sum doesn't fit into @s64"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL108:
	# stop "The sum doesn't fit into @s64"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_3_stack_1", .-"arkoi_saved_3_stack_1"

.global "arkoi_saved_3_stack_2"
.type "arkoi_saved_3_stack_2", @function
"arkoi_saved_3_stack_2":
	enter 8, 0
	push rbx
	push r12
	push r13
	# $02.0 @s64 = $a.0
	mov r13, rdi
	# $03.0 @s64 = $b.0
	mov r12, rsi
	# $04.0 @s64 = $c.0
	mov rbx, rdx
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $21.0 @s64 = call[arkoi] eight, 8
	.loc 1 79 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_eight"
	add rsp, 16
	# $23.0 @s64 = add @s64 $21.0, $02.0
	.loc 1 79 0
	mov r10, rax
	add r10, r13
	mov rcx, r10
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L116 else L117
	test al, al
	jnz .LL116
	jmp .LL117
.LL117:
	# $26.0 @s64 = add @s64 $23.0, $03.0
	.loc 1 79 0
	add rcx, r12
	# $27.0 @bool = status overflow $26.0
	seto al
	# if $27.0 then L118 else L119
	test al, al
	jnz .LL118
	jmp .LL119
.LL119:
	# $29.0 @s64 = add @s64 $26.0, $04.0
	.loc 1 79 0
	add rcx, rbx
	# $30.0 @bool = status overflow $29.0
	seto al
	# if $30.0 then L120 else L121
	test al, al
	jnz .LL120
	jmp .LL121
.LL121:
	# ret $29.0
	mov rax, rcx
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL120:
	# stop "The sum doesn't fit into @s64"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 85
	jmp .Lstop
.LL118:
	# stop "The sum doesn't fit into @s64"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 85
	jmp .Lstop
.LL116:
	# stop "The sum doesn't fit into @s64"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_3_stack_2", .-"arkoi_saved_3_stack_2"

.global "arkoi_saved_3_stack_3"
.type "arkoi_saved_3_stack_3", @function
"arkoi_saved_3_stack_3":
	enter 8, 0
	push rbx
	push r12
	push r13
	# $02.0 @s64 = $a.0
	mov r13, rdi
	# $03.0 @s64 = $b.0
	mov r12, rsi
	# $04.0 @s64 = $c.0
	mov rbx, rdx
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# arg @s64 9
	# $23.0 @s64 = call[arkoi] nine, 9
	.loc 1 82 0
	sub rsp, 32
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	mov QWORD PTR [rsp + 16], 9
	call "arkoi_nine"
	add rsp, 32
	# $25.0 @s64 = add @s64 $23.0, $02.0
	.loc 1 82 0
	add rax, r13
	# $26.0 @bool = status overflow $25.0
	seto cl
	# if $26.0 then L124 else L125
	test cl, cl
	jnz .LL124
	jmp .LL125
.LL125:
	# $28.0 @s64 = add @s64 $25.0, $03.0
	.loc 1 82 0
	add rax, r12
	# $29.0 @bool = status overflow $28.0
	seto cl
	# if $29.0 then L126 else L127
	test cl, cl
	jnz .LL126
	jmp .LL127
.LL127:
	# $31.0 @s64 = add @s64 $28.0, $04.0
	.loc 1 82 0
	mov r10, rax
	add r10, rbx
	mov rcx, r10
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L128 else L129
	test al, al
	jnz .LL128
	jmp .LL129
.LL129:
	# ret $31.0
	mov rax, rcx
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL128:
	# stop "The sum doesn't fit into @s64"
	.loc 1 82 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 85
	jmp .Lstop
.LL126:
	# stop "The sum doesn't fit into @s64"
	.loc 1 82 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 85
	jmp .Lstop
.LL124:
	# stop "The sum doesn't fit into @s64"
	.loc 1 82 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_saved_3_stack_3", .-"arkoi_saved_3_stack_3"

.global "arkoi_six"
.type "arkoi_six", @function
"arkoi_six":
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	mov rax, rsi
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	mov rsi, rcx
	# $06.0 @s64 = $e.0
	mov rcx, r8
	# $07.0 @s64 = $f.0
	mov r8, r9
	# $10.0 @s64 = add @s64 $02.0, $03.0
	.loc 1 85 0
	add rdi, rax
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L132 else L133
	test al, al
	jnz .LL132
	jmp .LL133
.LL133:
	# $13.0 @s64 = add @s64 $10.0, $04.0
	.loc 1 85 0
	mov r10, rdi
	add r10, rdx
	mov rax, r10
	# $14.0 @bool = status overflow $13.0
	seto dl
	# if $14.0 then L134 else L135
	test dl, dl
	jnz .LL134
	jmp .LL135
.LL135:
	# $16.0 @s64 = add @s64 $13.0, $05.0
	.loc 1 85 0
	add rax, rsi
	# $17.0 @bool = status overflow $16.0
	seto dl
	# if $17.0 then L136 else L137
	test dl, dl
	jnz .LL136
	jmp .LL137
.LL137:
	# $19.0 @s64 = add @s64 $16.0, $06.0
	.loc 1 85 0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L138 else L139
	test al, al
	jnz .LL138
	jmp .LL139
.LL139:
	# $22.0 @s64 = add @s64 $19.0, $07.0
	.loc 1 85 0
	add rcx, r8
	# $23.0 @bool = status overflow $22.0
	seto al
	# if $23.0 then L140 else L141
	test al, al
	jnz .LL140
	jmp .LL141
.LL141:
	# ret $22.0
	mov rax, rcx
	ret
.LL140:
	# stop "The sum doesn't fit into @s64"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL138:
	# stop "The sum doesn't fit into @s64"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL136:
	# stop "The sum doesn't fit into @s64"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL134:
	# stop "The sum doesn't fit into @s64"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL132:
	# stop "The sum doesn't fit into @s64"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_six", .-"arkoi_six"

.global "arkoi_seven"
.type "arkoi_seven", @function
"arkoi_seven":
	enter 0, 0
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	# $06.0 @s64 = $e.0
	mov rax, r8
	# $07.0 @s64 = $f.0
	mov r8, r9
	# $08.0 @s64 = $g.0
	mov r9, QWORD PTR [rbp + 16]
	# $11.0 @s64 = add @s64 $02.0, $03.0
	.loc 1 88 0
	mov r10, rdi
	add r10, rsi
	mov rsi, r10
	# $12.0 @bool = status overflow $11.0
	seto dil
	# if $12.0 then L144 else L145
	test dil, dil
	jnz .LL144
	jmp .LL145
.LL145:
	# $14.0 @s64 = add @s64 $11.0, $04.0
	.loc 1 88 0
	mov r10, rsi
	add r10, rdx
	mov rdx, r10
	# $15.0 @bool = status overflow $14.0
	seto sil
	# if $15.0 then L146 else L147
	test sil, sil
	jnz .LL146
	jmp .LL147
.LL147:
	# $17.0 @s64 = add @s64 $14.0, $05.0
	.loc 1 88 0
	add rdx, rcx
	# $18.0 @bool = status overflow $17.0
	seto cl
	# if $18.0 then L148 else L149
	test cl, cl
	jnz .LL148
	jmp .LL149
.LL149:
	# $20.0 @s64 = add @s64 $17.0, $06.0
	.loc 1 88 0
	mov r10, rdx
	add r10, rax
	mov rcx, r10
	# $21.0 @bool = status overflow $20.0
	seto al
	# if $21.0 then L150 else L151
	test al, al
	jnz .LL150
	jmp .LL151
.LL151:
	# $23.0 @s64 = add @s64 $20.0, $07.0
	.loc 1 88 0
	mov r10, rcx
	add r10, r8
	mov rax, r10
	# $24.0 @bool = status overflow $23.0
	seto cl
	# if $24.0 then L152 else L153
	test cl, cl
	jnz .LL152
	jmp .LL153
.LL153:
	# $26.0 @s64 = add @s64 $23.0, $08.0
	.loc 1 88 0
	add rax, r9
	# $27.0 @bool = status overflow $26.0
	seto cl
	# if $27.0 then L154 else L155
	test cl, cl
	jnz .LL154
	jmp .LL155
.LL155:
	# ret $26.0
	leave
	ret
.LL154:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL152:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL150:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL148:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL146:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL144:
	# stop "The sum doesn't fit into @s64"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_seven", .-"arkoi_seven"

.global "arkoi_eight"
.type "arkoi_eight", @function
"arkoi_eight":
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
	.loc 1 91 0
	add rdi, rsi
	# $13.0 @bool = status overflow $12.0
	seto sil
	# if $13.0 then L158 else L159
	test sil, sil
	jnz .LL158
	jmp .LL159
.LL159:
	# $15.0 @s64 = add @s64 $12.0, $04.0
	.loc 1 91 0
	mov r10, rdi
	add r10, QWORD PTR [rbp - 8]
	mov rsi, r10
	# $16.0 @bool = status overflow $15.0
	seto dil
	# if $16.0 then L160 else L161
	test dil, dil
	jnz .LL160
	jmp .LL161
.LL161:
	# $18.0 @s64 = add @s64 $15.0, $05.0
	.loc 1 91 0
	add rsi, rdx
	# $19.0 @bool = status overflow $18.0
	seto dl
	# if $19.0 then L162 else L163
	test dl, dl
	jnz .LL162
	jmp .LL163
.LL163:
	# $21.0 @s64 = add @s64 $18.0, $06.0
	.loc 1 91 0
	mov r10, rsi
	add r10, rax
	mov rax, r10
	# $22.0 @bool = status overflow $21.0
	seto dl
	# if $22.0 then L164 else L165
	test dl, dl
	jnz .LL164
	jmp .LL165
.LL165:
	# $24.0 @s64 = add @s64 $21.0, $07.0
	.loc 1 91 0
	mov r10, rax
	add r10, r9
	mov rdx, r10
	# $25.0 @bool = status overflow $24.0
	seto al
	# if $25.0 then L166 else L167
	test al, al
	jnz .LL166
	jmp .LL167
.LL167:
	# $27.0 @s64 = add @s64 $24.0, $08.0
	.loc 1 91 0
	mov r10, rdx
	add r10, r8
	mov rax, r10
	# $28.0 @bool = status overflow $27.0
	seto dl
	# if $28.0 then L168 else L169
	test dl, dl
	jnz .LL168
	jmp .LL169
.LL169:
	# $30.0 @s64 = add @s64 $27.0, $09.0
	.loc 1 91 0
	add rax, rcx
	# $31.0 @bool = status overflow $30.0
	seto cl
	# if $31.0 then L170 else L171
	test cl, cl
	jnz .LL170
	jmp .LL171
.LL171:
	# ret $30.0
	leave
	ret
.LL170:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL168:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL166:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL164:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL162:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL160:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL158:
	# stop "The sum doesn't fit into @s64"
	.loc 1 91 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_eight", .-"arkoi_eight"

.global "arkoi_nine"
.type "arkoi_nine", @function
"arkoi_nine":
	enter 16, 0
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	# $04.0 @s64 = $c.0
	mov QWORD PTR [rbp - 8], rdx
	# $05.0 @s64 = $d.0
	mov QWORD PTR [rbp - 16], rcx
	# $06.0 @s64 = $e.0
	mov rdx, r8
	# $07.0 @s64 = $f.0
	# $08.0 @s64 = $g.0
	mov rcx, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rax, QWORD PTR [rbp + 24]
	# $10.0 @s64 = $i.0
	mov r8, QWORD PTR [rbp + 32]
	# $13.0 @s64 = add @s64 $02.0, $03.0
	.loc 1 94 0
	add rdi, rsi
	# $14.0 @bool = status overflow $13.0
	seto sil
	# if $14.0 then L174 else L175
	test sil, sil
	jnz .LL174
	jmp .LL175
.LL175:
	# $16.0 @s64 = add @s64 $13.0, $04.0
	.loc 1 94 0
	add rdi, QWORD PTR [rbp - 8]
	# $17.0 @bool = status overflow $16.0
	seto sil
	# if $17.0 then L176 else L177
	test sil, sil
	jnz .LL176
	jmp .LL177
.LL177:
	# $19.0 @s64 = add @s64 $16.0, $05.0
	.loc 1 94 0
	add rdi, QWORD PTR [rbp - 16]
	# $20.0 @bool = status overflow $19.0
	seto sil
	# if $20.0 then L178 else L179
	test sil, sil
	jnz .LL178
	jmp .LL179
.LL179:
	# $22.0 @s64 = add @s64 $19.0, $06.0
	.loc 1 94 0
	mov r10, rdi
	add r10, rdx
	mov rdx, r10
	# $23.0 @bool = status overflow $22.0
	seto sil
	# if $23.0 then L180 else L181
	test sil, sil
	jnz .LL180
	jmp .LL181
.LL181:
	# $25.0 @s64 = add @s64 $22.0, $07.0
	.loc 1 94 0
	mov r10, rdx
	add r10, r9
	mov rsi, r10
	# $26.0 @bool = status overflow $25.0
	seto dl
	# if $26.0 then L182 else L183
	test dl, dl
	jnz .LL182
	jmp .LL183
.LL183:
	# $28.0 @s64 = add @s64 $25.0, $08.0
	.loc 1 94 0
	mov r10, rsi
	add r10, rcx
	mov rdx, r10
	# $29.0 @bool = status overflow $28.0
	seto cl
	# if $29.0 then L184 else L185
	test cl, cl
	jnz .LL184
	jmp .LL185
.LL185:
	# $31.0 @s64 = add @s64 $28.0, $09.0
	.loc 1 94 0
	mov r10, rdx
	add r10, rax
	mov rcx, r10
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L186 else L187
	test al, al
	jnz .LL186
	jmp .LL187
.LL187:
	# $34.0 @s64 = add @s64 $31.0, $10.0
	.loc 1 94 0
	mov r10, rcx
	add r10, r8
	mov rax, r10
	# $35.0 @bool = status overflow $34.0
	seto cl
	# if $35.0 then L188 else L189
	test cl, cl
	jnz .LL188
	jmp .LL189
.LL189:
	# ret $34.0
	leave
	ret
.LL188:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL186:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL184:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL182:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL180:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL178:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL176:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL174:
	# stop "The sum doesn't fit into @s64"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_nine", .-"arkoi_nine"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/stack_alignment.ark:49:12: The sum doesn't fit into @s64\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/stack_alignment.ark:52:12: The sum doesn't fit into @s64\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/stack_alignment.ark:55:12: The sum doesn't fit into @s64\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/stack_alignment.ark:58:12: The sum doesn't fit into @s64\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/stack_alignment.ark:61:12: The sum doesn't fit into @s64\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/stack_alignment.ark:64:12: The sum doesn't fit into @s64\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/stack_alignment.ark:67:12: The sum doesn't fit into @s64\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/stack_alignment.ark:70:12: The sum doesn't fit into @s64\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/stack_alignment.ark:73:12: The sum doesn't fit into @s64\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/stack_alignment.ark:76:12: The sum doesn't fit into @s64\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/stack_alignment.ark:79:12: The sum doesn't fit into @s64\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/stack_alignment.ark:82:12: The sum doesn't fit into @s64\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/stack_alignment.ark:85:12: The sum doesn't fit into @s64\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/stack_alignment.ark:88:12: The sum doesn't fit into @s64\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/stack_alignment.ark:91:12: The sum doesn't fit into @s64\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/stack_alignment.ark:94:12: The sum doesn't fit into @s64\012"
