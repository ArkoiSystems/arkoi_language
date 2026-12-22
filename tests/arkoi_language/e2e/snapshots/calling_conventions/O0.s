.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/calling_conventions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 40
	.loc 1 2 0
	mov eax, 40
	# $03.0 @s32 = 2
	mov eax, 2
	# arg @s32 40
	# arg @s32 2
	# $06.0 @s32 = call[c] add, 2
	mov edi, 40
	mov esi, 2
	call "add"
	# $07.0 @s32 = 42
	.loc 1 2 0
	mov ecx, 42
	# $08.0 @bool = neq @s32 $06.0, 42
	cmp eax, 42
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @s32 = 21
	.loc 1 4 0
	mov eax, 21
	# arg @s32 21
	# $12.0 @s32 = call[arkoi] twice, 1
	mov edi, 21
	call "arkoi_twice"
	mov ecx, eax
	# $13.0 @s32 = 42
	.loc 1 4 0
	mov eax, 42
	# $14.0 @bool = neq @s32 $12.0, 42
	cmp ecx, 42
	setne al
	# if $14.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $16.0 @f64 = 1.5
	.loc 1 6 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# arg @f64 1.5
	# $18.0 @f64 = call[c] rax, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "rax"
	movsd xmm8, xmm0
	# $19.0 @f64 = 3
	.loc 1 6 0
	movsd xmm9, QWORD PTR [rip + .Lfloat2]
	# $20.0 @bool = neq @f64 $18.0, 3
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $22.0 @s32 = 5
	.loc 1 8 0
	mov eax, 5
	# arg @s32 5
	# $24.0 @s32 = call[c] mod, 1
	mov edi, 5
	call "mod"
	mov ecx, eax
	# $25.0 @s32 = 42
	.loc 1 8 0
	mov eax, 42
	# $26.0 @bool = neq @s32 $24.0, 42
	cmp ecx, 42
	setne al
	# if $26.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $28.0 @s64 = 1
	.loc 1 10 0
	mov rax, 1
	# $29.0 @s64 = 2
	mov rax, 2
	# $30.0 @s64 = 3
	mov rax, 3
	# $31.0 @s64 = 4
	mov rax, 4
	# $32.0 @s64 = 5
	mov rax, 5
	# $33.0 @s64 = 6
	mov rax, 6
	# $34.0 @s64 = 70
	mov rax, 70
	# $35.0 @s64 = 8
	mov rax, 8
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 70
	# arg @s64 8
	# $44.0 @s64 = call[c] stack_arguments, 8
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 70
	mov QWORD PTR [rsp + 8], 8
	call "stack_arguments"
	add rsp, 16
	# $45.0 @s64 = 99
	.loc 1 10 0
	mov rcx, 99
	# $46.0 @bool = neq @s64 $44.0, 99
	cmp rax, 99
	setne al
	# if $46.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $48.0 @s32 = 5
	.loc 1 12 0
	mov eax, 5
	# arg @s32 5
	# $50.0 @s32 = call[c] countdown, 1
	mov edi, 5
	call "countdown"
	mov ecx, eax
	# $51.0 @s32 = 15
	.loc 1 12 0
	mov eax, 15
	# $52.0 @bool = neq @s32 $50.0, 15
	cmp ecx, 15
	setne al
	# if $52.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $54.0 @s32 = call[c] L1, 0
	.loc 1 14 0
	call "L1"
	# $55.0 @s32 = 7
	.loc 1 14 0
	mov ecx, 7
	# $56.0 @bool = neq @s32 $54.0, 7
	cmp eax, 7
	setne al
	# if $56.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $58.0 @f64 = call[c] float0, 0
	.loc 1 16 0
	call "float0"
	movsd xmm8, xmm0
	# $59.0 @f64 = 0.5
	.loc 1 16 0
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $60.0 @bool = neq @f64 $58.0, 0.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $60.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $62.0 @s64 = 9
	.loc 1 18 0
	mov rax, 9
	# arg @s64 9
	# $64.0 @s64 = call[c] int0, 1
	mov rdi, 9
	call "int0"
	# $65.0 @s64 = 3
	.loc 1 18 0
	mov rcx, 3
	# $66.0 @bool = neq @s64 $64.0, 3
	cmp rax, 3
	setne al
	# if $66.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $68.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.9 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $69.0 @s32 = $01.9
	# ret $69.0
	leave
	ret
.LL26:
	# $67.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.9 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL23:
	# $61.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.9 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL20:
	# $57.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.3 @s32 = 7
	mov eax, 7
	# $01.9 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL17:
	# $53.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.4 @s32 = 6
	mov eax, 6
	# $01.9 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL14:
	# $47.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.5 @s32 = 5
	mov eax, 5
	# $01.9 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL11:
	# $27.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.6 @s32 = 4
	mov eax, 4
	# $01.9 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL8:
	# $21.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.7 @s32 = 3
	mov eax, 3
	# $01.9 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL5:
	# $15.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.8 @s32 = 2
	mov eax, 2
	# $01.9 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.10 @s32 = 1
	mov eax, 1
	# $01.9 @s32 = $01.10
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "add"
.type "add", @function
"add":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = $a.0
	mov r12d, edi
	# $03.0 @s32 = $b.0
	mov ebx, esi
	# $04.0 @s32 = $02.0
	.loc 1 24 0
	mov eax, r12d
	# arg @s32 $04.0
	# $06.0 @s32 = call[arkoi] twice, 1
	mov edi, eax
	call "arkoi_twice"
	mov ecx, eax
	# $07.0 @s32 = $02.0
	.loc 1 24 0
	mov eax, r12d
	# $08.0 @s32 = sub @s32 $06.0, $07.0
	sub ecx, eax
	# $09.0 @s32 = $03.0
	mov eax, ebx
	# $10.0 @s32 = add @s32 $08.0, $09.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $10.0
	# $11.0 @s32 = $01.0
	# ret $11.0
	pop r12
	pop rbx
	leave
	ret
.size "add", .-"add"

.global "arkoi_twice"
.type "arkoi_twice", @function
"arkoi_twice":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 27 0
	mov ecx, eax
	# $04.0 @s32 = 2
	mov eax, 2
	# $05.0 @s32 = mul @s32 $03.0, 2
	mov r10d, ecx
	imul r10d, 2
	mov eax, r10d
	# $01.0 @s32 = $05.0
	# $06.0 @s32 = $01.0
	# ret $06.0
	ret
.size "arkoi_twice", .-"arkoi_twice"

.global "rax"
.type "rax", @function
"rax":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 31 0
	# $04.0 @f64 = 2
	movsd xmm9, QWORD PTR [rip + .Lfloat6]
	# $05.0 @f64 = mul @f64 $03.0, 2
	mulsd xmm8, QWORD PTR [rip + .Lfloat7]
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "rax", .-"rax"

.global "mod"
.type "mod", @function
"mod":
	enter 0, 0
	# $02.0 @s32 = $x.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 34 0
	# $04.0 @s32 = 37
	mov ecx, 37
	# arg @s32 $03.0
	# arg @s32 37
	# $07.0 @s32 = call[c] add, 2
	mov edi, eax
	mov esi, 37
	call "add"
	# $01.0 @s32 = $07.0
	.loc 1 34 0
	# $08.0 @s32 = $01.0
	# ret $08.0
	leave
	ret
.size "mod", .-"mod"

.global "stack_arguments"
.type "stack_arguments", @function
"stack_arguments":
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
	.loc 1 37 0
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
.size "stack_arguments", .-"stack_arguments"

.global "countdown"
.type "countdown", @function
"countdown":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $n.0
	mov edx, edi
	# $03.0 @s32 = $02.0
	.loc 1 41 0
	mov ecx, edx
	# $04.0 @s32 = 0
	mov eax, 0
	# $05.0 @bool = equ @s32 $03.0, 0
	cmp ecx, 0
	sete al
	# if $05.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# $07.0 @s32 = $02.0
	.loc 1 43 0
	mov ebx, edx
	# $08.0 @s32 = $02.0
	mov ecx, edx
	# $09.0 @s32 = 1
	mov eax, 1
	# $10.0 @s32 = sub @s32 $08.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# arg @s32 $10.0
	# $12.0 @s32 = call[arkoi] arkoi_countdown, 1
	mov edi, eax
	call "arkoi_arkoi_countdown"
	# $13.0 @s32 = add @s32 $07.0, $12.0
	.loc 1 43 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $13.0
	# $01.1 @s32 = $01.0
	# goto L40
	jmp .LL40
.LL40:
	# $14.0 @s32 = $01.1
	# ret $14.0
	pop rbx
	leave
	ret
.LL41:
	# $06.0 @s32 = 0
	.loc 1 42 0
	mov eax, 0
	# $01.2 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L40
	jmp .LL40
.size "countdown", .-"countdown"

.global "arkoi_arkoi_countdown"
.type "arkoi_arkoi_countdown", @function
"arkoi_arkoi_countdown":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $n.0
	mov edx, edi
	# $03.0 @s32 = $02.0
	.loc 1 46 0
	mov ecx, edx
	# $04.0 @s32 = 0
	mov eax, 0
	# $05.0 @bool = equ @s32 $03.0, 0
	cmp ecx, 0
	sete al
	# if $05.0 then L46 else L47
	test al, al
	jnz .LL46
	jmp .LL47
.LL47:
	# $07.0 @s32 = $02.0
	.loc 1 48 0
	mov ebx, edx
	# $08.0 @s32 = $02.0
	mov ecx, edx
	# $09.0 @s32 = 1
	mov eax, 1
	# $10.0 @s32 = sub @s32 $08.0, 1
	mov r10d, ecx
	sub r10d, 1
	mov eax, r10d
	# arg @s32 $10.0
	# $12.0 @s32 = call[c] countdown, 1
	mov edi, eax
	call "countdown"
	# $13.0 @s32 = add @s32 $07.0, $12.0
	.loc 1 48 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $13.0
	# $01.1 @s32 = $01.0
	# goto L45
	jmp .LL45
.LL45:
	# $14.0 @s32 = $01.1
	# ret $14.0
	pop rbx
	leave
	ret
.LL46:
	# $06.0 @s32 = 0
	.loc 1 47 0
	mov eax, 0
	# $01.2 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L45
	jmp .LL45
.size "arkoi_arkoi_countdown", .-"arkoi_arkoi_countdown"

.global "L1"
.type "L1", @function
"L1":
	# $02.0 @s32 = 7
	.loc 1 52 0
	mov eax, 7
	# $01.0 @s32 = 7
	mov eax, 7
	# $03.0 @s32 = 7
	mov eax, 7
	# ret 7
	mov eax, 7
	ret
.size "L1", .-"L1"

.global "float0"
.type "float0", @function
"float0":
	# $02.0 @f64 = 0.5
	.loc 1 55 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $01.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# $03.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat10]
	# ret 0.5
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	ret
.size "float0", .-"float0"

.global "int0"
.type "int0", @function
"int0":
	# $02.0 @s64 = $x.0
	mov rax, rdi
	# $03.0 @s64 = $02.0
	.loc 1 58 0
	# $04.0 @s64 = 3
	mov rcx, 3
	# $05.0 @s64 = div @s64 $03.0, 3
	mov r10, rax
	mov r11, rdx
	cqo
	idiv QWORD PTR [rip + .Lint12]
	mov rdx, r11
	# $01.0 @s64 = $05.0
	# $06.0 @s64 = $01.0
	# ret $06.0
	ret
.size "int0", .-"int0"

.section .data
	.Lfloat0: .double	1.5
	.Lfloat1: .double	1.5
	.Lfloat2: .double	3
	.Lfloat3: .double	3
	.Lfloat4: .double	0.5
	.Lfloat5: .double	0.5
	.Lfloat6: .double	2
	.Lfloat7: .double	2
	.Lfloat8: .double	0.5
	.Lfloat9: .double	0.5
	.Lfloat10: .double	0.5
	.Lfloat11: .double	0.5
	.Lint12: .quad	3
