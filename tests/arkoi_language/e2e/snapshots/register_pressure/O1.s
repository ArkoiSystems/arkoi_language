.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/register_pressure.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 1
	# $04.0 @s32 = call[arkoi] with_parameter, 1
	.loc 1 2 0
	mov edi, 1
	call "arkoi_with_parameter"
	# $06.0 @bool = neq @s32 $04.0, 55
	.loc 1 2 0
	cmp eax, 55
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 1
	# $10.0 @s32 = call[arkoi] with_call_results, 1
	.loc 1 4 0
	mov edi, 1
	call "arkoi_with_call_results"
	# $12.0 @bool = neq @s32 $10.0, 45
	.loc 1 4 0
	cmp eax, 45
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 1
	# arg @s32 2
	# $18.0 @s32 = call[arkoi] across_calls, 2
	.loc 1 6 0
	mov edi, 1
	mov esi, 2
	call "arkoi_across_calls"
	# $20.0 @bool = neq @s32 $18.0, 43
	.loc 1 6 0
	cmp eax, 43
	setne al
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 3
	# $24.0 @s32 = call[arkoi] in_loop, 1
	.loc 1 8 0
	mov edi, 3
	call "arkoi_in_loop"
	# $26.0 @bool = neq @s32 $24.0, 132
	.loc 1 8 0
	cmp eax, 132
	setne al
	# if $26.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @f64 1
	# $30.0 @f64 = call[arkoi] with_floats, 1
	.loc 1 10 0
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	call "arkoi_with_floats"
	movsd xmm8, xmm0
	# $32.0 @bool = neq @f64 $30.0, 55
	.loc 1 10 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $01.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.5
	leave
	ret
.LL14:
	# $01.1 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL11:
	# $01.2 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL8:
	# $01.3 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL5:
	# $01.4 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL2:
	# $01.6 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.5 @s32 = $01.6
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_with_parameter"
.type "arkoi_with_parameter", @function
"arkoi_with_parameter":
	# $02.0 @s32 = $p.0
	mov r8d, edi
	# $06.0 @s32 = add @s32 $02.0, 1
	.loc 1 16 0
	mov r10d, r8d
	add r10d, 1
	mov edi, r10d
	# $10.0 @s32 = add @s32 $02.0, 2
	.loc 1 17 0
	mov r10d, r8d
	add r10d, 2
	mov DWORD PTR [rsp - 4], r10d
	# $14.0 @s32 = add @s32 $02.0, 3
	.loc 1 18 0
	mov r10d, r8d
	add r10d, 3
	mov r9d, r10d
	# $18.0 @s32 = add @s32 $02.0, 4
	.loc 1 19 0
	mov r10d, r8d
	add r10d, 4
	mov eax, r10d
	# $22.0 @s32 = add @s32 $02.0, 5
	.loc 1 20 0
	mov r10d, r8d
	add r10d, 5
	mov esi, r10d
	# $26.0 @s32 = add @s32 $02.0, 6
	.loc 1 21 0
	mov r10d, r8d
	add r10d, 6
	mov DWORD PTR [rsp - 8], r10d
	# $30.0 @s32 = add @s32 $02.0, 7
	.loc 1 22 0
	mov r10d, r8d
	add r10d, 7
	mov edx, r10d
	# $34.0 @s32 = add @s32 $02.0, 8
	.loc 1 23 0
	mov r10d, r8d
	add r10d, 8
	mov ecx, r10d
	# $38.0 @s32 = add @s32 $02.0, 9
	.loc 1 24 0
	mov r10d, r8d
	add r10d, 9
	mov DWORD PTR [rsp - 12], r10d
	# $41.0 @s32 = add @s32 $06.0, $10.0
	.loc 1 25 0
	add edi, DWORD PTR [rsp - 4]
	# $43.0 @s32 = add @s32 $41.0, $14.0
	add edi, r9d
	# $45.0 @s32 = add @s32 $43.0, $18.0
	mov r10d, edi
	add r10d, eax
	mov eax, r10d
	# $47.0 @s32 = add @s32 $45.0, $22.0
	add eax, esi
	# $49.0 @s32 = add @s32 $47.0, $26.0
	add eax, DWORD PTR [rsp - 8]
	# $51.0 @s32 = add @s32 $49.0, $30.0
	add eax, edx
	# $53.0 @s32 = add @s32 $51.0, $34.0
	add eax, ecx
	# $55.0 @s32 = add @s32 $53.0, $38.0
	add eax, DWORD PTR [rsp - 12]
	# $57.0 @s32 = add @s32 $55.0, $02.0
	add eax, r8d
	# ret $57.0
	ret
.size "arkoi_with_parameter", .-"arkoi_with_parameter"

.global "arkoi_with_call_results"
.type "arkoi_with_call_results", @function
"arkoi_with_call_results":
	enter 24, 0
	push rbx
	push r12
	push r13
	push r14
	push r15
	# $02.0 @s32 = $p.0
	mov DWORD PTR [rbp - 4], edi
	# arg @s32 $02.0
	# $06.0 @s32 = call[arkoi] identity, 1
	.loc 1 29 0
	mov edi, DWORD PTR [rbp - 4]
	call "arkoi_identity"
	mov DWORD PTR [rbp - 8], eax
	# $10.0 @s32 = add @s32 $02.0, 1
	.loc 1 30 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 1
	mov eax, r10d
	# arg @s32 $10.0
	# $12.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov DWORD PTR [rbp - 12], eax
	# $16.0 @s32 = add @s32 $02.0, 2
	.loc 1 31 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 2
	mov eax, r10d
	# arg @s32 $16.0
	# $18.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov DWORD PTR [rbp - 16], eax
	# $22.0 @s32 = add @s32 $02.0, 3
	.loc 1 32 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 3
	mov eax, r10d
	# arg @s32 $22.0
	# $24.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r15d, eax
	# $28.0 @s32 = add @s32 $02.0, 4
	.loc 1 33 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 4
	mov eax, r10d
	# arg @s32 $28.0
	# $30.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov ebx, eax
	# $34.0 @s32 = add @s32 $02.0, 5
	.loc 1 34 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 5
	mov eax, r10d
	# arg @s32 $34.0
	# $36.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r12d, eax
	# $40.0 @s32 = add @s32 $02.0, 6
	.loc 1 35 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 6
	mov eax, r10d
	# arg @s32 $40.0
	# $42.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r13d, eax
	# $46.0 @s32 = add @s32 $02.0, 7
	.loc 1 36 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 7
	mov eax, r10d
	# arg @s32 $46.0
	# $48.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r14d, eax
	# $52.0 @s32 = add @s32 $02.0, 8
	.loc 1 37 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 8
	mov eax, r10d
	# arg @s32 $52.0
	# $54.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $57.0 @s32 = add @s32 $06.0, $12.0
	.loc 1 38 0
	mov r10d, DWORD PTR [rbp - 8]
	add r10d, DWORD PTR [rbp - 12]
	mov ecx, r10d
	# $59.0 @s32 = add @s32 $57.0, $18.0
	add ecx, DWORD PTR [rbp - 16]
	# $61.0 @s32 = add @s32 $59.0, $24.0
	add ecx, r15d
	# $63.0 @s32 = add @s32 $61.0, $30.0
	add ecx, ebx
	# $65.0 @s32 = add @s32 $63.0, $36.0
	add ecx, r12d
	# $67.0 @s32 = add @s32 $65.0, $42.0
	add ecx, r13d
	# $69.0 @s32 = add @s32 $67.0, $48.0
	add ecx, r14d
	# $71.0 @s32 = add @s32 $69.0, $54.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# ret $71.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.size "arkoi_with_call_results", .-"arkoi_with_call_results"

.global "arkoi_across_calls"
.type "arkoi_across_calls", @function
"arkoi_across_calls":
	enter 24, 0
	push rbx
	push r12
	push r13
	push r14
	push r15
	# $02.0 @s32 = $p.0
	mov DWORD PTR [rbp - 4], edi
	# $03.0 @s32 = $q.0
	mov r12d, esi
	# $07.0 @s32 = add @s32 $02.0, 1
	.loc 1 41 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 1
	mov DWORD PTR [rbp - 8], r10d
	# $11.0 @s32 = add @s32 $02.0, 2
	.loc 1 42 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 2
	mov ebx, r10d
	# $15.0 @s32 = add @s32 $02.0, 3
	.loc 1 43 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 3
	mov r13d, r10d
	# $19.0 @s32 = add @s32 $02.0, 4
	.loc 1 44 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 4
	mov DWORD PTR [rbp - 12], r10d
	# $23.0 @s32 = add @s32 $02.0, 5
	.loc 1 45 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 5
	mov DWORD PTR [rbp - 16], r10d
	# $27.0 @s32 = add @s32 $02.0, 6
	.loc 1 46 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 6
	mov DWORD PTR [rbp - 20], r10d
	# $31.0 @s32 = add @s32 $02.0, 7
	.loc 1 47 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 7
	mov r15d, r10d
	# arg @s32 $03.0
	# $35.0 @s32 = call[arkoi] identity, 1
	.loc 1 48 0
	mov edi, r12d
	call "arkoi_identity"
	mov r14d, eax
	# arg @s32 $07.0
	# $38.0 @s32 = call[arkoi] identity, 1
	.loc 1 48 0
	mov edi, DWORD PTR [rbp - 8]
	call "arkoi_identity"
	# $39.0 @s32 = add @s32 $35.0, $38.0
	.loc 1 48 0
	mov r10d, r14d
	add r10d, eax
	mov eax, r10d
	# $42.0 @s32 = add @s32 $39.0, $07.0
	.loc 1 49 0
	add eax, DWORD PTR [rbp - 8]
	# $44.0 @s32 = add @s32 $42.0, $11.0
	add eax, ebx
	# $46.0 @s32 = add @s32 $44.0, $15.0
	add eax, r13d
	# $48.0 @s32 = add @s32 $46.0, $19.0
	add eax, DWORD PTR [rbp - 12]
	# $50.0 @s32 = add @s32 $48.0, $23.0
	add eax, DWORD PTR [rbp - 16]
	# $52.0 @s32 = add @s32 $50.0, $27.0
	add eax, DWORD PTR [rbp - 20]
	# $54.0 @s32 = add @s32 $52.0, $31.0
	add eax, r15d
	# $56.0 @s32 = add @s32 $54.0, $02.0
	add eax, DWORD PTR [rbp - 4]
	# $58.0 @s32 = add @s32 $56.0, $03.0
	mov r10d, eax
	add r10d, r12d
	mov ebx, r10d
	# arg @s32 $03.0
	# $61.0 @s32 = call[arkoi] identity, 1
	mov edi, r12d
	call "arkoi_identity"
	# $62.0 @s32 = add @s32 $58.0, $61.0
	.loc 1 49 0
	add ebx, eax
	# arg @s32 $02.0
	# $65.0 @s32 = call[arkoi] identity, 1
	mov edi, DWORD PTR [rbp - 4]
	call "arkoi_identity"
	# $66.0 @s32 = sub @s32 $62.0, $65.0
	.loc 1 49 0
	mov r10d, ebx
	sub r10d, eax
	mov eax, r10d
	# ret $66.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.size "arkoi_across_calls", .-"arkoi_across_calls"

.global "arkoi_in_loop"
.type "arkoi_in_loop", @function
"arkoi_in_loop":
	enter 8, 0
	push rbx
	push r12
	push r13
	# $02.0 @s32 = $count.0
	mov ebx, edi
	# $03.0 @s32 = 0
	.loc 1 52 0
	mov eax, 0
	# $05.0 @s32 = 0
	.loc 1 53 0
	mov ecx, 0
	# $05.1 @s32 = $05.0
	mov r12d, ecx
	# $03.1 @s32 = $03.0
	mov esi, eax
	# goto L25
	jmp .LL25
.LL25:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 54 0
	cmp r12d, ebx
	setl al
	# if $09.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# ret $03.1
	mov eax, esi
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL26:
	# $13.0 @s32 = add @s32 $05.1, 1
	.loc 1 55 0
	mov r10d, r12d
	add r10d, 1
	mov edi, r10d
	# $17.0 @s32 = add @s32 $05.1, 2
	.loc 1 56 0
	mov r10d, r12d
	add r10d, 2
	mov r9d, r10d
	# $21.0 @s32 = add @s32 $05.1, 3
	.loc 1 57 0
	mov r10d, r12d
	add r10d, 3
	mov DWORD PTR [rbp - 4], r10d
	# $25.0 @s32 = add @s32 $05.1, 4
	.loc 1 58 0
	mov r10d, r12d
	add r10d, 4
	mov r8d, r10d
	# $29.0 @s32 = add @s32 $05.1, 5
	.loc 1 59 0
	mov r10d, r12d
	add r10d, 5
	mov edx, r10d
	# $33.0 @s32 = add @s32 $05.1, 6
	.loc 1 60 0
	mov r10d, r12d
	add r10d, 6
	mov DWORD PTR [rbp - 8], r10d
	# $37.0 @s32 = add @s32 $05.1, 7
	.loc 1 61 0
	mov r10d, r12d
	add r10d, 7
	mov ecx, r10d
	# $41.0 @s32 = add @s32 $05.1, 8
	.loc 1 62 0
	mov r10d, r12d
	add r10d, 8
	mov eax, r10d
	# $44.0 @s32 = add @s32 $03.1, $13.0
	.loc 1 63 0
	add esi, edi
	# $46.0 @s32 = add @s32 $44.0, $17.0
	add esi, r9d
	# $48.0 @s32 = add @s32 $46.0, $21.0
	add esi, DWORD PTR [rbp - 4]
	# $50.0 @s32 = add @s32 $48.0, $25.0
	add esi, r8d
	# $52.0 @s32 = add @s32 $50.0, $29.0
	mov r10d, esi
	add r10d, edx
	mov edx, r10d
	# $54.0 @s32 = add @s32 $52.0, $33.0
	add edx, DWORD PTR [rbp - 8]
	# $56.0 @s32 = add @s32 $54.0, $37.0
	mov r10d, edx
	add r10d, ecx
	mov ecx, r10d
	# $58.0 @s32 = add @s32 $56.0, $41.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $60.0 @s32 = sub @s32 $58.0, $05.1
	mov r10d, eax
	sub r10d, r12d
	mov r13d, r10d
	# arg @s32 $05.1
	# $63.0 @s32 = call[arkoi] identity, 1
	mov edi, r12d
	call "arkoi_identity"
	# $64.0 @s32 = add @s32 $60.0, $63.0
	.loc 1 63 0
	mov r10d, r13d
	add r10d, eax
	mov eax, r10d
	# $03.2 @s32 = $64.0
	mov ecx, eax
	# $67.0 @s32 = add @s32 $05.1, 1
	.loc 1 64 0
	mov r10d, r12d
	add r10d, 1
	mov eax, r10d
	# $05.2 @s32 = $67.0
	# $05.1 @s32 = $05.2
	mov r12d, eax
	# $03.1 @s32 = $03.2
	mov esi, ecx
	# goto L25
	jmp .LL25
.size "arkoi_in_loop", .-"arkoi_in_loop"

.global "arkoi_with_floats"
.type "arkoi_with_floats", @function
"arkoi_with_floats":
	# $02.0 @f64 = $p.0
	movsd xmm15, xmm0
	# $06.0 @f64 = add @f64 $02.0, 1
	.loc 1 68 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat2]
	movsd xmm14, xmm10
	# $10.0 @f64 = add @f64 $02.0, 2
	.loc 1 69 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat3]
	movsd QWORD PTR [rsp - 8], xmm10
	# $14.0 @f64 = add @f64 $02.0, 3
	.loc 1 70 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat4]
	movsd QWORD PTR [rsp - 16], xmm10
	# $18.0 @f64 = add @f64 $02.0, 4
	.loc 1 71 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat5]
	movsd xmm8, xmm10
	# $22.0 @f64 = add @f64 $02.0, 5
	.loc 1 72 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat6]
	movsd xmm13, xmm10
	# $26.0 @f64 = add @f64 $02.0, 6
	.loc 1 73 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat7]
	movsd QWORD PTR [rsp - 24], xmm10
	# $30.0 @f64 = add @f64 $02.0, 7
	.loc 1 74 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat8]
	movsd xmm12, xmm10
	# $34.0 @f64 = add @f64 $02.0, 8
	.loc 1 75 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat9]
	movsd xmm9, xmm10
	# $38.0 @f64 = add @f64 $02.0, 9
	.loc 1 76 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat10]
	movsd QWORD PTR [rsp - 32], xmm10
	# $41.0 @f64 = add @f64 $06.0, $10.0
	.loc 1 77 0
	addsd xmm14, QWORD PTR [rsp - 8]
	# $43.0 @f64 = add @f64 $41.0, $14.0
	addsd xmm14, QWORD PTR [rsp - 16]
	# $45.0 @f64 = add @f64 $43.0, $18.0
	movsd xmm10, xmm14
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $47.0 @f64 = add @f64 $45.0, $22.0
	addsd xmm8, xmm13
	# $49.0 @f64 = add @f64 $47.0, $26.0
	addsd xmm8, QWORD PTR [rsp - 24]
	# $51.0 @f64 = add @f64 $49.0, $30.0
	addsd xmm8, xmm12
	# $53.0 @f64 = add @f64 $51.0, $34.0
	addsd xmm8, xmm9
	# $55.0 @f64 = add @f64 $53.0, $38.0
	addsd xmm8, QWORD PTR [rsp - 32]
	# $57.0 @f64 = add @f64 $55.0, $02.0
	addsd xmm8, xmm15
	# ret $57.0
	movsd xmm0, xmm8
	ret
.size "arkoi_with_floats", .-"arkoi_with_floats"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @s32 = $p.0
	mov eax, edi
	# ret $02.0
	ret
.size "arkoi_identity", .-"arkoi_identity"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	55
	.Lfloat2: .double	1
	.Lfloat3: .double	2
	.Lfloat4: .double	3
	.Lfloat5: .double	4
	.Lfloat6: .double	5
	.Lfloat7: .double	6
	.Lfloat8: .double	7
	.Lfloat9: .double	8
	.Lfloat10: .double	9
