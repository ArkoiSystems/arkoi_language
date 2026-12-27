.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/call_arguments.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] several_arguments, 0
	.loc 1 2 0
	call "arkoi_several_arguments"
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
	# $06.0 @s32 = call[arkoi] nested_calls, 0
	.loc 1 4 0
	call "arkoi_nested_calls"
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
	# $10.0 @s32 = call[arkoi] other_types, 0
	.loc 1 6 0
	call "arkoi_other_types"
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
	# $14.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $15.0 @s32 = $01.3
	# ret $15.0
	leave
	ret
.LL8:
	# $13.0 @s32 = call[arkoi] other_types, 0
	.loc 1 7 0
	call "arkoi_other_types"
	# $01.1 @s32 = $13.0
	.loc 1 7 0
	# $01.3 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] nested_calls, 0
	.loc 1 5 0
	call "arkoi_nested_calls"
	# $01.2 @s32 = $09.0
	.loc 1 5 0
	# $01.3 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] several_arguments, 0
	.loc 1 3 0
	call "arkoi_several_arguments"
	# $01.4 @s32 = $05.0
	.loc 1 3 0
	# $01.3 @s32 = $01.4
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_several_arguments"
.type "arkoi_several_arguments", @function
"arkoi_several_arguments":
	enter 0, 0
	# $02.0 @s32 = 50
	.loc 1 12 0
	mov eax, 50
	# $03.0 @s32 = 8
	mov eax, 8
	# arg @s32 50
	# arg @s32 8
	# $06.0 @s32 = call[arkoi] sub, 2
	mov edi, 50
	mov esi, 8
	call "arkoi_sub"
	mov ecx, eax
	# $07.0 @s32 = 42
	.loc 1 12 0
	mov eax, 42
	# $08.0 @bool = neq @s32 $06.0, 42
	cmp ecx, 42
	setne al
	# if $08.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $10.0 @s32 = 1
	.loc 1 14 0
	mov eax, 1
	# $11.0 @s32 = 2
	mov eax, 2
	# $12.0 @s32 = 3
	mov eax, 3
	# $13.0 @s32 = 4
	mov eax, 4
	# $14.0 @s32 = 5
	mov eax, 5
	# $15.0 @s32 = 6
	mov eax, 6
	# arg @s32 1
	# arg @s32 2
	# arg @s32 3
	# arg @s32 4
	# arg @s32 5
	# arg @s32 6
	# $22.0 @s32 = call[arkoi] weighted, 6
	mov edi, 1
	mov esi, 2
	mov edx, 3
	mov ecx, 4
	mov r8d, 5
	mov r9d, 6
	call "arkoi_weighted"
	# $23.0 @s32 = 654321
	.loc 1 14 0
	mov ecx, 654321
	# $24.0 @bool = neq @s32 $22.0, 654321
	cmp eax, 654321
	setne al
	# if $24.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $27.0 @s32 = 50
	.loc 1 16 0
	mov eax, 50
	# $26.0 @s32 = 50
	mov eax, 50
	# $29.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $28.0 @s32 = 8
	mov eax, 8
	# $30.0 @s32 = 50
	.loc 1 18 0
	mov eax, 50
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 50, 8
	mov r10d, 50
	add r10d, 8
	mov edx, r10d
	# $33.0 @bool = status overflow $32.0
	seto al
	# if $33.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $34.0 @s32 = 50
	.loc 1 18 0
	mov eax, 50
	# $35.0 @s32 = 8
	mov eax, 8
	# $36.0 @s32 = sub @s32 50, 8
	mov r10d, 50
	sub r10d, 8
	mov ecx, r10d
	# $37.0 @bool = status overflow $36.0
	seto al
	# if $37.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# arg @s32 $32.0
	# arg @s32 $36.0
	# $40.0 @s32 = call[arkoi] sub, 2
	.loc 1 18 0
	mov edi, edx
	mov esi, ecx
	call "arkoi_sub"
	# $41.0 @s32 = 16
	.loc 1 18 0
	mov ecx, 16
	# $42.0 @bool = neq @s32 $40.0, 16
	cmp eax, 16
	setne al
	# if $42.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $44.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $45.0 @s32 = $01.3
	# ret $45.0
	leave
	ret
.LL19:
	# $43.0 @s32 = 3
	.loc 1 19 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL24:
	# stop "The difference doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 91
	jmp .Lstop
.LL22:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 84
	jmp .Lstop
.LL16:
	# $25.0 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL13:
	# $09.0 @s32 = 1
	.loc 1 13 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L12
	jmp .LL12
.size "arkoi_several_arguments", .-"arkoi_several_arguments"

.global "arkoi_nested_calls"
.type "arkoi_nested_calls", @function
"arkoi_nested_calls":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = 50
	.loc 1 24 0
	mov eax, 50
	# $03.0 @s32 = 7
	mov eax, 7
	# arg @s32 7
	# $05.0 @s32 = call[arkoi] increment, 1
	mov edi, 7
	call "arkoi_increment"
	# arg @s32 50
	# arg @s32 $05.0
	# $08.0 @s32 = call[arkoi] sub, 2
	.loc 1 24 0
	mov edi, 50
	mov esi, eax
	call "arkoi_sub"
	# $09.0 @s32 = 42
	.loc 1 24 0
	mov ecx, 42
	# $10.0 @bool = neq @s32 $08.0, 42
	cmp eax, 42
	setne al
	# if $10.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $12.0 @s32 = 49
	.loc 1 26 0
	mov eax, 49
	# arg @s32 49
	# $14.0 @s32 = call[arkoi] increment, 1
	mov edi, 49
	call "arkoi_increment"
	mov ecx, eax
	# $15.0 @s32 = 8
	.loc 1 26 0
	mov eax, 8
	# arg @s32 $14.0
	# arg @s32 8
	# $18.0 @s32 = call[arkoi] sub, 2
	mov edi, ecx
	mov esi, 8
	call "arkoi_sub"
	# $19.0 @s32 = 42
	.loc 1 26 0
	mov ecx, 42
	# $20.0 @bool = neq @s32 $18.0, 42
	cmp eax, 42
	setne al
	# if $20.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $22.0 @s32 = 100
	.loc 1 28 0
	mov eax, 100
	# $23.0 @s32 = 50
	mov eax, 50
	# arg @s32 100
	# arg @s32 50
	# $26.0 @s32 = call[arkoi] sub, 2
	mov edi, 100
	mov esi, 50
	call "arkoi_sub"
	mov ebx, eax
	# $27.0 @s32 = 10
	.loc 1 28 0
	mov eax, 10
	# $28.0 @s32 = 2
	mov eax, 2
	# arg @s32 10
	# arg @s32 2
	# $31.0 @s32 = call[arkoi] sub, 2
	mov edi, 10
	mov esi, 2
	call "arkoi_sub"
	# arg @s32 $26.0
	# arg @s32 $31.0
	# $34.0 @s32 = call[arkoi] sub, 2
	.loc 1 28 0
	mov edi, ebx
	mov esi, eax
	call "arkoi_sub"
	mov ecx, eax
	# $35.0 @s32 = 42
	.loc 1 28 0
	mov eax, 42
	# $36.0 @bool = neq @s32 $34.0, 42
	cmp ecx, 42
	setne al
	# if $36.0 then L34 else L35
	test al, al
	jnz .LL34
	jmp .LL35
.LL35:
	# goto L36
	jmp .LL36
.LL36:
	# $38.0 @s32 = 1
	.loc 1 30 0
	mov eax, 1
	# $39.0 @s32 = 5
	mov eax, 5
	# $40.0 @s32 = 3
	mov eax, 3
	# arg @s32 5
	# arg @s32 3
	# $43.0 @s32 = call[arkoi] sub, 2
	mov edi, 5
	mov esi, 3
	call "arkoi_sub"
	mov r12d, eax
	# $44.0 @s32 = 3
	.loc 1 30 0
	mov eax, 3
	# $45.0 @s32 = 9
	mov eax, 9
	# $46.0 @s32 = 5
	mov eax, 5
	# arg @s32 9
	# arg @s32 5
	# $49.0 @s32 = call[arkoi] sub, 2
	mov edi, 9
	mov esi, 5
	call "arkoi_sub"
	mov ebx, eax
	# $50.0 @s32 = 5
	.loc 1 30 0
	mov eax, 5
	# $51.0 @s32 = 5
	mov eax, 5
	# arg @s32 5
	# $53.0 @s32 = call[arkoi] increment, 1
	mov edi, 5
	call "arkoi_increment"
	# arg @s32 1
	# arg @s32 $43.0
	# arg @s32 3
	# arg @s32 $49.0
	# arg @s32 5
	# arg @s32 $53.0
	# $60.0 @s32 = call[arkoi] weighted, 6
	.loc 1 30 0
	mov edi, 1
	mov esi, r12d
	mov edx, 3
	mov ecx, ebx
	mov r8d, 5
	mov r9d, eax
	call "arkoi_weighted"
	mov ecx, eax
	# $61.0 @s32 = 654321
	.loc 1 30 0
	mov eax, 654321
	# $62.0 @bool = neq @s32 $60.0, 654321
	cmp ecx, 654321
	setne al
	# if $62.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# $64.0 @s32 = 0
	.loc 1 32 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L27
	jmp .LL27
.LL27:
	# $65.0 @s32 = $01.4
	# ret $65.0
	pop r12
	pop rbx
	leave
	ret
.LL37:
	# $63.0 @s32 = 7
	.loc 1 31 0
	mov eax, 7
	# $01.1 @s32 = 7
	mov eax, 7
	# $01.4 @s32 = $01.1
	# goto L27
	jmp .LL27
.LL34:
	# $37.0 @s32 = 6
	.loc 1 29 0
	mov eax, 6
	# $01.2 @s32 = 6
	mov eax, 6
	# $01.4 @s32 = $01.2
	# goto L27
	jmp .LL27
.LL31:
	# $21.0 @s32 = 5
	.loc 1 27 0
	mov eax, 5
	# $01.3 @s32 = 5
	mov eax, 5
	# $01.4 @s32 = $01.3
	# goto L27
	jmp .LL27
.LL28:
	# $11.0 @s32 = 4
	.loc 1 25 0
	mov eax, 4
	# $01.5 @s32 = 4
	mov eax, 4
	# $01.4 @s32 = $01.5
	# goto L27
	jmp .LL27
.size "arkoi_nested_calls", .-"arkoi_nested_calls"

.global "arkoi_other_types"
.type "arkoi_other_types", @function
"arkoi_other_types":
	enter 0, 0
	# $02.0 @f64 = 50.5
	.loc 1 35 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $03.0 @f64 = 8.5
	movsd xmm8, QWORD PTR [rip + .Lfloat3]
	# arg @f64 50.5
	# arg @f64 8.5
	# $06.0 @f64 = call[arkoi] sub_float, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat4]
	movsd xmm1, QWORD PTR [rip + .Lfloat5]
	call "arkoi_sub_float"
	movsd xmm8, xmm0
	# $07.0 @f64 = 42
	.loc 1 35 0
	movsd xmm9, QWORD PTR [rip + .Lfloat6]
	# $08.0 @bool = neq @f64 $06.0, 42
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	setne al
	setp r10b
	or al, r10b
	# if $08.0 then L42 else L43
	test al, al
	jnz .LL42
	jmp .LL43
.LL43:
	# goto L44
	jmp .LL44
.LL44:
	# $10.0 @s32 = 50
	.loc 1 37 0
	mov eax, 50
	# $11.0 @f64 = 4
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $12.0 @s32 = 2
	mov eax, 2
	# $13.0 @f64 = 4
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# arg @s32 50
	# arg @f64 4
	# arg @s32 2
	# arg @f64 4
	# $18.0 @f64 = call[arkoi] mixed, 4
	mov edi, 50
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	mov esi, 2
	movsd xmm1, QWORD PTR [rip + .Lfloat11]
	call "arkoi_mixed"
	movsd xmm8, xmm0
	# $19.0 @f64 = 42
	.loc 1 37 0
	movsd xmm9, QWORD PTR [rip + .Lfloat12]
	# $20.0 @bool = neq @f64 $18.0, 42
	ucomisd xmm8, QWORD PTR [rip + .Lfloat13]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# goto L47
	jmp .LL47
.LL47:
	# $23.0 @s32 = 5
	.loc 1 40 0
	mov eax, 5
	# $22.0 @s32 = 5
	mov eax, 5
	# $24.0 @s32 = 42
	.loc 1 41 0
	mov eax, 42
	# $25.0 @s32 = 7
	mov eax, 7
	# $26.0 @bool = 0
	mov dl, 0
	# $27.0 @s32 = 5
	mov eax, 5
	# $28.0 @s32 = 1
	mov eax, 1
	# $29.0 @bool = gth @s32 5, 1
	mov r10d, 5
	cmp r10d, 1
	setg al
	# $26.1 @bool = $26.0
	mov cl, dl
	# if $29.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $33.0 @bool = $26.1
	.loc 1 41 0
	mov al, cl
	# arg @s32 42
	# arg @s32 7
	# arg @bool $33.0
	# $37.0 @s32 = call[arkoi] select, 3
	mov edi, 42
	mov esi, 7
	mov dl, al
	call "arkoi_select"
	# $38.0 @s32 = 42
	.loc 1 41 0
	mov ecx, 42
	# $39.0 @bool = neq @s32 $37.0, 42
	cmp eax, 42
	setne al
	# if $39.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# goto L50
	jmp .LL50
.LL50:
	# $41.0 @s32 = 42
	.loc 1 43 0
	mov eax, 42
	# $42.0 @s32 = 7
	mov eax, 7
	# $43.0 @bool = 0
	mov dl, 0
	# $44.0 @s32 = 5
	mov eax, 5
	# $45.0 @s32 = 9
	mov eax, 9
	# $46.0 @bool = gth @s32 5, 9
	mov r10d, 5
	cmp r10d, 9
	setg al
	# if $46.0 then L57 else L58
	test al, al
	jnz .LL57
	jmp .LL58
.LL58:
	# $47.0 @s32 = 5
	.loc 1 43 0
	mov eax, 5
	# $48.0 @s32 = 1
	mov eax, 1
	# $49.0 @bool = lth @s32 5, 1
	mov r10d, 5
	cmp r10d, 1
	setl cl
	# $43.1 @bool = $43.0
	mov al, dl
	# if $49.0 then L57 else L59
	test cl, cl
	jnz .LL57
	jmp .LL59
.LL59:
	# $50.0 @bool = $43.1
	.loc 1 43 0
	# arg @s32 42
	# arg @s32 7
	# arg @bool $50.0
	# $54.0 @s32 = call[arkoi] select, 3
	mov edi, 42
	mov esi, 7
	mov dl, al
	call "arkoi_select"
	# $55.0 @s32 = 7
	.loc 1 43 0
	mov ecx, 7
	# $56.0 @bool = neq @s32 $54.0, 7
	cmp eax, 7
	setne al
	# if $56.0 then L54 else L55
	test al, al
	jnz .LL54
	jmp .LL55
.LL55:
	# $58.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L41
	jmp .LL41
.LL41:
	# $59.0 @s32 = $01.4
	# ret $59.0
	leave
	ret
.LL54:
	# $57.0 @s32 = 11
	.loc 1 44 0
	mov eax, 11
	# $01.1 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.1
	# goto L41
	jmp .LL41
.LL57:
	# $43.2 @bool = 1
	.loc 1 43 0
	mov al, 1
	# $43.1 @bool = $43.2
	# goto L59
	jmp .LL59
.LL48:
	# $40.0 @s32 = 10
	.loc 1 42 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.4 @s32 = $01.2
	# goto L41
	jmp .LL41
.LL52:
	# $30.0 @s32 = 5
	.loc 1 41 0
	mov eax, 5
	# $31.0 @s32 = 9
	mov eax, 9
	# $32.0 @bool = lth @s32 5, 9
	mov r10d, 5
	cmp r10d, 9
	setl al
	# $26.1 @bool = $26.0
	mov cl, dl
	# if $32.0 then L51 else L53
	test al, al
	jnz .LL51
	jmp .LL53
.LL51:
	# $26.2 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $26.1 @bool = $26.2
	mov cl, al
	# goto L53
	jmp .LL53
.LL45:
	# $21.0 @s32 = 9
	.loc 1 38 0
	mov eax, 9
	# $01.3 @s32 = 9
	mov eax, 9
	# $01.4 @s32 = $01.3
	# goto L41
	jmp .LL41
.LL42:
	# $09.0 @s32 = 8
	.loc 1 36 0
	mov eax, 8
	# $01.5 @s32 = 8
	mov eax, 8
	# $01.4 @s32 = $01.5
	# goto L41
	jmp .LL41
.size "arkoi_other_types", .-"arkoi_other_types"

.global "arkoi_sub"
.type "arkoi_sub", @function
"arkoi_sub":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $02.0
	.loc 1 48 0
	# $05.0 @s32 = $03.0
	# $06.0 @s32 = sub @s32 $04.0, $05.0
	sub ecx, eax
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# $01.0 @s32 = $06.0
	.loc 1 48 0
	mov eax, ecx
	# $08.0 @s32 = $01.0
	# ret $08.0
	ret
.LL62:
	# stop "The difference doesn't fit into @s32"
	.loc 1 48 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 91
	jmp .Lstop
.size "arkoi_sub", .-"arkoi_sub"

.global "arkoi_increment"
.type "arkoi_increment", @function
"arkoi_increment":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 51 0
	mov ecx, eax
	# $04.0 @s32 = 1
	mov eax, 1
	# $05.0 @s32 = add @s32 $03.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	seto cl
	# if $06.0 then L66 else L67
	test cl, cl
	jnz .LL66
	jmp .LL67
.LL67:
	# $01.0 @s32 = $05.0
	.loc 1 51 0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
.LL66:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 84
	jmp .Lstop
.size "arkoi_increment", .-"arkoi_increment"

.global "arkoi_weighted"
.type "arkoi_weighted", @function
"arkoi_weighted":
	# $02.0 @s32 = $a.0
	# $03.0 @s32 = $b.0
	# $04.0 @s32 = $c.0
	mov eax, edx
	# $05.0 @s32 = $d.0
	# $06.0 @s32 = $e.0
	mov edx, r8d
	# $07.0 @s32 = $f.0
	mov r8d, r9d
	# $08.0 @s32 = $02.0
	.loc 1 54 0
	# $09.0 @s32 = $03.0
	# $10.0 @s32 = 10
	mov r9d, 10
	# $11.0 @s32 = mul @s32 $09.0, 10
	mov r10d, esi
	imul r10d, 10
	mov r9d, r10d
	# $12.0 @bool = status overflow $11.0
	seto sil
	# if $12.0 then L70 else L71
	test sil, sil
	jnz .LL70
	jmp .LL71
.LL71:
	# $13.0 @s32 = add @s32 $08.0, $11.0
	.loc 1 54 0
	mov r10d, edi
	add r10d, r9d
	mov esi, r10d
	# $14.0 @bool = status overflow $13.0
	seto dil
	# if $14.0 then L72 else L73
	test dil, dil
	jnz .LL72
	jmp .LL73
.LL73:
	# $15.0 @s32 = $04.0
	.loc 1 54 0
	mov edi, eax
	# $16.0 @s32 = 100
	mov eax, 100
	# $17.0 @s32 = mul @s32 $15.0, 100
	imul edi, 100
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# $19.0 @s32 = add @s32 $13.0, $17.0
	.loc 1 54 0
	add esi, edi
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L76 else L77
	test al, al
	jnz .LL76
	jmp .LL77
.LL77:
	# $21.0 @s32 = $05.0
	.loc 1 54 0
	# $22.0 @s32 = 1000
	mov eax, 1000
	# $23.0 @s32 = mul @s32 $21.0, 1000
	imul ecx, 1000
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L78 else L79
	test al, al
	jnz .LL78
	jmp .LL79
.LL79:
	# $25.0 @s32 = add @s32 $19.0, $23.0
	.loc 1 54 0
	add esi, ecx
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L80 else L81
	test al, al
	jnz .LL80
	jmp .LL81
.LL81:
	# $27.0 @s32 = $06.0
	.loc 1 54 0
	mov ecx, edx
	# $28.0 @s32 = 10000
	mov eax, 10000
	# $29.0 @s32 = mul @s32 $27.0, 10000
	mov r10d, ecx
	imul r10d, 10000
	mov eax, r10d
	# $30.0 @bool = status overflow $29.0
	seto cl
	# if $30.0 then L82 else L83
	test cl, cl
	jnz .LL82
	jmp .LL83
.LL83:
	# $31.0 @s32 = add @s32 $25.0, $29.0
	.loc 1 54 0
	mov r10d, esi
	add r10d, eax
	mov ecx, r10d
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L84 else L85
	test al, al
	jnz .LL84
	jmp .LL85
.LL85:
	# $33.0 @s32 = $07.0
	.loc 1 54 0
	mov eax, r8d
	# $34.0 @s32 = 100000
	mov edx, 100000
	# $35.0 @s32 = mul @s32 $33.0, 100000
	mov r10d, eax
	imul r10d, 100000
	mov edx, r10d
	# $36.0 @bool = status overflow $35.0
	seto al
	# if $36.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $37.0 @s32 = add @s32 $31.0, $35.0
	.loc 1 54 0
	mov r10d, ecx
	add r10d, edx
	mov eax, r10d
	# $38.0 @bool = status overflow $37.0
	seto cl
	# if $38.0 then L88 else L89
	test cl, cl
	jnz .LL88
	jmp .LL89
.LL89:
	# $01.0 @s32 = $37.0
	.loc 1 54 0
	# $39.0 @s32 = $01.0
	# ret $39.0
	ret
.LL88:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 84
	jmp .Lstop
.LL86:
	# stop "The product doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 88
	jmp .Lstop
.LL84:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 84
	jmp .Lstop
.LL82:
	# stop "The product doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 88
	jmp .Lstop
.LL80:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 84
	jmp .Lstop
.LL78:
	# stop "The product doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 88
	jmp .Lstop
.LL76:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 84
	jmp .Lstop
.LL74:
	# stop "The product doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 88
	jmp .Lstop
.LL72:
	# stop "The sum doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 84
	jmp .Lstop
.LL70:
	# stop "The product doesn't fit into @s32"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 88
	jmp .Lstop
.size "arkoi_weighted", .-"arkoi_weighted"

.global "arkoi_sub_float"
.type "arkoi_sub_float", @function
"arkoi_sub_float":
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @f64 = $02.0
	.loc 1 57 0
	# $05.0 @f64 = $03.0
	# $06.0 @f64 = sub @f64 $04.0, $05.0
	movsd xmm10, xmm9
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $06.0
	# $07.0 @f64 = $01.0
	# ret $07.0
	movsd xmm0, xmm8
	ret
.size "arkoi_sub_float", .-"arkoi_sub_float"

.global "arkoi_mixed"
.type "arkoi_mixed", @function
"arkoi_mixed":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm0
	# $04.0 @s32 = $c.0
	mov ecx, esi
	# $05.0 @f64 = $d.0
	movsd xmm12, xmm1
	# $06.0 @s32 = $02.0
	.loc 1 60 0
	# $07.0 @f64 = cast @s32 $06.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $08.0 @f64 = $03.0
	# $09.0 @f64 = sub @f64 $07.0, $08.0
	movsd xmm10, xmm8
	subsd xmm10, xmm9
	movsd xmm9, xmm10
	# $10.0 @s32 = $04.0
	mov eax, ecx
	# $11.0 @f64 = cast @s32 $10.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $12.0 @f64 = $05.0
	# $13.0 @f64 = mul @f64 $11.0, $12.0
	mulsd xmm8, xmm12
	# $14.0 @f64 = 4
	movsd xmm12, QWORD PTR [rip + .Lfloat22]
	# $15.0 @f64 = sub @f64 $13.0, 4
	subsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $16.0 @f64 = sub @f64 $09.0, $15.0
	movsd xmm10, xmm9
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $16.0
	# $17.0 @f64 = $01.0
	# ret $17.0
	movsd xmm0, xmm8
	ret
.size "arkoi_mixed", .-"arkoi_mixed"

.global "arkoi_select"
.type "arkoi_select", @function
"arkoi_select":
	# $02.0 @s32 = $a.0
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $04.0 @bool = $condition.0
	mov al, dl
	# $05.0 @bool = $04.0
	.loc 1 63 0
	# if $05.0 then L96 else L97
	test al, al
	jnz .LL96
	jmp .LL97
.LL97:
	# $07.0 @s32 = $03.0
	.loc 1 65 0
	mov eax, ecx
	# $01.0 @s32 = $07.0
	# $01.1 @s32 = $01.0
	# goto L95
	jmp .LL95
.LL95:
	# $08.0 @s32 = $01.1
	# ret $08.0
	ret
.LL96:
	# $06.0 @s32 = $02.0
	.loc 1 64 0
	mov eax, edi
	# $01.2 @s32 = $06.0
	# $01.1 @s32 = $01.2
	# goto L95
	jmp .LL95
.size "arkoi_select", .-"arkoi_select"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat2: .double	50.5
	.Lfloat3: .double	8.5
	.Lfloat4: .double	50.5
	.Lfloat5: .double	8.5
	.Lfloat6: .double	42
	.Lfloat7: .double	42
	.Lfloat8: .double	4
	.Lfloat9: .double	4
	.Lfloat10: .double	4
	.Lfloat11: .double	4
	.Lfloat12: .double	42
	.Lfloat13: .double	42
	.Lfloat22: .double	4
	.Lfloat23: .double	4
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/call_arguments.ark:18:19: The difference doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/call_arguments.ark:18:12: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/call_arguments.ark:48:12: The difference doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/call_arguments.ark:51:12: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:12: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:60: The product doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:47: The product doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:35: The product doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:25: The product doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/call_arguments.ark:54:16: The product doesn't fit into @s32\012"
