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
	# $03.0 @s64 = 21
	.loc 1 2 0
	mov rcx, 21
	# $04.0 @bool = neq @s64 $02.0, 21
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
	mov rcx, rax
	# $07.0 @s64 = 28
	.loc 1 4 0
	mov rax, 28
	# $08.0 @bool = neq @s64 $06.0, 28
	cmp rcx, 28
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
	mov rcx, rax
	# $11.0 @s64 = 36
	.loc 1 6 0
	mov rax, 36
	# $12.0 @bool = neq @s64 $10.0, 36
	cmp rcx, 36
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
	# $15.0 @s64 = 45
	.loc 1 8 0
	mov rcx, 45
	# $16.0 @bool = neq @s64 $14.0, 45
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
	# $18.0 @s64 = 10
	.loc 1 10 0
	mov rax, 10
	# arg @s64 10
	# $20.0 @s64 = call[arkoi] saved_1_stack_0, 1
	mov rdi, 10
	call "arkoi_saved_1_stack_0"
	# $21.0 @s64 = 31
	.loc 1 10 0
	mov rcx, 31
	# $22.0 @bool = neq @s64 $20.0, 31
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
	# $24.0 @s64 = 10
	.loc 1 12 0
	mov rax, 10
	# arg @s64 10
	# $26.0 @s64 = call[arkoi] saved_1_stack_1, 1
	mov rdi, 10
	call "arkoi_saved_1_stack_1"
	mov rcx, rax
	# $27.0 @s64 = 38
	.loc 1 12 0
	mov rax, 38
	# $28.0 @bool = neq @s64 $26.0, 38
	cmp rcx, 38
	setne al
	# if $28.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $30.0 @s64 = 10
	.loc 1 14 0
	mov rax, 10
	# arg @s64 10
	# $32.0 @s64 = call[arkoi] saved_1_stack_2, 1
	mov rdi, 10
	call "arkoi_saved_1_stack_2"
	mov rcx, rax
	# $33.0 @s64 = 46
	.loc 1 14 0
	mov rax, 46
	# $34.0 @bool = neq @s64 $32.0, 46
	cmp rcx, 46
	setne al
	# if $34.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $36.0 @s64 = 10
	.loc 1 16 0
	mov rax, 10
	# arg @s64 10
	# $38.0 @s64 = call[arkoi] saved_1_stack_3, 1
	mov rdi, 10
	call "arkoi_saved_1_stack_3"
	mov rcx, rax
	# $39.0 @s64 = 55
	.loc 1 16 0
	mov rax, 55
	# $40.0 @bool = neq @s64 $38.0, 55
	cmp rcx, 55
	setne al
	# if $40.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $42.0 @s64 = 10
	.loc 1 18 0
	mov rax, 10
	# $43.0 @s64 = 20
	mov rax, 20
	# arg @s64 10
	# arg @s64 20
	# $46.0 @s64 = call[arkoi] saved_2_stack_0, 2
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_0"
	mov rcx, rax
	# $47.0 @s64 = 51
	.loc 1 18 0
	mov rax, 51
	# $48.0 @bool = neq @s64 $46.0, 51
	cmp rcx, 51
	setne al
	# if $48.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $50.0 @s64 = 10
	.loc 1 20 0
	mov rax, 10
	# $51.0 @s64 = 20
	mov rax, 20
	# arg @s64 10
	# arg @s64 20
	# $54.0 @s64 = call[arkoi] saved_2_stack_1, 2
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_1"
	mov rcx, rax
	# $55.0 @s64 = 58
	.loc 1 20 0
	mov rax, 58
	# $56.0 @bool = neq @s64 $54.0, 58
	cmp rcx, 58
	setne al
	# if $56.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $58.0 @s64 = 10
	.loc 1 22 0
	mov rax, 10
	# $59.0 @s64 = 20
	mov rax, 20
	# arg @s64 10
	# arg @s64 20
	# $62.0 @s64 = call[arkoi] saved_2_stack_2, 2
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_2"
	mov rcx, rax
	# $63.0 @s64 = 66
	.loc 1 22 0
	mov rax, 66
	# $64.0 @bool = neq @s64 $62.0, 66
	cmp rcx, 66
	setne al
	# if $64.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $66.0 @s64 = 10
	.loc 1 24 0
	mov rax, 10
	# $67.0 @s64 = 20
	mov rax, 20
	# arg @s64 10
	# arg @s64 20
	# $70.0 @s64 = call[arkoi] saved_2_stack_3, 2
	mov rdi, 10
	mov rsi, 20
	call "arkoi_saved_2_stack_3"
	# $71.0 @s64 = 75
	.loc 1 24 0
	mov rcx, 75
	# $72.0 @bool = neq @s64 $70.0, 75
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
	# $74.0 @s64 = 10
	.loc 1 26 0
	mov rax, 10
	# $75.0 @s64 = 20
	mov rax, 20
	# $76.0 @s64 = 30
	mov rax, 30
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $80.0 @s64 = call[arkoi] saved_3_stack_0, 3
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_0"
	# $81.0 @s64 = 81
	.loc 1 26 0
	mov rcx, 81
	# $82.0 @bool = neq @s64 $80.0, 81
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
	# $84.0 @s64 = 10
	.loc 1 28 0
	mov rax, 10
	# $85.0 @s64 = 20
	mov rax, 20
	# $86.0 @s64 = 30
	mov rax, 30
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $90.0 @s64 = call[arkoi] saved_3_stack_1, 3
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_1"
	mov rcx, rax
	# $91.0 @s64 = 88
	.loc 1 28 0
	mov rax, 88
	# $92.0 @bool = neq @s64 $90.0, 88
	cmp rcx, 88
	setne al
	# if $92.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $94.0 @s64 = 10
	.loc 1 30 0
	mov rax, 10
	# $95.0 @s64 = 20
	mov rax, 20
	# $96.0 @s64 = 30
	mov rax, 30
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $100.0 @s64 = call[arkoi] saved_3_stack_2, 3
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_2"
	mov rcx, rax
	# $101.0 @s64 = 96
	.loc 1 30 0
	mov rax, 96
	# $102.0 @bool = neq @s64 $100.0, 96
	cmp rcx, 96
	setne al
	# if $102.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $104.0 @s64 = 10
	.loc 1 32 0
	mov rax, 10
	# $105.0 @s64 = 20
	mov rax, 20
	# $106.0 @s64 = 30
	mov rax, 30
	# arg @s64 10
	# arg @s64 20
	# arg @s64 30
	# $110.0 @s64 = call[arkoi] saved_3_stack_3, 3
	mov rdi, 10
	mov rsi, 20
	mov rdx, 30
	call "arkoi_saved_3_stack_3"
	# $111.0 @s64 = 105
	.loc 1 32 0
	mov rcx, 105
	# $112.0 @bool = neq @s64 $110.0, 105
	cmp rax, 105
	setne al
	# if $112.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $114.0 @s32 = 0
	.loc 1 34 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.16 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $115.0 @s32 = $01.16
	# ret $115.0
	leave
	ret
.LL47:
	# $113.0 @s32 = 16
	.loc 1 33 0
	mov eax, 16
	# $01.1 @s32 = 16
	mov eax, 16
	# $01.16 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL44:
	# $103.0 @s32 = 15
	.loc 1 31 0
	mov eax, 15
	# $01.2 @s32 = 15
	mov eax, 15
	# $01.16 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL41:
	# $93.0 @s32 = 14
	.loc 1 29 0
	mov eax, 14
	# $01.3 @s32 = 14
	mov eax, 14
	# $01.16 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL38:
	# $83.0 @s32 = 13
	.loc 1 27 0
	mov eax, 13
	# $01.4 @s32 = 13
	mov eax, 13
	# $01.16 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL35:
	# $73.0 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.5 @s32 = 12
	mov eax, 12
	# $01.16 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL32:
	# $65.0 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.6 @s32 = 11
	mov eax, 11
	# $01.16 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL29:
	# $57.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.7 @s32 = 10
	mov eax, 10
	# $01.16 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL26:
	# $49.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.8 @s32 = 9
	mov eax, 9
	# $01.16 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL23:
	# $41.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.9 @s32 = 8
	mov eax, 8
	# $01.16 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL20:
	# $35.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.10 @s32 = 7
	mov eax, 7
	# $01.16 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL17:
	# $29.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.11 @s32 = 6
	mov eax, 6
	# $01.16 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL14:
	# $23.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.12 @s32 = 5
	mov eax, 5
	# $01.16 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL11:
	# $17.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.13 @s32 = 4
	mov eax, 4
	# $01.16 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.14 @s32 = 3
	mov eax, 3
	# $01.16 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.15 @s32 = 2
	mov eax, 2
	# $01.16 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.17 @s32 = 1
	mov eax, 1
	# $01.16 @s32 = $01.17
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_saved_0_stack_0"
.type "arkoi_saved_0_stack_0", @function
"arkoi_saved_0_stack_0":
	enter 0, 0
	# $02.0 @s64 = 1
	.loc 1 37 0
	mov rax, 1
	# $03.0 @s64 = 2
	mov rax, 2
	# $04.0 @s64 = 3
	mov rax, 3
	# $05.0 @s64 = 4
	mov rax, 4
	# $06.0 @s64 = 5
	mov rax, 5
	# $07.0 @s64 = 6
	mov rax, 6
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $14.0 @s64 = call[arkoi] six, 6
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $01.0 @s64 = $14.0
	.loc 1 37 0
	# $15.0 @s64 = $01.0
	# ret $15.0
	leave
	ret
.size "arkoi_saved_0_stack_0", .-"arkoi_saved_0_stack_0"

.global "arkoi_saved_0_stack_1"
.type "arkoi_saved_0_stack_1", @function
"arkoi_saved_0_stack_1":
	enter 0, 0
	# $02.0 @s64 = 1
	.loc 1 40 0
	mov rax, 1
	# $03.0 @s64 = 2
	mov rax, 2
	# $04.0 @s64 = 3
	mov rax, 3
	# $05.0 @s64 = 4
	mov rax, 4
	# $06.0 @s64 = 5
	mov rax, 5
	# $07.0 @s64 = 6
	mov rax, 6
	# $08.0 @s64 = 7
	mov rax, 7
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $16.0 @s64 = call[arkoi] seven, 7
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
	# $01.0 @s64 = $16.0
	.loc 1 40 0
	# $17.0 @s64 = $01.0
	# ret $17.0
	leave
	ret
.size "arkoi_saved_0_stack_1", .-"arkoi_saved_0_stack_1"

.global "arkoi_saved_0_stack_2"
.type "arkoi_saved_0_stack_2", @function
"arkoi_saved_0_stack_2":
	enter 0, 0
	# $02.0 @s64 = 1
	.loc 1 43 0
	mov rax, 1
	# $03.0 @s64 = 2
	mov rax, 2
	# $04.0 @s64 = 3
	mov rax, 3
	# $05.0 @s64 = 4
	mov rax, 4
	# $06.0 @s64 = 5
	mov rax, 5
	# $07.0 @s64 = 6
	mov rax, 6
	# $08.0 @s64 = 7
	mov rax, 7
	# $09.0 @s64 = 8
	mov rax, 8
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $18.0 @s64 = call[arkoi] eight, 8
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
	# $01.0 @s64 = $18.0
	.loc 1 43 0
	# $19.0 @s64 = $01.0
	# ret $19.0
	leave
	ret
.size "arkoi_saved_0_stack_2", .-"arkoi_saved_0_stack_2"

.global "arkoi_saved_0_stack_3"
.type "arkoi_saved_0_stack_3", @function
"arkoi_saved_0_stack_3":
	enter 0, 0
	# $02.0 @s64 = 1
	.loc 1 46 0
	mov rax, 1
	# $03.0 @s64 = 2
	mov rax, 2
	# $04.0 @s64 = 3
	mov rax, 3
	# $05.0 @s64 = 4
	mov rax, 4
	# $06.0 @s64 = 5
	mov rax, 5
	# $07.0 @s64 = 6
	mov rax, 6
	# $08.0 @s64 = 7
	mov rax, 7
	# $09.0 @s64 = 8
	mov rax, 8
	# $10.0 @s64 = 9
	mov rax, 9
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
	# $01.0 @s64 = $20.0
	.loc 1 46 0
	# $21.0 @s64 = $01.0
	# ret $21.0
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
	# $03.0 @s64 = 1
	.loc 1 49 0
	mov rax, 1
	# $04.0 @s64 = 2
	mov rax, 2
	# $05.0 @s64 = 3
	mov rax, 3
	# $06.0 @s64 = 4
	mov rax, 4
	# $07.0 @s64 = 5
	mov rax, 5
	# $08.0 @s64 = 6
	mov rax, 6
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $15.0 @s64 = call[arkoi] six, 6
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	mov rcx, rax
	# $16.0 @s64 = $02.0
	.loc 1 49 0
	mov rax, rbx
	# $17.0 @s64 = add @s64 $15.0, $16.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $17.0
	# $18.0 @s64 = $01.0
	# ret $18.0
	pop rbx
	leave
	ret
.size "arkoi_saved_1_stack_0", .-"arkoi_saved_1_stack_0"

.global "arkoi_saved_1_stack_1"
.type "arkoi_saved_1_stack_1", @function
"arkoi_saved_1_stack_1":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# $03.0 @s64 = 1
	.loc 1 52 0
	mov rax, 1
	# $04.0 @s64 = 2
	mov rax, 2
	# $05.0 @s64 = 3
	mov rax, 3
	# $06.0 @s64 = 4
	mov rax, 4
	# $07.0 @s64 = 5
	mov rax, 5
	# $08.0 @s64 = 6
	mov rax, 6
	# $09.0 @s64 = 7
	mov rax, 7
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $17.0 @s64 = call[arkoi] seven, 7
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
	# $18.0 @s64 = $02.0
	.loc 1 52 0
	mov rcx, rbx
	# $19.0 @s64 = add @s64 $17.0, $18.0
	add rax, rcx
	# $01.0 @s64 = $19.0
	# $20.0 @s64 = $01.0
	# ret $20.0
	pop rbx
	leave
	ret
.size "arkoi_saved_1_stack_1", .-"arkoi_saved_1_stack_1"

.global "arkoi_saved_1_stack_2"
.type "arkoi_saved_1_stack_2", @function
"arkoi_saved_1_stack_2":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# $03.0 @s64 = 1
	.loc 1 55 0
	mov rax, 1
	# $04.0 @s64 = 2
	mov rax, 2
	# $05.0 @s64 = 3
	mov rax, 3
	# $06.0 @s64 = 4
	mov rax, 4
	# $07.0 @s64 = 5
	mov rax, 5
	# $08.0 @s64 = 6
	mov rax, 6
	# $09.0 @s64 = 7
	mov rax, 7
	# $10.0 @s64 = 8
	mov rax, 8
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $19.0 @s64 = call[arkoi] eight, 8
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
	mov rcx, rax
	# $20.0 @s64 = $02.0
	.loc 1 55 0
	mov rax, rbx
	# $21.0 @s64 = add @s64 $19.0, $20.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $21.0
	# $22.0 @s64 = $01.0
	# ret $22.0
	pop rbx
	leave
	ret
.size "arkoi_saved_1_stack_2", .-"arkoi_saved_1_stack_2"

.global "arkoi_saved_1_stack_3"
.type "arkoi_saved_1_stack_3", @function
"arkoi_saved_1_stack_3":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# $03.0 @s64 = 1
	.loc 1 58 0
	mov rax, 1
	# $04.0 @s64 = 2
	mov rax, 2
	# $05.0 @s64 = 3
	mov rax, 3
	# $06.0 @s64 = 4
	mov rax, 4
	# $07.0 @s64 = 5
	mov rax, 5
	# $08.0 @s64 = 6
	mov rax, 6
	# $09.0 @s64 = 7
	mov rax, 7
	# $10.0 @s64 = 8
	mov rax, 8
	# $11.0 @s64 = 9
	mov rax, 9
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
	# $22.0 @s64 = $02.0
	.loc 1 58 0
	mov rcx, rbx
	# $23.0 @s64 = add @s64 $21.0, $22.0
	add rax, rcx
	# $01.0 @s64 = $23.0
	# $24.0 @s64 = $01.0
	# ret $24.0
	pop rbx
	leave
	ret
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
	# $04.0 @s64 = 1
	.loc 1 61 0
	mov rax, 1
	# $05.0 @s64 = 2
	mov rax, 2
	# $06.0 @s64 = 3
	mov rax, 3
	# $07.0 @s64 = 4
	mov rax, 4
	# $08.0 @s64 = 5
	mov rax, 5
	# $09.0 @s64 = 6
	mov rax, 6
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $16.0 @s64 = call[arkoi] six, 6
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $17.0 @s64 = $02.0
	.loc 1 61 0
	mov rcx, r12
	# $18.0 @s64 = add @s64 $16.0, $17.0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $19.0 @s64 = $03.0
	mov rax, rbx
	# $20.0 @s64 = add @s64 $18.0, $19.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $20.0
	# $21.0 @s64 = $01.0
	# ret $21.0
	pop r12
	pop rbx
	leave
	ret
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
	# $04.0 @s64 = 1
	.loc 1 64 0
	mov rax, 1
	# $05.0 @s64 = 2
	mov rax, 2
	# $06.0 @s64 = 3
	mov rax, 3
	# $07.0 @s64 = 4
	mov rax, 4
	# $08.0 @s64 = 5
	mov rax, 5
	# $09.0 @s64 = 6
	mov rax, 6
	# $10.0 @s64 = 7
	mov rax, 7
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $18.0 @s64 = call[arkoi] seven, 7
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
	mov rcx, rax
	# $19.0 @s64 = $02.0
	.loc 1 64 0
	mov rax, r12
	# $20.0 @s64 = add @s64 $18.0, $19.0
	add rcx, rax
	# $21.0 @s64 = $03.0
	mov rax, rbx
	# $22.0 @s64 = add @s64 $20.0, $21.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $22.0
	# $23.0 @s64 = $01.0
	# ret $23.0
	pop r12
	pop rbx
	leave
	ret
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
	# $04.0 @s64 = 1
	.loc 1 67 0
	mov rax, 1
	# $05.0 @s64 = 2
	mov rax, 2
	# $06.0 @s64 = 3
	mov rax, 3
	# $07.0 @s64 = 4
	mov rax, 4
	# $08.0 @s64 = 5
	mov rax, 5
	# $09.0 @s64 = 6
	mov rax, 6
	# $10.0 @s64 = 7
	mov rax, 7
	# $11.0 @s64 = 8
	mov rax, 8
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $20.0 @s64 = call[arkoi] eight, 8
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
	mov rcx, rax
	# $21.0 @s64 = $02.0
	.loc 1 67 0
	mov rax, r12
	# $22.0 @s64 = add @s64 $20.0, $21.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $23.0 @s64 = $03.0
	mov rcx, rbx
	# $24.0 @s64 = add @s64 $22.0, $23.0
	add rax, rcx
	# $01.0 @s64 = $24.0
	# $25.0 @s64 = $01.0
	# ret $25.0
	pop r12
	pop rbx
	leave
	ret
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
	# $04.0 @s64 = 1
	.loc 1 70 0
	mov rax, 1
	# $05.0 @s64 = 2
	mov rax, 2
	# $06.0 @s64 = 3
	mov rax, 3
	# $07.0 @s64 = 4
	mov rax, 4
	# $08.0 @s64 = 5
	mov rax, 5
	# $09.0 @s64 = 6
	mov rax, 6
	# $10.0 @s64 = 7
	mov rax, 7
	# $11.0 @s64 = 8
	mov rax, 8
	# $12.0 @s64 = 9
	mov rax, 9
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
	# $23.0 @s64 = $02.0
	.loc 1 70 0
	mov rcx, r12
	# $24.0 @s64 = add @s64 $22.0, $23.0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $25.0 @s64 = $03.0
	mov rax, rbx
	# $26.0 @s64 = add @s64 $24.0, $25.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $26.0
	# $27.0 @s64 = $01.0
	# ret $27.0
	pop r12
	pop rbx
	leave
	ret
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
	# $05.0 @s64 = 1
	.loc 1 73 0
	mov rax, 1
	# $06.0 @s64 = 2
	mov rax, 2
	# $07.0 @s64 = 3
	mov rax, 3
	# $08.0 @s64 = 4
	mov rax, 4
	# $09.0 @s64 = 5
	mov rax, 5
	# $10.0 @s64 = 6
	mov rax, 6
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# $17.0 @s64 = call[arkoi] six, 6
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	call "arkoi_six"
	# $18.0 @s64 = $02.0
	.loc 1 73 0
	mov rcx, r13
	# $19.0 @s64 = add @s64 $17.0, $18.0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $20.0 @s64 = $03.0
	mov rax, r12
	# $21.0 @s64 = add @s64 $19.0, $20.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $22.0 @s64 = $04.0
	mov rcx, rbx
	# $23.0 @s64 = add @s64 $21.0, $22.0
	add rax, rcx
	# $01.0 @s64 = $23.0
	# $24.0 @s64 = $01.0
	# ret $24.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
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
	# $05.0 @s64 = 1
	.loc 1 76 0
	mov rax, 1
	# $06.0 @s64 = 2
	mov rax, 2
	# $07.0 @s64 = 3
	mov rax, 3
	# $08.0 @s64 = 4
	mov rax, 4
	# $09.0 @s64 = 5
	mov rax, 5
	# $10.0 @s64 = 6
	mov rax, 6
	# $11.0 @s64 = 7
	mov rax, 7
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $19.0 @s64 = call[arkoi] seven, 7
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
	mov rcx, rax
	# $20.0 @s64 = $02.0
	.loc 1 76 0
	mov rax, r13
	# $21.0 @s64 = add @s64 $19.0, $20.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $22.0 @s64 = $03.0
	mov rcx, r12
	# $23.0 @s64 = add @s64 $21.0, $22.0
	add rax, rcx
	# $24.0 @s64 = $04.0
	mov rcx, rbx
	# $25.0 @s64 = add @s64 $23.0, $24.0
	add rax, rcx
	# $01.0 @s64 = $25.0
	# $26.0 @s64 = $01.0
	# ret $26.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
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
	# $05.0 @s64 = 1
	.loc 1 79 0
	mov rax, 1
	# $06.0 @s64 = 2
	mov rax, 2
	# $07.0 @s64 = 3
	mov rax, 3
	# $08.0 @s64 = 4
	mov rax, 4
	# $09.0 @s64 = 5
	mov rax, 5
	# $10.0 @s64 = 6
	mov rax, 6
	# $11.0 @s64 = 7
	mov rax, 7
	# $12.0 @s64 = 8
	mov rax, 8
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $21.0 @s64 = call[arkoi] eight, 8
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
	mov rcx, rax
	# $22.0 @s64 = $02.0
	.loc 1 79 0
	mov rax, r13
	# $23.0 @s64 = add @s64 $21.0, $22.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $24.0 @s64 = $03.0
	mov rcx, r12
	# $25.0 @s64 = add @s64 $23.0, $24.0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $26.0 @s64 = $04.0
	mov rax, rbx
	# $27.0 @s64 = add @s64 $25.0, $26.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $27.0
	# $28.0 @s64 = $01.0
	# ret $28.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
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
	# $05.0 @s64 = 1
	.loc 1 82 0
	mov rax, 1
	# $06.0 @s64 = 2
	mov rax, 2
	# $07.0 @s64 = 3
	mov rax, 3
	# $08.0 @s64 = 4
	mov rax, 4
	# $09.0 @s64 = 5
	mov rax, 5
	# $10.0 @s64 = 6
	mov rax, 6
	# $11.0 @s64 = 7
	mov rax, 7
	# $12.0 @s64 = 8
	mov rax, 8
	# $13.0 @s64 = 9
	mov rax, 9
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
	mov rcx, rax
	# $24.0 @s64 = $02.0
	.loc 1 82 0
	mov rax, r13
	# $25.0 @s64 = add @s64 $23.0, $24.0
	add rcx, rax
	# $26.0 @s64 = $03.0
	mov rax, r12
	# $27.0 @s64 = add @s64 $25.0, $26.0
	add rcx, rax
	# $28.0 @s64 = $04.0
	mov rax, rbx
	# $29.0 @s64 = add @s64 $27.0, $28.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $29.0
	# $30.0 @s64 = $01.0
	# ret $30.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
.size "arkoi_saved_3_stack_3", .-"arkoi_saved_3_stack_3"

.global "arkoi_six"
.type "arkoi_six", @function
"arkoi_six":
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	# $06.0 @s64 = $e.0
	mov rax, r8
	# $07.0 @s64 = $f.0
	mov r8, r9
	# $08.0 @s64 = $02.0
	.loc 1 85 0
	# $09.0 @s64 = $03.0
	# $10.0 @s64 = add @s64 $08.0, $09.0
	mov r10, rdi
	add r10, rsi
	mov rsi, r10
	# $11.0 @s64 = $04.0
	# $12.0 @s64 = add @s64 $10.0, $11.0
	mov r10, rsi
	add r10, rdx
	mov rdx, r10
	# $13.0 @s64 = $05.0
	# $14.0 @s64 = add @s64 $12.0, $13.0
	mov r10, rdx
	add r10, rcx
	mov rcx, r10
	# $15.0 @s64 = $06.0
	# $16.0 @s64 = add @s64 $14.0, $15.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $17.0 @s64 = $07.0
	mov rcx, r8
	# $18.0 @s64 = add @s64 $16.0, $17.0
	add rax, rcx
	# $01.0 @s64 = $18.0
	# $19.0 @s64 = $01.0
	# ret $19.0
	ret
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
	# $09.0 @s64 = $02.0
	.loc 1 88 0
	# $10.0 @s64 = $03.0
	# $11.0 @s64 = add @s64 $09.0, $10.0
	mov r10, rdi
	add r10, rsi
	mov rsi, r10
	# $12.0 @s64 = $04.0
	# $13.0 @s64 = add @s64 $11.0, $12.0
	mov r10, rsi
	add r10, rdx
	mov rdx, r10
	# $14.0 @s64 = $05.0
	# $15.0 @s64 = add @s64 $13.0, $14.0
	mov r10, rdx
	add r10, rcx
	mov rcx, r10
	# $16.0 @s64 = $06.0
	# $17.0 @s64 = add @s64 $15.0, $16.0
	add rcx, rax
	# $18.0 @s64 = $07.0
	mov rax, r8
	# $19.0 @s64 = add @s64 $17.0, $18.0
	add rcx, rax
	# $20.0 @s64 = $08.0
	mov rax, r9
	# $21.0 @s64 = add @s64 $19.0, $20.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $21.0
	# $22.0 @s64 = $01.0
	# ret $22.0
	leave
	ret
.size "arkoi_seven", .-"arkoi_seven"

.global "arkoi_eight"
.type "arkoi_eight", @function
"arkoi_eight":
	enter 16, 0
	# $02.0 @s64 = $a.0
	mov rax, rdi
	# $03.0 @s64 = $b.0
	mov QWORD PTR [rbp - 8], rsi
	# $04.0 @s64 = $c.0
	mov QWORD PTR [rbp - 16], rdx
	# $05.0 @s64 = $d.0
	mov rsi, rcx
	# $06.0 @s64 = $e.0
	mov rdi, r8
	# $07.0 @s64 = $f.0
	mov r8, r9
	# $08.0 @s64 = $g.0
	mov rdx, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rcx, QWORD PTR [rbp + 24]
	# $10.0 @s64 = $02.0
	.loc 1 91 0
	mov r9, rax
	# $11.0 @s64 = $03.0
	mov rax, QWORD PTR [rbp - 8]
	# $12.0 @s64 = add @s64 $10.0, $11.0
	mov r10, r9
	add r10, rax
	mov rax, r10
	# $13.0 @s64 = $04.0
	mov r9, QWORD PTR [rbp - 16]
	# $14.0 @s64 = add @s64 $12.0, $13.0
	mov r10, rax
	add r10, r9
	mov r9, r10
	# $15.0 @s64 = $05.0
	mov rax, rsi
	# $16.0 @s64 = add @s64 $14.0, $15.0
	mov r10, r9
	add r10, rax
	mov rax, r10
	# $17.0 @s64 = $06.0
	mov rsi, rdi
	# $18.0 @s64 = add @s64 $16.0, $17.0
	add rax, rsi
	# $19.0 @s64 = $07.0
	mov rsi, r8
	# $20.0 @s64 = add @s64 $18.0, $19.0
	mov r10, rax
	add r10, rsi
	mov rsi, r10
	# $21.0 @s64 = $08.0
	mov rax, rdx
	# $22.0 @s64 = add @s64 $20.0, $21.0
	mov r10, rsi
	add r10, rax
	mov rdx, r10
	# $23.0 @s64 = $09.0
	mov rax, rcx
	# $24.0 @s64 = add @s64 $22.0, $23.0
	mov r10, rdx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $24.0
	# $25.0 @s64 = $01.0
	# ret $25.0
	leave
	ret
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
	# $07.0 @s64 = $f.0
	mov rdx, r9
	# $08.0 @s64 = $g.0
	mov rcx, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rax, QWORD PTR [rbp + 24]
	# $10.0 @s64 = $i.0
	mov r9, QWORD PTR [rbp + 32]
	# $11.0 @s64 = $02.0
	.loc 1 94 0
	# $12.0 @s64 = $03.0
	# $13.0 @s64 = add @s64 $11.0, $12.0
	mov r10, rdi
	add r10, rsi
	mov rsi, r10
	# $14.0 @s64 = $04.0
	mov rdi, QWORD PTR [rbp - 8]
	# $15.0 @s64 = add @s64 $13.0, $14.0
	add rsi, rdi
	# $16.0 @s64 = $05.0
	mov rdi, QWORD PTR [rbp - 16]
	# $17.0 @s64 = add @s64 $15.0, $16.0
	mov r10, rsi
	add r10, rdi
	mov rdi, r10
	# $18.0 @s64 = $06.0
	mov rsi, r8
	# $19.0 @s64 = add @s64 $17.0, $18.0
	mov r10, rdi
	add r10, rsi
	mov rsi, r10
	# $20.0 @s64 = $07.0
	# $21.0 @s64 = add @s64 $19.0, $20.0
	mov r10, rsi
	add r10, rdx
	mov rdx, r10
	# $22.0 @s64 = $08.0
	# $23.0 @s64 = add @s64 $21.0, $22.0
	mov r10, rdx
	add r10, rcx
	mov rcx, r10
	# $24.0 @s64 = $09.0
	# $25.0 @s64 = add @s64 $23.0, $24.0
	add rcx, rax
	# $26.0 @s64 = $10.0
	mov rax, r9
	# $27.0 @s64 = add @s64 $25.0, $26.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $01.0 @s64 = $27.0
	# $28.0 @s64 = $01.0
	# ret $28.0
	leave
	ret
.size "arkoi_nine", .-"arkoi_nine"

.section .data
