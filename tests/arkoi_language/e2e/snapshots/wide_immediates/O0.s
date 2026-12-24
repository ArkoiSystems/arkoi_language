.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/wide_immediates.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] stored_on_stack, 0
	.loc 1 2 0
	call "arkoi_stored_on_stack"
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
	# $06.0 @s32 = call[arkoi] used_in_instructions, 0
	.loc 1 4 0
	call "arkoi_used_in_instructions"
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
	# $10.0 @s32 = 0
	.loc 1 6 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $11.0 @s32 = $01.2
	# ret $11.0
	leave
	ret
.LL5:
	# $09.0 @s32 = call[arkoi] used_in_instructions, 0
	.loc 1 5 0
	call "arkoi_used_in_instructions"
	# $01.1 @s32 = $09.0
	.loc 1 5 0
	# $01.2 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] stored_on_stack, 0
	.loc 1 3 0
	call "arkoi_stored_on_stack"
	# $01.3 @s32 = $05.0
	.loc 1 3 0
	# $01.2 @s32 = $01.3
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_stored_on_stack"
.type "arkoi_stored_on_stack", @function
"arkoi_stored_on_stack":
	# $03.0 @s64 = 5000000001
	.loc 1 10 0
	mov rax, 5000000001
	# $02.0 @s64 = 5000000001
	mov rax, 5000000001
	# $05.0 @s64 = 5000000002
	.loc 1 11 0
	mov rax, 5000000002
	# $04.0 @s64 = 5000000002
	mov rax, 5000000002
	# $07.0 @s64 = 5000000003
	.loc 1 12 0
	mov rax, 5000000003
	# $06.0 @s64 = 5000000003
	mov rax, 5000000003
	# $09.0 @s64 = 5000000004
	.loc 1 13 0
	mov rax, 5000000004
	# $08.0 @s64 = 5000000004
	mov rax, 5000000004
	# $11.0 @s64 = -5000000005
	.loc 1 14 0
	mov rax, -5000000005
	# $10.0 @s64 = -5000000005
	mov rax, -5000000005
	# $13.0 @s64 = -5000000006
	.loc 1 15 0
	mov rax, -5000000006
	# $12.0 @s64 = -5000000006
	mov rax, -5000000006
	# $15.0 @s64 = -5000000007
	.loc 1 16 0
	mov rax, -5000000007
	# $14.0 @s64 = -5000000007
	mov rax, -5000000007
	# $17.0 @s64 = -5000000008
	.loc 1 17 0
	mov rax, -5000000008
	# $16.0 @s64 = -5000000008
	mov rax, -5000000008
	# $19.0 @u64 = 4294967295
	.loc 1 18 0
	mov rax, 4294967295
	# $18.0 @u64 = 4294967295
	mov rax, 4294967295
	# $20.0 @s64 = 5000000001
	.loc 1 19 0
	mov rax, 5000000001
	# $21.0 @s64 = 5000000002
	mov rax, 5000000002
	# $22.0 @s64 = add @s64 5000000001, 5000000002
	mov r10, 5000000001
	mov r11, 5000000002
	add r10, r11
	mov rax, r10
	# $23.0 @s64 = 5000000003
	mov rcx, 5000000003
	# $24.0 @s64 = add @s64 $22.0, 5000000003
	mov r11, 5000000003
	add rax, r11
	# $25.0 @s64 = 5000000004
	mov rcx, 5000000004
	# $26.0 @s64 = add @s64 $24.0, 5000000004
	mov r10, rax
	mov r11, 5000000004
	add r10, r11
	mov rcx, r10
	# $27.0 @s64 = -5000000005
	mov rax, -5000000005
	# $28.0 @s64 = add @s64 $26.0, -5000000005
	mov r11, -5000000005
	add rcx, r11
	# $29.0 @s64 = -5000000006
	mov rax, -5000000006
	# $30.0 @s64 = add @s64 $28.0, -5000000006
	mov r11, -5000000006
	add rcx, r11
	# $31.0 @s64 = -5000000007
	mov rax, -5000000007
	# $32.0 @s64 = add @s64 $30.0, -5000000007
	mov r11, -5000000007
	add rcx, r11
	# $33.0 @s64 = -5000000008
	mov rax, -5000000008
	# $34.0 @s64 = add @s64 $32.0, -5000000008
	mov r11, -5000000008
	add rcx, r11
	# $35.0 @s64 = -16
	mov rax, -16
	# $36.0 @bool = neq @s64 $34.0, -16
	cmp rcx, -16
	setne al
	# if $36.0 then L10 else L11
	test al, al
	jnz .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $38.0 @s64 = 5000000004
	.loc 1 21 0
	mov rax, 5000000004
	# $39.0 @s64 = 5000000001
	mov rax, 5000000001
	# $40.0 @s64 = sub @s64 5000000004, 5000000001
	mov r10, 5000000004
	mov r11, 5000000001
	sub r10, r11
	mov rax, r10
	# $41.0 @s64 = 3
	mov rcx, 3
	# $42.0 @bool = neq @s64 $40.0, 3
	cmp rax, 3
	setne al
	# if $42.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $44.0 @u64 = 4294967295
	.loc 1 23 0
	mov rax, 4294967295
	# $45.0 @u64 = 1
	mov rax, 1
	# $46.0 @u64 = add @u64 4294967295, 1
	mov r10, 4294967295
	add r10, 1
	mov rax, r10
	# $47.0 @u64 = 4294967296
	mov rcx, 4294967296
	# $48.0 @bool = neq @u64 $46.0, 4294967296
	mov r11, 4294967296
	cmp rax, r11
	setne al
	# if $48.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# $50.0 @s32 = 0
	.loc 1 25 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L9
	jmp .LL9
.LL9:
	# $51.0 @s32 = $01.3
	# ret $51.0
	ret
.LL16:
	# $49.0 @s32 = 3
	.loc 1 24 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L9
	jmp .LL9
.LL13:
	# $43.0 @s32 = 2
	.loc 1 22 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L9
	jmp .LL9
.LL10:
	# $37.0 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L9
	jmp .LL9
.size "arkoi_stored_on_stack", .-"arkoi_stored_on_stack"

.global "arkoi_used_in_instructions"
.type "arkoi_used_in_instructions", @function
"arkoi_used_in_instructions":
	# $03.0 @s64 = 5000000000
	.loc 1 29 0
	mov rax, 5000000000
	# $02.0 @s64 = 5000000000
	mov rax, 5000000000
	# $04.0 @s64 = 5000000000
	.loc 1 30 0
	mov rax, 5000000000
	# $05.0 @s64 = 5000000000
	mov rax, 5000000000
	# $06.0 @s64 = add @s64 5000000000, 5000000000
	mov r10, 5000000000
	mov r11, 5000000000
	add r10, r11
	mov rcx, r10
	# $07.0 @s64 = 10000000000
	mov rax, 10000000000
	# $08.0 @bool = neq @s64 $06.0, 10000000000
	mov r11, 10000000000
	cmp rcx, r11
	setne al
	# if $08.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# goto L23
	jmp .LL23
.LL23:
	# $10.0 @s64 = 5000000000
	.loc 1 32 0
	mov rax, 5000000000
	# $11.0 @s64 = 6000000000
	mov rax, 6000000000
	# $12.0 @s64 = sub @s64 5000000000, 6000000000
	mov r10, 5000000000
	mov r11, 6000000000
	sub r10, r11
	mov rcx, r10
	# $13.0 @s64 = -1000000000
	mov rax, -1000000000
	# $14.0 @bool = neq @s64 $12.0, -1000000000
	cmp rcx, -1000000000
	setne al
	# if $14.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# goto L26
	jmp .LL26
.LL26:
	# $17.0 @s64 = 2
	.loc 1 34 0
	mov rax, 2
	# $16.0 @s64 = 2
	mov rax, 2
	# $18.0 @s64 = 2
	.loc 1 35 0
	mov rax, 2
	# $19.0 @s64 = 3000000000
	mov rax, 3000000000
	# $20.0 @s64 = mul @s64 2, 3000000000
	mov r10, 2
	mov r11, 3000000000
	imul r10, r11
	mov rax, r10
	# $21.0 @s64 = 6000000000
	mov rcx, 6000000000
	# $22.0 @bool = neq @s64 $20.0, 6000000000
	mov r11, 6000000000
	cmp rax, r11
	setne al
	# if $22.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $24.0 @s64 = 5000000000
	.loc 1 37 0
	mov rax, 5000000000
	# $25.0 @s64 = 5000000000
	mov rax, 5000000000
	# $26.0 @bool = gth @s64 5000000000, 5000000000
	mov r10, 5000000000
	mov r11, 5000000000
	cmp r10, r11
	setg al
	# if $26.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# goto L32
	jmp .LL32
.LL32:
	# $28.0 @s64 = 5000000000
	.loc 1 39 0
	mov rax, 5000000000
	# $29.0 @s64 = -5000000000
	mov rax, -5000000000
	# $30.0 @bool = lth @s64 5000000000, -5000000000
	mov r10, 5000000000
	mov r11, -5000000000
	cmp r10, r11
	setl al
	# if $30.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $33.0 @u64 = 18446744073709551614
	.loc 1 41 0
	mov rax, 18446744073709551614
	# $32.0 @u64 = 18446744073709551614
	mov rax, 18446744073709551614
	# $34.0 @u64 = 18446744073709551614
	.loc 1 42 0
	mov rax, 18446744073709551614
	# $35.0 @u64 = 18446744069414584320
	mov rax, 18446744069414584320
	# $36.0 @bool = lth @u64 18446744073709551614, 18446744069414584320
	mov r10, 18446744073709551614
	mov r11, 18446744069414584320
	cmp r10, r11
	setb al
	# if $36.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# $38.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L20
	jmp .LL20
.LL20:
	# $39.0 @s32 = $01.6
	# ret $39.0
	ret
.LL36:
	# $37.0 @s32 = 9
	.loc 1 43 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L20
	jmp .LL20
.LL33:
	# $31.0 @s32 = 8
	.loc 1 40 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.6 @s32 = $01.2
	# goto L20
	jmp .LL20
.LL30:
	# $27.0 @s32 = 7
	.loc 1 38 0
	mov eax, 7
	# $01.3 @s32 = 7
	mov eax, 7
	# $01.6 @s32 = $01.3
	# goto L20
	jmp .LL20
.LL27:
	# $23.0 @s32 = 6
	.loc 1 36 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.4
	# goto L20
	jmp .LL20
.LL24:
	# $15.0 @s32 = 5
	.loc 1 33 0
	mov eax, 5
	# $01.5 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.5
	# goto L20
	jmp .LL20
.LL21:
	# $09.0 @s32 = 4
	.loc 1 31 0
	mov eax, 4
	# $01.7 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.7
	# goto L20
	jmp .LL20
.size "arkoi_used_in_instructions", .-"arkoi_used_in_instructions"

.section .data
