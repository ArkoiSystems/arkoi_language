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
	mov ecx, r10d
	# $33.0 @s32 = 50
	mov eax, 50
	# $34.0 @s32 = 8
	mov eax, 8
	# $35.0 @s32 = sub @s32 50, 8
	mov r10d, 50
	sub r10d, 8
	mov eax, r10d
	# arg @s32 $32.0
	# arg @s32 $35.0
	# $38.0 @s32 = call[arkoi] sub, 2
	mov edi, ecx
	mov esi, eax
	call "arkoi_sub"
	mov ecx, eax
	# $39.0 @s32 = 16
	.loc 1 18 0
	mov eax, 16
	# $40.0 @bool = neq @s32 $38.0, 16
	cmp ecx, 16
	setne al
	# if $40.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $42.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $43.0 @s32 = $01.3
	# ret $43.0
	leave
	ret
.LL19:
	# $41.0 @s32 = 3
	.loc 1 19 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L12
	jmp .LL12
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
	# if $10.0 then L24 else L25
	test al, al
	jnz .LL24
	jmp .LL25
.LL25:
	# goto L26
	jmp .LL26
.LL26:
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
	# if $20.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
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
	# if $36.0 then L30 else L31
	test al, al
	jnz .LL30
	jmp .LL31
.LL31:
	# goto L32
	jmp .LL32
.LL32:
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
	# if $62.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# $64.0 @s32 = 0
	.loc 1 32 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L23
	jmp .LL23
.LL23:
	# $65.0 @s32 = $01.4
	# ret $65.0
	pop r12
	pop rbx
	leave
	ret
.LL33:
	# $63.0 @s32 = 7
	.loc 1 31 0
	mov eax, 7
	# $01.1 @s32 = 7
	mov eax, 7
	# $01.4 @s32 = $01.1
	# goto L23
	jmp .LL23
.LL30:
	# $37.0 @s32 = 6
	.loc 1 29 0
	mov eax, 6
	# $01.2 @s32 = 6
	mov eax, 6
	# $01.4 @s32 = $01.2
	# goto L23
	jmp .LL23
.LL27:
	# $21.0 @s32 = 5
	.loc 1 27 0
	mov eax, 5
	# $01.3 @s32 = 5
	mov eax, 5
	# $01.4 @s32 = $01.3
	# goto L23
	jmp .LL23
.LL24:
	# $11.0 @s32 = 4
	.loc 1 25 0
	mov eax, 4
	# $01.5 @s32 = 4
	mov eax, 4
	# $01.4 @s32 = $01.5
	# goto L23
	jmp .LL23
.size "arkoi_nested_calls", .-"arkoi_nested_calls"

.global "arkoi_other_types"
.type "arkoi_other_types", @function
"arkoi_other_types":
	enter 8, 0
	push rbx
	# $02.0 @f64 = 50.5
	.loc 1 35 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $03.0 @f64 = 8.5
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# arg @f64 50.5
	# arg @f64 8.5
	# $06.0 @f64 = call[arkoi] sub_float, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	movsd xmm1, QWORD PTR [rip + .Lfloat3]
	call "arkoi_sub_float"
	movsd xmm8, xmm0
	# $07.0 @f64 = 42
	.loc 1 35 0
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $08.0 @bool = neq @f64 $06.0, 42
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $08.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $10.0 @s32 = 50
	.loc 1 37 0
	mov eax, 50
	# $11.0 @f64 = 4
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $12.0 @s32 = 2
	mov eax, 2
	# $13.0 @f64 = 4
	movsd xmm8, QWORD PTR [rip + .Lfloat7]
	# arg @s32 50
	# arg @f64 4
	# arg @s32 2
	# arg @f64 4
	# $18.0 @f64 = call[arkoi] mixed, 4
	mov edi, 50
	movsd xmm0, QWORD PTR [rip + .Lfloat8]
	mov esi, 2
	movsd xmm1, QWORD PTR [rip + .Lfloat9]
	call "arkoi_mixed"
	movsd xmm8, xmm0
	# $19.0 @f64 = 42
	.loc 1 37 0
	movsd xmm9, QWORD PTR [rip + .Lfloat10]
	# $20.0 @bool = neq @f64 $18.0, 42
	ucomisd xmm8, QWORD PTR [rip + .Lfloat11]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $23.0 @s32 = 5
	.loc 1 40 0
	mov eax, 5
	# $22.0 @s32 = 5
	mov ebx, 5
	# $24.0 @s32 = 42
	.loc 1 41 0
	mov ecx, 42
	# $25.0 @s32 = 7
	mov edx, 7
	# $26.0 @bool = 0
	mov sil, 0
	# $27.0 @s32 = 5
	mov eax, 5
	# $28.0 @s32 = 1
	mov eax, 1
	# $29.0 @bool = gth @s32 5, 1
	mov r10d, 5
	cmp r10d, 1
	setg al
	# $26.1 @bool = $26.0
	mov dil, sil
	# if $29.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# $33.0 @bool = $26.1
	.loc 1 41 0
	mov al, dil
	# arg @s32 $24.0
	# arg @s32 $25.0
	# arg @bool $33.0
	# $37.0 @s32 = call[arkoi] select, 3
	mov edi, ecx
	mov esi, edx
	mov dl, al
	call "arkoi_select"
	# $38.0 @s32 = 42
	.loc 1 41 0
	mov ecx, 42
	# $39.0 @bool = neq @s32 $37.0, 42
	cmp eax, 42
	setne al
	# if $39.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $41.0 @s32 = 42
	.loc 1 43 0
	mov edx, 42
	# $42.0 @s32 = 7
	mov ecx, 7
	# $43.0 @bool = 0
	mov sil, 0
	# $44.0 @s32 = $22.0
	mov edi, ebx
	# $45.0 @s32 = 9
	mov eax, 9
	# $46.0 @bool = gth @s32 $44.0, 9
	cmp edi, 9
	setg al
	# if $46.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $47.0 @s32 = $22.0
	.loc 1 43 0
	mov edi, ebx
	# $48.0 @s32 = 1
	mov eax, 1
	# $49.0 @bool = lth @s32 $47.0, 1
	cmp edi, 1
	setl dil
	# $43.1 @bool = $43.0
	mov al, sil
	# if $49.0 then L53 else L55
	test dil, dil
	jnz .LL53
	jmp .LL55
.LL55:
	# $50.0 @bool = $43.1
	.loc 1 43 0
	# arg @s32 $41.0
	# arg @s32 $42.0
	# arg @bool $50.0
	# $54.0 @s32 = call[arkoi] select, 3
	mov edi, edx
	mov esi, ecx
	mov dl, al
	call "arkoi_select"
	# $55.0 @s32 = 7
	.loc 1 43 0
	mov ecx, 7
	# $56.0 @bool = neq @s32 $54.0, 7
	cmp eax, 7
	setne al
	# if $56.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $58.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L37
	jmp .LL37
.LL37:
	# $59.0 @s32 = $01.4
	# ret $59.0
	pop rbx
	leave
	ret
.LL50:
	# $57.0 @s32 = 11
	.loc 1 44 0
	mov eax, 11
	# $01.1 @s32 = 11
	mov eax, 11
	# $01.4 @s32 = $01.1
	# goto L37
	jmp .LL37
.LL53:
	# $43.2 @bool = 1
	.loc 1 43 0
	mov al, 1
	# $43.1 @bool = $43.2
	# goto L55
	jmp .LL55
.LL44:
	# $40.0 @s32 = 10
	.loc 1 42 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.4 @s32 = $01.2
	# goto L37
	jmp .LL37
.LL48:
	# $30.0 @s32 = $22.0
	.loc 1 41 0
	mov edi, ebx
	# $31.0 @s32 = 9
	mov eax, 9
	# $32.0 @bool = lth @s32 $30.0, 9
	cmp edi, 9
	setl al
	# $26.1 @bool = $26.0
	mov dil, sil
	# if $32.0 then L47 else L49
	test al, al
	jnz .LL47
	jmp .LL49
.LL47:
	# $26.2 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $26.1 @bool = $26.2
	mov dil, al
	# goto L49
	jmp .LL49
.LL41:
	# $21.0 @s32 = 9
	.loc 1 38 0
	mov eax, 9
	# $01.3 @s32 = 9
	mov eax, 9
	# $01.4 @s32 = $01.3
	# goto L37
	jmp .LL37
.LL38:
	# $09.0 @s32 = 8
	.loc 1 36 0
	mov eax, 8
	# $01.5 @s32 = 8
	mov eax, 8
	# $01.4 @s32 = $01.5
	# goto L37
	jmp .LL37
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
	mov r10d, ecx
	sub r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $06.0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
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
	# $01.0 @s32 = $05.0
	# $06.0 @s32 = $01.0
	# ret $06.0
	ret
.size "arkoi_increment", .-"arkoi_increment"

.global "arkoi_weighted"
.type "arkoi_weighted", @function
"arkoi_weighted":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $b.0
	# $04.0 @s32 = $c.0
	# $05.0 @s32 = $d.0
	mov edi, ecx
	# $06.0 @s32 = $e.0
	mov ecx, r8d
	# $07.0 @s32 = $f.0
	mov r8d, r9d
	# $08.0 @s32 = $02.0
	.loc 1 54 0
	mov r9d, eax
	# $09.0 @s32 = $03.0
	# $10.0 @s32 = 10
	mov eax, 10
	# $11.0 @s32 = mul @s32 $09.0, 10
	mov r10d, esi
	imul r10d, 10
	mov eax, r10d
	# $12.0 @s32 = add @s32 $08.0, $11.0
	mov r10d, r9d
	add r10d, eax
	mov esi, r10d
	# $13.0 @s32 = $04.0
	mov eax, edx
	# $14.0 @s32 = 100
	mov edx, 100
	# $15.0 @s32 = mul @s32 $13.0, 100
	imul eax, 100
	# $16.0 @s32 = add @s32 $12.0, $15.0
	mov r10d, esi
	add r10d, eax
	mov edx, r10d
	# $17.0 @s32 = $05.0
	mov esi, edi
	# $18.0 @s32 = 1000
	mov eax, 1000
	# $19.0 @s32 = mul @s32 $17.0, 1000
	mov r10d, esi
	imul r10d, 1000
	mov eax, r10d
	# $20.0 @s32 = add @s32 $16.0, $19.0
	mov r10d, edx
	add r10d, eax
	mov eax, r10d
	# $21.0 @s32 = $06.0
	mov edx, ecx
	# $22.0 @s32 = 10000
	mov ecx, 10000
	# $23.0 @s32 = mul @s32 $21.0, 10000
	mov r10d, edx
	imul r10d, 10000
	mov ecx, r10d
	# $24.0 @s32 = add @s32 $20.0, $23.0
	add eax, ecx
	# $25.0 @s32 = $07.0
	mov edx, r8d
	# $26.0 @s32 = 100000
	mov ecx, 100000
	# $27.0 @s32 = mul @s32 $25.0, 100000
	mov r10d, edx
	imul r10d, 100000
	mov ecx, r10d
	# $28.0 @s32 = add @s32 $24.0, $27.0
	add eax, ecx
	# $01.0 @s32 = $28.0
	# $29.0 @s32 = $01.0
	# ret $29.0
	ret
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
	movsd xmm12, QWORD PTR [rip + .Lfloat12]
	# $15.0 @f64 = sub @f64 $13.0, 4
	subsd xmm8, QWORD PTR [rip + .Lfloat13]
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
	# if $05.0 then L68 else L69
	test al, al
	jnz .LL68
	jmp .LL69
.LL69:
	# $07.0 @s32 = $03.0
	.loc 1 65 0
	mov eax, ecx
	# $01.0 @s32 = $07.0
	# $01.1 @s32 = $01.0
	# goto L67
	jmp .LL67
.LL67:
	# $08.0 @s32 = $01.1
	# ret $08.0
	ret
.LL68:
	# $06.0 @s32 = $02.0
	.loc 1 64 0
	mov eax, edi
	# $01.2 @s32 = $06.0
	# $01.1 @s32 = $01.2
	# goto L67
	jmp .LL67
.size "arkoi_select", .-"arkoi_select"

.section .data
	.Lfloat0: .double	50.5
	.Lfloat1: .double	8.5
	.Lfloat2: .double	50.5
	.Lfloat3: .double	8.5
	.Lfloat4: .double	42
	.Lfloat5: .double	42
	.Lfloat6: .double	4
	.Lfloat7: .double	4
	.Lfloat8: .double	4
	.Lfloat9: .double	4
	.Lfloat10: .double	42
	.Lfloat11: .double	42
	.Lfloat12: .double	4
	.Lfloat13: .double	4
