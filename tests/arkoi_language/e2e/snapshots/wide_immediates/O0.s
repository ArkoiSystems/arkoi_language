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
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L13 else L14
	test cl, cl
	jnz .LL13
	jmp .LL14
.LL14:
	# $24.0 @s64 = 5000000003
	.loc 1 19 0
	mov rcx, 5000000003
	# $25.0 @s64 = add @s64 $22.0, 5000000003
	mov r10, rax
	mov r11, 5000000003
	add r10, r11
	mov rcx, r10
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L15 else L16
	test al, al
	jnz .LL15
	jmp .LL16
.LL16:
	# $27.0 @s64 = 5000000004
	.loc 1 19 0
	mov rax, 5000000004
	# $28.0 @s64 = add @s64 $25.0, 5000000004
	mov r11, 5000000004
	add rcx, r11
	# $29.0 @bool = status overflow $28.0
	seto al
	# if $29.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# $30.0 @s64 = -5000000005
	.loc 1 19 0
	mov rax, -5000000005
	# $31.0 @s64 = add @s64 $28.0, -5000000005
	mov r11, -5000000005
	add rcx, r11
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $33.0 @s64 = -5000000006
	.loc 1 19 0
	mov rax, -5000000006
	# $34.0 @s64 = add @s64 $31.0, -5000000006
	mov r11, -5000000006
	add rcx, r11
	# $35.0 @bool = status overflow $34.0
	seto al
	# if $35.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# $36.0 @s64 = -5000000007
	.loc 1 19 0
	mov rax, -5000000007
	# $37.0 @s64 = add @s64 $34.0, -5000000007
	mov r10, rcx
	mov r11, -5000000007
	add r10, r11
	mov rax, r10
	# $38.0 @bool = status overflow $37.0
	seto cl
	# if $38.0 then L23 else L24
	test cl, cl
	jnz .LL23
	jmp .LL24
.LL24:
	# $39.0 @s64 = -5000000008
	.loc 1 19 0
	mov rcx, -5000000008
	# $40.0 @s64 = add @s64 $37.0, -5000000008
	mov r10, rax
	mov r11, -5000000008
	add r10, r11
	mov rcx, r10
	# $41.0 @bool = status overflow $40.0
	seto al
	# if $41.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# $42.0 @s64 = -16
	.loc 1 19 0
	mov rax, -16
	# $43.0 @bool = neq @s64 $40.0, -16
	cmp rcx, -16
	setne al
	# if $43.0 then L10 else L11
	test al, al
	jnz .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $45.0 @s64 = 5000000004
	.loc 1 21 0
	mov rax, 5000000004
	# $46.0 @s64 = 5000000001
	mov rax, 5000000001
	# $47.0 @s64 = sub @s64 5000000004, 5000000001
	mov r10, 5000000004
	mov r11, 5000000001
	sub r10, r11
	mov rcx, r10
	# $48.0 @bool = status overflow $47.0
	seto al
	# if $48.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# $49.0 @s64 = 3
	.loc 1 21 0
	mov rax, 3
	# $50.0 @bool = neq @s64 $47.0, 3
	cmp rcx, 3
	setne al
	# if $50.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $52.0 @u64 = 4294967295
	.loc 1 23 0
	mov rax, 4294967295
	# $53.0 @u64 = 1
	mov rax, 1
	# $54.0 @u64 = add @u64 4294967295, 1
	mov r10, 4294967295
	add r10, 1
	mov rcx, r10
	# $55.0 @bool = status overflow $54.0
	setc al
	# if $55.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $56.0 @u64 = 4294967296
	.loc 1 23 0
	mov rax, 4294967296
	# $57.0 @bool = neq @u64 $54.0, 4294967296
	mov r11, 4294967296
	cmp rcx, r11
	setne al
	# if $57.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# $59.0 @s32 = 0
	.loc 1 25 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L9
	jmp .LL9
.LL9:
	# $60.0 @s32 = $01.3
	# ret $60.0
	ret
.LL32:
	# $58.0 @s32 = 3
	.loc 1 24 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L9
	jmp .LL9
.LL35:
	# stop "The sum doesn't fit into @u64"
	.loc 1 23 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 84
	jmp .Lstop
.LL27:
	# $51.0 @s32 = 2
	.loc 1 22 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L9
	jmp .LL9
.LL30:
	# stop "The difference doesn't fit into @s64"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 91
	jmp .Lstop
.LL10:
	# $44.0 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L9
	jmp .LL9
.LL25:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL23:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL21:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL19:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL17:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL15:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
.LL13:
	# stop "The sum doesn't fit into @s64"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 84
	jmp .Lstop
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
	mov rax, r10
	# $07.0 @bool = status overflow $06.0
	seto cl
	# if $07.0 then L42 else L43
	test cl, cl
	jnz .LL42
	jmp .LL43
.LL43:
	# $08.0 @s64 = 10000000000
	.loc 1 30 0
	mov rcx, 10000000000
	# $09.0 @bool = neq @s64 $06.0, 10000000000
	mov r11, 10000000000
	cmp rax, r11
	setne al
	# if $09.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# goto L41
	jmp .LL41
.LL41:
	# $11.0 @s64 = 5000000000
	.loc 1 32 0
	mov rax, 5000000000
	# $12.0 @s64 = 6000000000
	mov rax, 6000000000
	# $13.0 @s64 = sub @s64 5000000000, 6000000000
	mov r10, 5000000000
	mov r11, 6000000000
	sub r10, r11
	mov rcx, r10
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $15.0 @s64 = -1000000000
	.loc 1 32 0
	mov rax, -1000000000
	# $16.0 @bool = neq @s64 $13.0, -1000000000
	cmp rcx, -1000000000
	setne al
	# if $16.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $19.0 @s64 = 2
	.loc 1 34 0
	mov rax, 2
	# $18.0 @s64 = 2
	mov rax, 2
	# $20.0 @s64 = 2
	.loc 1 35 0
	mov rax, 2
	# $21.0 @s64 = 3000000000
	mov rax, 3000000000
	# $22.0 @s64 = mul @s64 2, 3000000000
	mov r10, 2
	mov r11, 3000000000
	imul r10, r11
	mov rax, r10
	# $23.0 @bool = status overflow $22.0
	seto cl
	# if $23.0 then L52 else L53
	test cl, cl
	jnz .LL52
	jmp .LL53
.LL53:
	# $24.0 @s64 = 6000000000
	.loc 1 35 0
	mov rcx, 6000000000
	# $25.0 @bool = neq @s64 $22.0, 6000000000
	mov r11, 6000000000
	cmp rax, r11
	setne al
	# if $25.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# goto L51
	jmp .LL51
.LL51:
	# $27.0 @s64 = 5000000000
	.loc 1 37 0
	mov rax, 5000000000
	# $28.0 @s64 = 5000000000
	mov rax, 5000000000
	# $29.0 @bool = gth @s64 5000000000, 5000000000
	mov r10, 5000000000
	mov r11, 5000000000
	cmp r10, r11
	setg al
	# if $29.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# goto L56
	jmp .LL56
.LL56:
	# $31.0 @s64 = 5000000000
	.loc 1 39 0
	mov rax, 5000000000
	# $32.0 @s64 = -5000000000
	mov rax, -5000000000
	# $33.0 @bool = lth @s64 5000000000, -5000000000
	mov r10, 5000000000
	mov r11, -5000000000
	cmp r10, r11
	setl al
	# if $33.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# goto L59
	jmp .LL59
.LL59:
	# $36.0 @u64 = 18446744073709551614
	.loc 1 41 0
	mov rax, 18446744073709551614
	# $35.0 @u64 = 18446744073709551614
	mov rax, 18446744073709551614
	# $37.0 @u64 = 18446744073709551614
	.loc 1 42 0
	mov rax, 18446744073709551614
	# $38.0 @u64 = 18446744069414584320
	mov rax, 18446744069414584320
	# $39.0 @bool = lth @u64 18446744073709551614, 18446744069414584320
	mov r10, 18446744073709551614
	mov r11, 18446744069414584320
	cmp r10, r11
	setb al
	# if $39.0 then L60 else L61
	test al, al
	jnz .LL60
	jmp .LL61
.LL61:
	# $41.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L38
	jmp .LL38
.LL38:
	# $42.0 @s32 = $01.6
	# ret $42.0
	ret
.LL60:
	# $40.0 @s32 = 9
	.loc 1 43 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.6 @s32 = $01.1
	# goto L38
	jmp .LL38
.LL57:
	# $34.0 @s32 = 8
	.loc 1 40 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.6 @s32 = $01.2
	# goto L38
	jmp .LL38
.LL54:
	# $30.0 @s32 = 7
	.loc 1 38 0
	mov eax, 7
	# $01.3 @s32 = 7
	mov eax, 7
	# $01.6 @s32 = $01.3
	# goto L38
	jmp .LL38
.LL49:
	# $26.0 @s32 = 6
	.loc 1 36 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.4
	# goto L38
	jmp .LL38
.LL52:
	# stop "The product doesn't fit into @s64"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 88
	jmp .Lstop
.LL44:
	# $17.0 @s32 = 5
	.loc 1 33 0
	mov eax, 5
	# $01.5 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.5
	# goto L38
	jmp .LL38
.LL47:
	# stop "The difference doesn't fit into @s64"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 91
	jmp .Lstop
.LL39:
	# $10.0 @s32 = 4
	.loc 1 31 0
	mov eax, 4
	# $01.7 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.7
	# goto L38
	jmp .LL38
.LL42:
	# stop "The sum doesn't fit into @s64"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 84
	jmp .Lstop
.size "arkoi_used_in_instructions", .-"arkoi_used_in_instructions"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/wide_immediates.ark:23:8: The sum doesn't fit into @u64\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/wide_immediates.ark:21:8: The difference doesn't fit into @s64\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/wide_immediates.ark:19:8: The sum doesn't fit into @s64\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/wide_immediates.ark:35:8: The product doesn't fit into @s64\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/wide_immediates.ark:32:8: The difference doesn't fit into @s64\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/wide_immediates.ark:30:8: The sum doesn't fit into @s64\012"
