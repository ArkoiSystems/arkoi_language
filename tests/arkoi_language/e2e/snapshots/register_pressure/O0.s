.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/register_pressure.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 1
	.loc 1 2 0
	mov eax, 1
	# arg @s32 1
	# $04.0 @s32 = call[arkoi] with_parameter, 1
	mov edi, 1
	call "arkoi_with_parameter"
	# $05.0 @s32 = 55
	.loc 1 2 0
	mov ecx, 55
	# $06.0 @bool = neq @s32 $04.0, 55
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
	# $08.0 @s32 = 1
	.loc 1 4 0
	mov eax, 1
	# arg @s32 1
	# $10.0 @s32 = call[arkoi] with_call_results, 1
	mov edi, 1
	call "arkoi_with_call_results"
	# $11.0 @s32 = 45
	.loc 1 4 0
	mov ecx, 45
	# $12.0 @bool = neq @s32 $10.0, 45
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
	# $14.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $15.0 @s32 = 2
	mov eax, 2
	# arg @s32 1
	# arg @s32 2
	# $18.0 @s32 = call[arkoi] across_calls, 2
	mov edi, 1
	mov esi, 2
	call "arkoi_across_calls"
	mov ecx, eax
	# $19.0 @s32 = 43
	.loc 1 6 0
	mov eax, 43
	# $20.0 @bool = neq @s32 $18.0, 43
	cmp ecx, 43
	setne al
	# if $20.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $22.0 @s32 = 3
	.loc 1 8 0
	mov eax, 3
	# arg @s32 3
	# $24.0 @s32 = call[arkoi] in_loop, 1
	mov edi, 3
	call "arkoi_in_loop"
	# $25.0 @s32 = 132
	.loc 1 8 0
	mov ecx, 132
	# $26.0 @bool = neq @s32 $24.0, 132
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
	# $28.0 @f64 = 1
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# arg @f64 1
	# $30.0 @f64 = call[arkoi] with_floats, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "arkoi_with_floats"
	movsd xmm8, xmm0
	# $31.0 @f64 = 55
	.loc 1 10 0
	movsd xmm9, QWORD PTR [rip + .Lfloat2]
	# $32.0 @bool = neq @f64 $30.0, 55
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $34.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $35.0 @s32 = $01.5
	# ret $35.0
	leave
	ret
.LL14:
	# $33.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL11:
	# $27.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.2 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL8:
	# $21.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.3 @s32 = 3
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.4 @s32 = 2
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.6 @s32 = 1
	mov eax, 1
	# $01.5 @s32 = $01.6
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_with_parameter"
.type "arkoi_with_parameter", @function
"arkoi_with_parameter":
	# $02.0 @s32 = $p.0
	mov DWORD PTR [rsp - 4], edi
	# $04.0 @s32 = $02.0
	.loc 1 16 0
	mov ecx, DWORD PTR [rsp - 4]
	# $05.0 @s32 = 1
	mov eax, 1
	# $06.0 @s32 = add @s32 $04.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $03.0 @s32 = $06.0
	mov ecx, eax
	# $08.0 @s32 = $02.0
	.loc 1 17 0
	mov edx, DWORD PTR [rsp - 4]
	# $09.0 @s32 = 2
	mov eax, 2
	# $10.0 @s32 = add @s32 $08.0, 2
	mov r10d, edx
	add r10d, 2
	mov eax, r10d
	# $07.0 @s32 = $10.0
	mov edi, eax
	# $12.0 @s32 = $02.0
	.loc 1 18 0
	mov eax, DWORD PTR [rsp - 4]
	# $13.0 @s32 = 3
	mov edx, 3
	# $14.0 @s32 = add @s32 $12.0, 3
	add eax, 3
	# $11.0 @s32 = $14.0
	mov DWORD PTR [rsp - 8], eax
	# $16.0 @s32 = $02.0
	.loc 1 19 0
	mov eax, DWORD PTR [rsp - 4]
	# $17.0 @s32 = 4
	mov edx, 4
	# $18.0 @s32 = add @s32 $16.0, 4
	add eax, 4
	# $15.0 @s32 = $18.0
	mov r9d, eax
	# $20.0 @s32 = $02.0
	.loc 1 20 0
	mov eax, DWORD PTR [rsp - 4]
	# $21.0 @s32 = 5
	mov edx, 5
	# $22.0 @s32 = add @s32 $20.0, 5
	add eax, 5
	# $19.0 @s32 = $22.0
	mov DWORD PTR [rsp - 12], eax
	# $24.0 @s32 = $02.0
	.loc 1 21 0
	mov eax, DWORD PTR [rsp - 4]
	# $25.0 @s32 = 6
	mov edx, 6
	# $26.0 @s32 = add @s32 $24.0, 6
	add eax, 6
	# $23.0 @s32 = $26.0
	mov DWORD PTR [rsp - 16], eax
	# $28.0 @s32 = $02.0
	.loc 1 22 0
	mov edx, DWORD PTR [rsp - 4]
	# $29.0 @s32 = 7
	mov eax, 7
	# $30.0 @s32 = add @s32 $28.0, 7
	mov r10d, edx
	add r10d, 7
	mov eax, r10d
	# $27.0 @s32 = $30.0
	mov edx, eax
	# $32.0 @s32 = $02.0
	.loc 1 23 0
	mov esi, DWORD PTR [rsp - 4]
	# $33.0 @s32 = 8
	mov eax, 8
	# $34.0 @s32 = add @s32 $32.0, 8
	mov r10d, esi
	add r10d, 8
	mov eax, r10d
	# $31.0 @s32 = $34.0
	mov esi, eax
	# $36.0 @s32 = $02.0
	.loc 1 24 0
	mov r8d, DWORD PTR [rsp - 4]
	# $37.0 @s32 = 9
	mov eax, 9
	# $38.0 @s32 = add @s32 $36.0, 9
	mov r10d, r8d
	add r10d, 9
	mov eax, r10d
	# $35.0 @s32 = $38.0
	# $39.0 @s32 = $03.0
	.loc 1 25 0
	# $40.0 @s32 = $07.0
	# $41.0 @s32 = add @s32 $39.0, $40.0
	add ecx, edi
	# $42.0 @s32 = $11.0
	mov edi, DWORD PTR [rsp - 8]
	# $43.0 @s32 = add @s32 $41.0, $42.0
	add ecx, edi
	# $44.0 @s32 = $15.0
	mov edi, r9d
	# $45.0 @s32 = add @s32 $43.0, $44.0
	add ecx, edi
	# $46.0 @s32 = $19.0
	mov edi, DWORD PTR [rsp - 12]
	# $47.0 @s32 = add @s32 $45.0, $46.0
	mov r10d, ecx
	add r10d, edi
	mov edi, r10d
	# $48.0 @s32 = $23.0
	mov ecx, DWORD PTR [rsp - 16]
	# $49.0 @s32 = add @s32 $47.0, $48.0
	mov r10d, edi
	add r10d, ecx
	mov ecx, r10d
	# $50.0 @s32 = $27.0
	# $51.0 @s32 = add @s32 $49.0, $50.0
	mov r10d, ecx
	add r10d, edx
	mov edx, r10d
	# $52.0 @s32 = $31.0
	mov ecx, esi
	# $53.0 @s32 = add @s32 $51.0, $52.0
	mov r10d, edx
	add r10d, ecx
	mov ecx, r10d
	# $54.0 @s32 = $35.0
	# $55.0 @s32 = add @s32 $53.0, $54.0
	add ecx, eax
	# $56.0 @s32 = $02.0
	mov eax, DWORD PTR [rsp - 4]
	# $57.0 @s32 = add @s32 $55.0, $56.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $57.0
	# $58.0 @s32 = $01.0
	# ret $58.0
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
	# $04.0 @s32 = $02.0
	.loc 1 29 0
	mov eax, DWORD PTR [rbp - 4]
	# arg @s32 $04.0
	# $06.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $03.0 @s32 = $06.0
	.loc 1 29 0
	mov DWORD PTR [rbp - 8], eax
	# $08.0 @s32 = $02.0
	.loc 1 30 0
	mov ecx, DWORD PTR [rbp - 4]
	# $09.0 @s32 = 1
	mov eax, 1
	# $10.0 @s32 = add @s32 $08.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# arg @s32 $10.0
	# $12.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $07.0 @s32 = $12.0
	.loc 1 30 0
	mov r15d, eax
	# $14.0 @s32 = $02.0
	.loc 1 31 0
	mov eax, DWORD PTR [rbp - 4]
	# $15.0 @s32 = 2
	mov ecx, 2
	# $16.0 @s32 = add @s32 $14.0, 2
	add eax, 2
	# arg @s32 $16.0
	# $18.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $13.0 @s32 = $18.0
	.loc 1 31 0
	mov DWORD PTR [rbp - 12], eax
	# $20.0 @s32 = $02.0
	.loc 1 32 0
	mov ecx, DWORD PTR [rbp - 4]
	# $21.0 @s32 = 3
	mov eax, 3
	# $22.0 @s32 = add @s32 $20.0, 3
	mov r10d, ecx
	add r10d, 3
	mov eax, r10d
	# arg @s32 $22.0
	# $24.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $19.0 @s32 = $24.0
	.loc 1 32 0
	mov DWORD PTR [rbp - 16], eax
	# $26.0 @s32 = $02.0
	.loc 1 33 0
	mov ecx, DWORD PTR [rbp - 4]
	# $27.0 @s32 = 4
	mov eax, 4
	# $28.0 @s32 = add @s32 $26.0, 4
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# arg @s32 $28.0
	# $30.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $25.0 @s32 = $30.0
	.loc 1 33 0
	mov ebx, eax
	# $32.0 @s32 = $02.0
	.loc 1 34 0
	mov ecx, DWORD PTR [rbp - 4]
	# $33.0 @s32 = 5
	mov eax, 5
	# $34.0 @s32 = add @s32 $32.0, 5
	mov r10d, ecx
	add r10d, 5
	mov eax, r10d
	# arg @s32 $34.0
	# $36.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $31.0 @s32 = $36.0
	.loc 1 34 0
	mov r12d, eax
	# $38.0 @s32 = $02.0
	.loc 1 35 0
	mov eax, DWORD PTR [rbp - 4]
	# $39.0 @s32 = 6
	mov ecx, 6
	# $40.0 @s32 = add @s32 $38.0, 6
	add eax, 6
	# arg @s32 $40.0
	# $42.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $37.0 @s32 = $42.0
	.loc 1 35 0
	mov r13d, eax
	# $44.0 @s32 = $02.0
	.loc 1 36 0
	mov ecx, DWORD PTR [rbp - 4]
	# $45.0 @s32 = 7
	mov eax, 7
	# $46.0 @s32 = add @s32 $44.0, 7
	mov r10d, ecx
	add r10d, 7
	mov eax, r10d
	# arg @s32 $46.0
	# $48.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $43.0 @s32 = $48.0
	.loc 1 36 0
	mov r14d, eax
	# $50.0 @s32 = $02.0
	.loc 1 37 0
	mov ecx, DWORD PTR [rbp - 4]
	# $51.0 @s32 = 8
	mov eax, 8
	# $52.0 @s32 = add @s32 $50.0, 8
	mov r10d, ecx
	add r10d, 8
	mov eax, r10d
	# arg @s32 $52.0
	# $54.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $49.0 @s32 = $54.0
	.loc 1 37 0
	# $55.0 @s32 = $03.0
	.loc 1 38 0
	mov ecx, DWORD PTR [rbp - 8]
	# $56.0 @s32 = $07.0
	mov edx, r15d
	# $57.0 @s32 = add @s32 $55.0, $56.0
	add ecx, edx
	# $58.0 @s32 = $13.0
	mov edx, DWORD PTR [rbp - 12]
	# $59.0 @s32 = add @s32 $57.0, $58.0
	add ecx, edx
	# $60.0 @s32 = $19.0
	mov edx, DWORD PTR [rbp - 16]
	# $61.0 @s32 = add @s32 $59.0, $60.0
	add ecx, edx
	# $62.0 @s32 = $25.0
	mov edx, ebx
	# $63.0 @s32 = add @s32 $61.0, $62.0
	mov r10d, ecx
	add r10d, edx
	mov edx, r10d
	# $64.0 @s32 = $31.0
	mov ecx, r12d
	# $65.0 @s32 = add @s32 $63.0, $64.0
	add edx, ecx
	# $66.0 @s32 = $37.0
	mov ecx, r13d
	# $67.0 @s32 = add @s32 $65.0, $66.0
	add edx, ecx
	# $68.0 @s32 = $43.0
	mov ecx, r14d
	# $69.0 @s32 = add @s32 $67.0, $68.0
	mov r10d, edx
	add r10d, ecx
	mov ecx, r10d
	# $70.0 @s32 = $49.0
	# $71.0 @s32 = add @s32 $69.0, $70.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $71.0
	# $72.0 @s32 = $01.0
	# ret $72.0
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
	mov DWORD PTR [rbp - 8], esi
	# $05.0 @s32 = $02.0
	.loc 1 41 0
	mov ecx, DWORD PTR [rbp - 4]
	# $06.0 @s32 = 1
	mov eax, 1
	# $07.0 @s32 = add @s32 $05.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $04.0 @s32 = $07.0
	mov r12d, eax
	# $09.0 @s32 = $02.0
	.loc 1 42 0
	mov ecx, DWORD PTR [rbp - 4]
	# $10.0 @s32 = 2
	mov eax, 2
	# $11.0 @s32 = add @s32 $09.0, 2
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $08.0 @s32 = $11.0
	mov DWORD PTR [rbp - 12], eax
	# $13.0 @s32 = $02.0
	.loc 1 43 0
	mov eax, DWORD PTR [rbp - 4]
	# $14.0 @s32 = 3
	mov ecx, 3
	# $15.0 @s32 = add @s32 $13.0, 3
	add eax, 3
	# $12.0 @s32 = $15.0
	mov DWORD PTR [rbp - 16], eax
	# $17.0 @s32 = $02.0
	.loc 1 44 0
	mov ecx, DWORD PTR [rbp - 4]
	# $18.0 @s32 = 4
	mov eax, 4
	# $19.0 @s32 = add @s32 $17.0, 4
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $16.0 @s32 = $19.0
	mov DWORD PTR [rbp - 20], eax
	# $21.0 @s32 = $02.0
	.loc 1 45 0
	mov ecx, DWORD PTR [rbp - 4]
	# $22.0 @s32 = 5
	mov eax, 5
	# $23.0 @s32 = add @s32 $21.0, 5
	mov r10d, ecx
	add r10d, 5
	mov eax, r10d
	# $20.0 @s32 = $23.0
	mov r15d, eax
	# $25.0 @s32 = $02.0
	.loc 1 46 0
	mov eax, DWORD PTR [rbp - 4]
	# $26.0 @s32 = 6
	mov ecx, 6
	# $27.0 @s32 = add @s32 $25.0, 6
	add eax, 6
	# $24.0 @s32 = $27.0
	mov r13d, eax
	# $29.0 @s32 = $02.0
	.loc 1 47 0
	mov ecx, DWORD PTR [rbp - 4]
	# $30.0 @s32 = 7
	mov eax, 7
	# $31.0 @s32 = add @s32 $29.0, 7
	mov r10d, ecx
	add r10d, 7
	mov eax, r10d
	# $28.0 @s32 = $31.0
	mov ebx, eax
	# $33.0 @s32 = $03.0
	.loc 1 48 0
	mov eax, DWORD PTR [rbp - 8]
	# arg @s32 $33.0
	# $35.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r14d, eax
	# $36.0 @s32 = $04.0
	.loc 1 48 0
	mov eax, r12d
	# arg @s32 $36.0
	# $38.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $39.0 @s32 = add @s32 $35.0, $38.0
	.loc 1 48 0
	mov r10d, r14d
	add r10d, eax
	mov eax, r10d
	# $32.0 @s32 = $39.0
	# $40.0 @s32 = $32.0
	.loc 1 49 0
	# $41.0 @s32 = $04.0
	mov ecx, r12d
	# $42.0 @s32 = add @s32 $40.0, $41.0
	add eax, ecx
	# $43.0 @s32 = $08.0
	mov ecx, DWORD PTR [rbp - 12]
	# $44.0 @s32 = add @s32 $42.0, $43.0
	add eax, ecx
	# $45.0 @s32 = $12.0
	mov ecx, DWORD PTR [rbp - 16]
	# $46.0 @s32 = add @s32 $44.0, $45.0
	add eax, ecx
	# $47.0 @s32 = $16.0
	mov ecx, DWORD PTR [rbp - 20]
	# $48.0 @s32 = add @s32 $46.0, $47.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $49.0 @s32 = $20.0
	mov eax, r15d
	# $50.0 @s32 = add @s32 $48.0, $49.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $51.0 @s32 = $24.0
	mov ecx, r13d
	# $52.0 @s32 = add @s32 $50.0, $51.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $53.0 @s32 = $28.0
	mov eax, ebx
	# $54.0 @s32 = add @s32 $52.0, $53.0
	add ecx, eax
	# $55.0 @s32 = $02.0
	mov eax, DWORD PTR [rbp - 4]
	# $56.0 @s32 = add @s32 $54.0, $55.0
	add ecx, eax
	# $57.0 @s32 = $03.0
	mov eax, DWORD PTR [rbp - 8]
	# $58.0 @s32 = add @s32 $56.0, $57.0
	mov r10d, ecx
	add r10d, eax
	mov ebx, r10d
	# $59.0 @s32 = $03.0
	mov eax, DWORD PTR [rbp - 8]
	# arg @s32 $59.0
	# $61.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $62.0 @s32 = add @s32 $58.0, $61.0
	.loc 1 49 0
	add ebx, eax
	# $63.0 @s32 = $02.0
	mov eax, DWORD PTR [rbp - 4]
	# arg @s32 $63.0
	# $65.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $66.0 @s32 = sub @s32 $62.0, $65.0
	.loc 1 49 0
	mov r10d, ebx
	sub r10d, eax
	mov eax, r10d
	# $01.0 @s32 = $66.0
	# $67.0 @s32 = $01.0
	# ret $67.0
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
	enter 24, 0
	push rbx
	push r12
	push r13
	# $02.0 @s32 = $count.0
	mov ebx, edi
	# $04.0 @s32 = 0
	.loc 1 52 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov ecx, 0
	# $06.0 @s32 = 0
	.loc 1 53 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov r12d, eax
	# $03.1 @s32 = $03.0
	mov r8d, ecx
	# goto L25
	jmp .LL25
.LL25:
	# $07.0 @s32 = $05.1
	.loc 1 54 0
	mov eax, r12d
	# $08.0 @s32 = $02.0
	mov ecx, ebx
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp eax, ecx
	setl al
	# if $09.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $68.0 @s32 = $03.1
	.loc 1 65 0
	mov eax, r8d
	# $01.0 @s32 = $68.0
	# $69.0 @s32 = $01.0
	# ret $69.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL26:
	# $11.0 @s32 = $05.1
	.loc 1 55 0
	mov ecx, r12d
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = add @s32 $11.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $10.0 @s32 = $13.0
	mov ecx, eax
	# $15.0 @s32 = $05.1
	.loc 1 56 0
	mov edx, r12d
	# $16.0 @s32 = 2
	mov eax, 2
	# $17.0 @s32 = add @s32 $15.0, 2
	mov r10d, edx
	add r10d, 2
	mov eax, r10d
	# $14.0 @s32 = $17.0
	mov r9d, eax
	# $19.0 @s32 = $05.1
	.loc 1 57 0
	mov edx, r12d
	# $20.0 @s32 = 3
	mov eax, 3
	# $21.0 @s32 = add @s32 $19.0, 3
	mov r10d, edx
	add r10d, 3
	mov eax, r10d
	# $18.0 @s32 = $21.0
	mov DWORD PTR [rbp - 4], eax
	# $23.0 @s32 = $05.1
	.loc 1 58 0
	mov edx, r12d
	# $24.0 @s32 = 4
	mov eax, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, edx
	add r10d, 4
	mov eax, r10d
	# $22.0 @s32 = $25.0
	mov DWORD PTR [rbp - 8], eax
	# $27.0 @s32 = $05.1
	.loc 1 59 0
	mov edx, r12d
	# $28.0 @s32 = 5
	mov eax, 5
	# $29.0 @s32 = add @s32 $27.0, 5
	mov r10d, edx
	add r10d, 5
	mov eax, r10d
	# $26.0 @s32 = $29.0
	mov DWORD PTR [rbp - 12], eax
	# $31.0 @s32 = $05.1
	.loc 1 60 0
	mov eax, r12d
	# $32.0 @s32 = 6
	mov edx, 6
	# $33.0 @s32 = add @s32 $31.0, 6
	add eax, 6
	# $30.0 @s32 = $33.0
	# $35.0 @s32 = $05.1
	.loc 1 61 0
	mov esi, r12d
	# $36.0 @s32 = 7
	mov edx, 7
	# $37.0 @s32 = add @s32 $35.0, 7
	mov r10d, esi
	add r10d, 7
	mov edx, r10d
	# $34.0 @s32 = $37.0
	mov esi, edx
	# $39.0 @s32 = $05.1
	.loc 1 62 0
	mov edi, r12d
	# $40.0 @s32 = 8
	mov edx, 8
	# $41.0 @s32 = add @s32 $39.0, 8
	mov r10d, edi
	add r10d, 8
	mov edx, r10d
	# $38.0 @s32 = $41.0
	# $42.0 @s32 = $03.1
	.loc 1 63 0
	mov edi, r8d
	# $43.0 @s32 = $10.0
	# $44.0 @s32 = add @s32 $42.0, $43.0
	mov r10d, edi
	add r10d, ecx
	mov ecx, r10d
	# $45.0 @s32 = $14.0
	mov edi, r9d
	# $46.0 @s32 = add @s32 $44.0, $45.0
	add ecx, edi
	# $47.0 @s32 = $18.0
	mov edi, DWORD PTR [rbp - 4]
	# $48.0 @s32 = add @s32 $46.0, $47.0
	mov r10d, ecx
	add r10d, edi
	mov edi, r10d
	# $49.0 @s32 = $22.0
	mov ecx, DWORD PTR [rbp - 8]
	# $50.0 @s32 = add @s32 $48.0, $49.0
	mov r10d, edi
	add r10d, ecx
	mov ecx, r10d
	# $51.0 @s32 = $26.0
	mov edi, DWORD PTR [rbp - 12]
	# $52.0 @s32 = add @s32 $50.0, $51.0
	add ecx, edi
	# $53.0 @s32 = $30.0
	# $54.0 @s32 = add @s32 $52.0, $53.0
	add ecx, eax
	# $55.0 @s32 = $34.0
	mov eax, esi
	# $56.0 @s32 = add @s32 $54.0, $55.0
	add ecx, eax
	# $57.0 @s32 = $38.0
	mov eax, edx
	# $58.0 @s32 = add @s32 $56.0, $57.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $59.0 @s32 = $05.1
	mov ecx, r12d
	# $60.0 @s32 = sub @s32 $58.0, $59.0
	mov r10d, eax
	sub r10d, ecx
	mov r13d, r10d
	# $61.0 @s32 = $05.1
	mov eax, r12d
	# arg @s32 $61.0
	# $63.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $64.0 @s32 = add @s32 $60.0, $63.0
	.loc 1 63 0
	mov r10d, r13d
	add r10d, eax
	mov eax, r10d
	# $03.2 @s32 = $64.0
	# $65.0 @s32 = $05.1
	.loc 1 64 0
	mov ecx, r12d
	# $66.0 @s32 = 1
	mov edx, 1
	# $67.0 @s32 = add @s32 $65.0, 1
	add ecx, 1
	# $05.2 @s32 = $67.0
	# $05.1 @s32 = $05.2
	mov r12d, ecx
	# $03.1 @s32 = $03.2
	mov r8d, eax
	# goto L25
	jmp .LL25
.size "arkoi_in_loop", .-"arkoi_in_loop"

.global "arkoi_with_floats"
.type "arkoi_with_floats", @function
"arkoi_with_floats":
	# $02.0 @f64 = $p.0
	movsd QWORD PTR [rsp - 8], xmm0
	# $04.0 @f64 = $02.0
	.loc 1 68 0
	movsd xmm9, QWORD PTR [rsp - 8]
	# $05.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $06.0 @f64 = add @f64 $04.0, 1
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat5]
	movsd xmm8, xmm10
	# $03.0 @f64 = $06.0
	movsd xmm9, xmm8
	# $08.0 @f64 = $02.0
	.loc 1 69 0
	movsd xmm12, QWORD PTR [rsp - 8]
	# $09.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $10.0 @f64 = add @f64 $08.0, 2
	movsd xmm10, xmm12
	addsd xmm10, QWORD PTR [rip + .Lfloat7]
	movsd xmm8, xmm10
	# $07.0 @f64 = $10.0
	movsd xmm14, xmm8
	# $12.0 @f64 = $02.0
	.loc 1 70 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $13.0 @f64 = 3
	movsd xmm12, QWORD PTR [rip + .Lfloat8]
	# $14.0 @f64 = add @f64 $12.0, 3
	addsd xmm8, QWORD PTR [rip + .Lfloat9]
	# $11.0 @f64 = $14.0
	movsd QWORD PTR [rsp - 16], xmm8
	# $16.0 @f64 = $02.0
	.loc 1 71 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $17.0 @f64 = 4
	movsd xmm12, QWORD PTR [rip + .Lfloat10]
	# $18.0 @f64 = add @f64 $16.0, 4
	addsd xmm8, QWORD PTR [rip + .Lfloat11]
	# $15.0 @f64 = $18.0
	movsd QWORD PTR [rsp - 24], xmm8
	# $20.0 @f64 = $02.0
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $21.0 @f64 = 5
	movsd xmm12, QWORD PTR [rip + .Lfloat12]
	# $22.0 @f64 = add @f64 $20.0, 5
	addsd xmm8, QWORD PTR [rip + .Lfloat13]
	# $19.0 @f64 = $22.0
	movsd QWORD PTR [rsp - 32], xmm8
	# $24.0 @f64 = $02.0
	.loc 1 73 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $25.0 @f64 = 6
	movsd xmm12, QWORD PTR [rip + .Lfloat14]
	# $26.0 @f64 = add @f64 $24.0, 6
	addsd xmm8, QWORD PTR [rip + .Lfloat15]
	# $23.0 @f64 = $26.0
	movsd QWORD PTR [rsp - 40], xmm8
	# $28.0 @f64 = $02.0
	.loc 1 74 0
	movsd xmm12, QWORD PTR [rsp - 8]
	# $29.0 @f64 = 7
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $30.0 @f64 = add @f64 $28.0, 7
	movsd xmm10, xmm12
	addsd xmm10, QWORD PTR [rip + .Lfloat17]
	movsd xmm8, xmm10
	# $27.0 @f64 = $30.0
	movsd xmm12, xmm8
	# $32.0 @f64 = $02.0
	.loc 1 75 0
	movsd xmm13, QWORD PTR [rsp - 8]
	# $33.0 @f64 = 8
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# $34.0 @f64 = add @f64 $32.0, 8
	movsd xmm10, xmm13
	addsd xmm10, QWORD PTR [rip + .Lfloat19]
	movsd xmm8, xmm10
	# $31.0 @f64 = $34.0
	movsd xmm13, xmm8
	# $36.0 @f64 = $02.0
	.loc 1 76 0
	movsd xmm15, QWORD PTR [rsp - 8]
	# $37.0 @f64 = 9
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# $38.0 @f64 = add @f64 $36.0, 9
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat21]
	movsd xmm8, xmm10
	# $35.0 @f64 = $38.0
	# $39.0 @f64 = $03.0
	.loc 1 77 0
	# $40.0 @f64 = $07.0
	# $41.0 @f64 = add @f64 $39.0, $40.0
	addsd xmm9, xmm14
	# $42.0 @f64 = $11.0
	movsd xmm14, QWORD PTR [rsp - 16]
	# $43.0 @f64 = add @f64 $41.0, $42.0
	addsd xmm9, xmm14
	# $44.0 @f64 = $15.0
	movsd xmm14, QWORD PTR [rsp - 24]
	# $45.0 @f64 = add @f64 $43.0, $44.0
	addsd xmm9, xmm14
	# $46.0 @f64 = $19.0
	movsd xmm14, QWORD PTR [rsp - 32]
	# $47.0 @f64 = add @f64 $45.0, $46.0
	addsd xmm9, xmm14
	# $48.0 @f64 = $23.0
	movsd xmm14, QWORD PTR [rsp - 40]
	# $49.0 @f64 = add @f64 $47.0, $48.0
	addsd xmm9, xmm14
	# $50.0 @f64 = $27.0
	# $51.0 @f64 = add @f64 $49.0, $50.0
	movsd xmm10, xmm9
	addsd xmm10, xmm12
	movsd xmm12, xmm10
	# $52.0 @f64 = $31.0
	movsd xmm9, xmm13
	# $53.0 @f64 = add @f64 $51.0, $52.0
	movsd xmm10, xmm12
	addsd xmm10, xmm9
	movsd xmm9, xmm10
	# $54.0 @f64 = $35.0
	# $55.0 @f64 = add @f64 $53.0, $54.0
	addsd xmm9, xmm8
	# $56.0 @f64 = $02.0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $57.0 @f64 = add @f64 $55.0, $56.0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $57.0
	# $58.0 @f64 = $01.0
	# ret $58.0
	movsd xmm0, xmm8
	ret
.size "arkoi_with_floats", .-"arkoi_with_floats"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @s32 = $p.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 80 0
	# $01.0 @s32 = $03.0
	# $04.0 @s32 = $01.0
	# ret $04.0
	ret
.size "arkoi_identity", .-"arkoi_identity"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	1
	.Lfloat2: .double	55
	.Lfloat3: .double	55
	.Lfloat4: .double	1
	.Lfloat5: .double	1
	.Lfloat6: .double	2
	.Lfloat7: .double	2
	.Lfloat8: .double	3
	.Lfloat9: .double	3
	.Lfloat10: .double	4
	.Lfloat11: .double	4
	.Lfloat12: .double	5
	.Lfloat13: .double	5
	.Lfloat14: .double	6
	.Lfloat15: .double	6
	.Lfloat16: .double	7
	.Lfloat17: .double	7
	.Lfloat18: .double	8
	.Lfloat19: .double	8
	.Lfloat20: .double	9
	.Lfloat21: .double	9
