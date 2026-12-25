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
	mov ecx, edi
	# $06.0 @s32 = add @s32 $02.0, 1
	.loc 1 16 0
	mov r10d, ecx
	add r10d, 1
	mov edx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $11.0 @s32 = add @s32 $02.0, 2
	.loc 1 17 0
	mov r10d, ecx
	add r10d, 2
	mov DWORD PTR [rsp - 4], r10d
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# $16.0 @s32 = add @s32 $02.0, 3
	.loc 1 18 0
	mov r10d, ecx
	add r10d, 3
	mov DWORD PTR [rsp - 8], r10d
	# $17.0 @bool = status overflow $16.0
	seto al
	# if $17.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# $21.0 @s32 = add @s32 $02.0, 4
	.loc 1 19 0
	mov r10d, ecx
	add r10d, 4
	mov esi, r10d
	# $22.0 @bool = status overflow $21.0
	seto al
	# if $22.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# $26.0 @s32 = add @s32 $02.0, 5
	.loc 1 20 0
	mov r10d, ecx
	add r10d, 5
	mov DWORD PTR [rsp - 12], r10d
	# $27.0 @bool = status overflow $26.0
	seto al
	# if $27.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# $31.0 @s32 = add @s32 $02.0, 6
	.loc 1 21 0
	mov r10d, ecx
	add r10d, 6
	mov DWORD PTR [rsp - 16], r10d
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $36.0 @s32 = add @s32 $02.0, 7
	.loc 1 22 0
	mov r10d, ecx
	add r10d, 7
	mov eax, r10d
	# $37.0 @bool = status overflow $36.0
	seto dil
	# if $37.0 then L31 else L32
	test dil, dil
	jnz .LL31
	jmp .LL32
.LL32:
	# $41.0 @s32 = add @s32 $02.0, 8
	.loc 1 23 0
	mov r10d, ecx
	add r10d, 8
	mov r8d, r10d
	# $42.0 @bool = status overflow $41.0
	seto dil
	# if $42.0 then L33 else L34
	test dil, dil
	jnz .LL33
	jmp .LL34
.LL34:
	# $46.0 @s32 = add @s32 $02.0, 9
	.loc 1 24 0
	mov r10d, ecx
	add r10d, 9
	mov edi, r10d
	# $47.0 @bool = status overflow $46.0
	seto r9b
	# if $47.0 then L35 else L36
	test r9b, r9b
	jnz .LL35
	jmp .LL36
.LL36:
	# $50.0 @s32 = add @s32 $06.0, $11.0
	.loc 1 25 0
	mov r10d, edx
	add r10d, DWORD PTR [rsp - 4]
	mov r9d, r10d
	# $51.0 @bool = status overflow $50.0
	seto dl
	# if $51.0 then L37 else L38
	test dl, dl
	jnz .LL37
	jmp .LL38
.LL38:
	# $53.0 @s32 = add @s32 $50.0, $16.0
	.loc 1 25 0
	mov r10d, r9d
	add r10d, DWORD PTR [rsp - 8]
	mov edx, r10d
	# $54.0 @bool = status overflow $53.0
	seto r9b
	# if $54.0 then L39 else L40
	test r9b, r9b
	jnz .LL39
	jmp .LL40
.LL40:
	# $56.0 @s32 = add @s32 $53.0, $21.0
	.loc 1 25 0
	add edx, esi
	# $57.0 @bool = status overflow $56.0
	seto sil
	# if $57.0 then L41 else L42
	test sil, sil
	jnz .LL41
	jmp .LL42
.LL42:
	# $59.0 @s32 = add @s32 $56.0, $26.0
	.loc 1 25 0
	mov r10d, edx
	add r10d, DWORD PTR [rsp - 12]
	mov esi, r10d
	# $60.0 @bool = status overflow $59.0
	seto dl
	# if $60.0 then L43 else L44
	test dl, dl
	jnz .LL43
	jmp .LL44
.LL44:
	# $62.0 @s32 = add @s32 $59.0, $31.0
	.loc 1 25 0
	add esi, DWORD PTR [rsp - 16]
	# $63.0 @bool = status overflow $62.0
	seto dl
	# if $63.0 then L45 else L46
	test dl, dl
	jnz .LL45
	jmp .LL46
.LL46:
	# $65.0 @s32 = add @s32 $62.0, $36.0
	.loc 1 25 0
	mov r10d, esi
	add r10d, eax
	mov eax, r10d
	# $66.0 @bool = status overflow $65.0
	seto dl
	# if $66.0 then L47 else L48
	test dl, dl
	jnz .LL47
	jmp .LL48
.LL48:
	# $68.0 @s32 = add @s32 $65.0, $41.0
	.loc 1 25 0
	add eax, r8d
	# $69.0 @bool = status overflow $68.0
	seto dl
	# if $69.0 then L49 else L50
	test dl, dl
	jnz .LL49
	jmp .LL50
.LL50:
	# $71.0 @s32 = add @s32 $68.0, $46.0
	.loc 1 25 0
	mov r10d, eax
	add r10d, edi
	mov edx, r10d
	# $72.0 @bool = status overflow $71.0
	seto al
	# if $72.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# $74.0 @s32 = add @s32 $71.0, $02.0
	.loc 1 25 0
	mov r10d, edx
	add r10d, ecx
	mov eax, r10d
	# $75.0 @bool = status overflow $74.0
	seto cl
	# if $75.0 then L53 else L54
	test cl, cl
	jnz .LL53
	jmp .LL54
.LL54:
	# ret $74.0
	ret
.LL53:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL51:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL49:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL47:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL45:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL43:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL41:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL39:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 87
	jmp .Lstop
.LL35:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 87
	jmp .Lstop
.LL33:
	# stop "The sum doesn't fit into @s32"
	.loc 1 23 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL31:
	# stop "The sum doesn't fit into @s32"
	.loc 1 22 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 87
	jmp .Lstop
.LL29:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 87
	jmp .Lstop
.LL27:
	# stop "The sum doesn't fit into @s32"
	.loc 1 20 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 87
	jmp .Lstop
.LL25:
	# stop "The sum doesn't fit into @s32"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 87
	jmp .Lstop
.LL23:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 87
	jmp .Lstop
.LL21:
	# stop "The sum doesn't fit into @s32"
	.loc 1 17 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 87
	jmp .Lstop
.LL19:
	# stop "The sum doesn't fit into @s32"
	.loc 1 16 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 87
	jmp .Lstop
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
	# $11.0 @bool = status overflow $10.0
	seto cl
	# if $11.0 then L57 else L58
	test cl, cl
	jnz .LL57
	jmp .LL58
.LL58:
	# arg @s32 $10.0
	# $13.0 @s32 = call[arkoi] identity, 1
	.loc 1 30 0
	mov edi, eax
	call "arkoi_identity"
	mov r15d, eax
	# $17.0 @s32 = add @s32 $02.0, 2
	.loc 1 31 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 2
	mov ecx, r10d
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# arg @s32 $17.0
	# $20.0 @s32 = call[arkoi] identity, 1
	.loc 1 31 0
	mov edi, ecx
	call "arkoi_identity"
	mov DWORD PTR [rbp - 12], eax
	# $24.0 @s32 = add @s32 $02.0, 3
	.loc 1 32 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 3
	mov eax, r10d
	# $25.0 @bool = status overflow $24.0
	seto cl
	# if $25.0 then L61 else L62
	test cl, cl
	jnz .LL61
	jmp .LL62
.LL62:
	# arg @s32 $24.0
	# $27.0 @s32 = call[arkoi] identity, 1
	.loc 1 32 0
	mov edi, eax
	call "arkoi_identity"
	mov DWORD PTR [rbp - 16], eax
	# $31.0 @s32 = add @s32 $02.0, 4
	.loc 1 33 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 4
	mov ecx, r10d
	# $32.0 @bool = status overflow $31.0
	seto al
	# if $32.0 then L63 else L64
	test al, al
	jnz .LL63
	jmp .LL64
.LL64:
	# arg @s32 $31.0
	# $34.0 @s32 = call[arkoi] identity, 1
	.loc 1 33 0
	mov edi, ecx
	call "arkoi_identity"
	mov ebx, eax
	# $38.0 @s32 = add @s32 $02.0, 5
	.loc 1 34 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 5
	mov eax, r10d
	# $39.0 @bool = status overflow $38.0
	seto cl
	# if $39.0 then L65 else L66
	test cl, cl
	jnz .LL65
	jmp .LL66
.LL66:
	# arg @s32 $38.0
	# $41.0 @s32 = call[arkoi] identity, 1
	.loc 1 34 0
	mov edi, eax
	call "arkoi_identity"
	mov r12d, eax
	# $45.0 @s32 = add @s32 $02.0, 6
	.loc 1 35 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 6
	mov ecx, r10d
	# $46.0 @bool = status overflow $45.0
	seto al
	# if $46.0 then L67 else L68
	test al, al
	jnz .LL67
	jmp .LL68
.LL68:
	# arg @s32 $45.0
	# $48.0 @s32 = call[arkoi] identity, 1
	.loc 1 35 0
	mov edi, ecx
	call "arkoi_identity"
	mov r13d, eax
	# $52.0 @s32 = add @s32 $02.0, 7
	.loc 1 36 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 7
	mov ecx, r10d
	# $53.0 @bool = status overflow $52.0
	seto al
	# if $53.0 then L69 else L70
	test al, al
	jnz .LL69
	jmp .LL70
.LL70:
	# arg @s32 $52.0
	# $55.0 @s32 = call[arkoi] identity, 1
	.loc 1 36 0
	mov edi, ecx
	call "arkoi_identity"
	mov r14d, eax
	# $59.0 @s32 = add @s32 $02.0, 8
	.loc 1 37 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 8
	mov eax, r10d
	# $60.0 @bool = status overflow $59.0
	seto cl
	# if $60.0 then L71 else L72
	test cl, cl
	jnz .LL71
	jmp .LL72
.LL72:
	# arg @s32 $59.0
	# $62.0 @s32 = call[arkoi] identity, 1
	.loc 1 37 0
	mov edi, eax
	call "arkoi_identity"
	mov ecx, eax
	# $65.0 @s32 = add @s32 $06.0, $13.0
	.loc 1 38 0
	mov r10d, DWORD PTR [rbp - 8]
	add r10d, r15d
	mov edx, r10d
	# $66.0 @bool = status overflow $65.0
	seto al
	# if $66.0 then L73 else L74
	test al, al
	jnz .LL73
	jmp .LL74
.LL74:
	# $68.0 @s32 = add @s32 $65.0, $20.0
	.loc 1 38 0
	mov r10d, edx
	add r10d, DWORD PTR [rbp - 12]
	mov eax, r10d
	# $69.0 @bool = status overflow $68.0
	seto dl
	# if $69.0 then L75 else L76
	test dl, dl
	jnz .LL75
	jmp .LL76
.LL76:
	# $71.0 @s32 = add @s32 $68.0, $27.0
	.loc 1 38 0
	add eax, DWORD PTR [rbp - 16]
	# $72.0 @bool = status overflow $71.0
	seto dl
	# if $72.0 then L77 else L78
	test dl, dl
	jnz .LL77
	jmp .LL78
.LL78:
	# $74.0 @s32 = add @s32 $71.0, $34.0
	.loc 1 38 0
	add eax, ebx
	# $75.0 @bool = status overflow $74.0
	seto dl
	# if $75.0 then L79 else L80
	test dl, dl
	jnz .LL79
	jmp .LL80
.LL80:
	# $77.0 @s32 = add @s32 $74.0, $41.0
	.loc 1 38 0
	mov r10d, eax
	add r10d, r12d
	mov edx, r10d
	# $78.0 @bool = status overflow $77.0
	seto al
	# if $78.0 then L81 else L82
	test al, al
	jnz .LL81
	jmp .LL82
.LL82:
	# $80.0 @s32 = add @s32 $77.0, $48.0
	.loc 1 38 0
	mov r10d, edx
	add r10d, r13d
	mov eax, r10d
	# $81.0 @bool = status overflow $80.0
	seto dl
	# if $81.0 then L83 else L84
	test dl, dl
	jnz .LL83
	jmp .LL84
.LL84:
	# $83.0 @s32 = add @s32 $80.0, $55.0
	.loc 1 38 0
	mov r10d, eax
	add r10d, r14d
	mov edx, r10d
	# $84.0 @bool = status overflow $83.0
	seto al
	# if $84.0 then L85 else L86
	test al, al
	jnz .LL85
	jmp .LL86
.LL86:
	# $86.0 @s32 = add @s32 $83.0, $62.0
	.loc 1 38 0
	mov r10d, edx
	add r10d, ecx
	mov ecx, r10d
	# $87.0 @bool = status overflow $86.0
	seto al
	# if $87.0 then L87 else L88
	test al, al
	jnz .LL87
	jmp .LL88
.LL88:
	# ret $86.0
	mov eax, ecx
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL87:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL85:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL83:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL81:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL79:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL77:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL75:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL73:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL71:
	# stop "The sum doesn't fit into @s32"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 87
	jmp .Lstop
.LL69:
	# stop "The sum doesn't fit into @s32"
	.loc 1 36 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL67:
	# stop "The sum doesn't fit into @s32"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 87
	jmp .Lstop
.LL65:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 87
	jmp .Lstop
.LL63:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 87
	jmp .Lstop
.LL61:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 87
	jmp .Lstop
.LL59:
	# stop "The sum doesn't fit into @s32"
	.loc 1 31 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 87
	jmp .Lstop
.LL57:
	# stop "The sum doesn't fit into @s32"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 87
	jmp .Lstop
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
	# $07.0 @s32 = add @s32 $02.0, 1
	.loc 1 41 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 1
	mov r12d, r10d
	# $08.0 @bool = status overflow $07.0
	seto al
	# if $08.0 then L91 else L92
	test al, al
	jnz .LL91
	jmp .LL92
.LL92:
	# $12.0 @s32 = add @s32 $02.0, 2
	.loc 1 42 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 2
	mov DWORD PTR [rbp - 12], r10d
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L93 else L94
	test al, al
	jnz .LL93
	jmp .LL94
.LL94:
	# $17.0 @s32 = add @s32 $02.0, 3
	.loc 1 43 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 3
	mov r13d, r10d
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L95 else L96
	test al, al
	jnz .LL95
	jmp .LL96
.LL96:
	# $22.0 @s32 = add @s32 $02.0, 4
	.loc 1 44 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 4
	mov r15d, r10d
	# $23.0 @bool = status overflow $22.0
	seto al
	# if $23.0 then L97 else L98
	test al, al
	jnz .LL97
	jmp .LL98
.LL98:
	# $27.0 @s32 = add @s32 $02.0, 5
	.loc 1 45 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 5
	mov ebx, r10d
	# $28.0 @bool = status overflow $27.0
	seto al
	# if $28.0 then L99 else L100
	test al, al
	jnz .LL99
	jmp .LL100
.LL100:
	# $32.0 @s32 = add @s32 $02.0, 6
	.loc 1 46 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 6
	mov DWORD PTR [rbp - 16], r10d
	# $33.0 @bool = status overflow $32.0
	seto al
	# if $33.0 then L101 else L102
	test al, al
	jnz .LL101
	jmp .LL102
.LL102:
	# $37.0 @s32 = add @s32 $02.0, 7
	.loc 1 47 0
	mov r10d, DWORD PTR [rbp - 4]
	add r10d, 7
	mov DWORD PTR [rbp - 20], r10d
	# $38.0 @bool = status overflow $37.0
	seto al
	# if $38.0 then L103 else L104
	test al, al
	jnz .LL103
	jmp .LL104
.LL104:
	# arg @s32 $03.0
	# $42.0 @s32 = call[arkoi] identity, 1
	.loc 1 48 0
	mov edi, DWORD PTR [rbp - 8]
	call "arkoi_identity"
	mov r14d, eax
	# arg @s32 $07.0
	# $45.0 @s32 = call[arkoi] identity, 1
	.loc 1 48 0
	mov edi, r12d
	call "arkoi_identity"
	# $46.0 @s32 = add @s32 $42.0, $45.0
	.loc 1 48 0
	mov r10d, r14d
	add r10d, eax
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	seto cl
	# if $47.0 then L105 else L106
	test cl, cl
	jnz .LL105
	jmp .LL106
.LL106:
	# $50.0 @s32 = add @s32 $46.0, $07.0
	.loc 1 49 0
	add eax, r12d
	# $51.0 @bool = status overflow $50.0
	seto cl
	# if $51.0 then L107 else L108
	test cl, cl
	jnz .LL107
	jmp .LL108
.LL108:
	# $53.0 @s32 = add @s32 $50.0, $12.0
	.loc 1 49 0
	add eax, DWORD PTR [rbp - 12]
	# $54.0 @bool = status overflow $53.0
	seto cl
	# if $54.0 then L109 else L110
	test cl, cl
	jnz .LL109
	jmp .LL110
.LL110:
	# $56.0 @s32 = add @s32 $53.0, $17.0
	.loc 1 49 0
	mov r10d, eax
	add r10d, r13d
	mov ecx, r10d
	# $57.0 @bool = status overflow $56.0
	seto al
	# if $57.0 then L111 else L112
	test al, al
	jnz .LL111
	jmp .LL112
.LL112:
	# $59.0 @s32 = add @s32 $56.0, $22.0
	.loc 1 49 0
	mov r10d, ecx
	add r10d, r15d
	mov eax, r10d
	# $60.0 @bool = status overflow $59.0
	seto cl
	# if $60.0 then L113 else L114
	test cl, cl
	jnz .LL113
	jmp .LL114
.LL114:
	# $62.0 @s32 = add @s32 $59.0, $27.0
	.loc 1 49 0
	add eax, ebx
	# $63.0 @bool = status overflow $62.0
	seto cl
	# if $63.0 then L115 else L116
	test cl, cl
	jnz .LL115
	jmp .LL116
.LL116:
	# $65.0 @s32 = add @s32 $62.0, $32.0
	.loc 1 49 0
	add eax, DWORD PTR [rbp - 16]
	# $66.0 @bool = status overflow $65.0
	seto cl
	# if $66.0 then L117 else L118
	test cl, cl
	jnz .LL117
	jmp .LL118
.LL118:
	# $68.0 @s32 = add @s32 $65.0, $37.0
	.loc 1 49 0
	mov r10d, eax
	add r10d, DWORD PTR [rbp - 20]
	mov ecx, r10d
	# $69.0 @bool = status overflow $68.0
	seto al
	# if $69.0 then L119 else L120
	test al, al
	jnz .LL119
	jmp .LL120
.LL120:
	# $71.0 @s32 = add @s32 $68.0, $02.0
	.loc 1 49 0
	mov r10d, ecx
	add r10d, DWORD PTR [rbp - 4]
	mov eax, r10d
	# $72.0 @bool = status overflow $71.0
	seto cl
	# if $72.0 then L121 else L122
	test cl, cl
	jnz .LL121
	jmp .LL122
.LL122:
	# $74.0 @s32 = add @s32 $71.0, $03.0
	.loc 1 49 0
	mov r10d, eax
	add r10d, DWORD PTR [rbp - 8]
	mov ebx, r10d
	# $75.0 @bool = status overflow $74.0
	seto al
	# if $75.0 then L123 else L124
	test al, al
	jnz .LL123
	jmp .LL124
.LL124:
	# arg @s32 $03.0
	# $78.0 @s32 = call[arkoi] identity, 1
	.loc 1 49 0
	mov edi, DWORD PTR [rbp - 8]
	call "arkoi_identity"
	# $79.0 @s32 = add @s32 $74.0, $78.0
	.loc 1 49 0
	add ebx, eax
	# $80.0 @bool = status overflow $79.0
	seto al
	# if $80.0 then L125 else L126
	test al, al
	jnz .LL125
	jmp .LL126
.LL126:
	# arg @s32 $02.0
	# $83.0 @s32 = call[arkoi] identity, 1
	.loc 1 49 0
	mov edi, DWORD PTR [rbp - 4]
	call "arkoi_identity"
	# $84.0 @s32 = sub @s32 $79.0, $83.0
	.loc 1 49 0
	mov r10d, ebx
	sub r10d, eax
	mov eax, r10d
	# $85.0 @bool = status overflow $84.0
	seto cl
	# if $85.0 then L127 else L128
	test cl, cl
	jnz .LL127
	jmp .LL128
.LL128:
	# ret $84.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL127:
	# stop "The difference doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 94
	jmp .Lstop
.LL125:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL123:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL121:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL119:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL117:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL115:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL113:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL111:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL109:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL107:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 87
	jmp .Lstop
.LL105:
	# stop "The sum doesn't fit into @s32"
	.loc 1 48 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 87
	jmp .Lstop
.LL103:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 46 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 87
	jmp .Lstop
.LL99:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 87
	jmp .Lstop
.LL97:
	# stop "The sum doesn't fit into @s32"
	.loc 1 44 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 87
	jmp .Lstop
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext28]
	mov rdx, 87
	jmp .Lstop
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 42 0
	lea rsi, QWORD PTR [rip + .Ltext29]
	mov rdx, 87
	jmp .Lstop
.LL91:
	# stop "The sum doesn't fit into @s32"
	.loc 1 41 0
	lea rsi, QWORD PTR [rip + .Ltext30]
	mov rdx, 87
	jmp .Lstop
.size "arkoi_across_calls", .-"arkoi_across_calls"

.global "arkoi_in_loop"
.type "arkoi_in_loop", @function
"arkoi_in_loop":
	enter 24, 0
	push rbx
	push r12
	push r13
	# $02.0 @s32 = $count.0
	mov r12d, edi
	# $03.0 @s32 = 0
	.loc 1 52 0
	mov ecx, 0
	# $05.0 @s32 = 0
	.loc 1 53 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov ebx, eax
	# $03.1 @s32 = $03.0
	mov r8d, ecx
	# goto L131
	jmp .LL131
.LL131:
	# $09.0 @bool = lth @s32 $05.1, $02.0
	.loc 1 54 0
	cmp ebx, r12d
	setl al
	# if $09.0 then L132 else L133
	test al, al
	jnz .LL132
	jmp .LL133
.LL133:
	# ret $03.1
	mov eax, r8d
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL132:
	# $13.0 @s32 = add @s32 $05.1, 1
	.loc 1 55 0
	mov r10d, ebx
	add r10d, 1
	mov edx, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L134 else L135
	test al, al
	jnz .LL134
	jmp .LL135
.LL135:
	# $18.0 @s32 = add @s32 $05.1, 2
	.loc 1 56 0
	mov r10d, ebx
	add r10d, 2
	mov edi, r10d
	# $19.0 @bool = status overflow $18.0
	seto al
	# if $19.0 then L136 else L137
	test al, al
	jnz .LL136
	jmp .LL137
.LL137:
	# $23.0 @s32 = add @s32 $05.1, 3
	.loc 1 57 0
	mov r10d, ebx
	add r10d, 3
	mov ecx, r10d
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L138 else L139
	test al, al
	jnz .LL138
	jmp .LL139
.LL139:
	# $28.0 @s32 = add @s32 $05.1, 4
	.loc 1 58 0
	mov r10d, ebx
	add r10d, 4
	mov DWORD PTR [rbp - 4], r10d
	# $29.0 @bool = status overflow $28.0
	seto al
	# if $29.0 then L140 else L141
	test al, al
	jnz .LL140
	jmp .LL141
.LL141:
	# $33.0 @s32 = add @s32 $05.1, 5
	.loc 1 59 0
	mov r10d, ebx
	add r10d, 5
	mov DWORD PTR [rbp - 8], r10d
	# $34.0 @bool = status overflow $33.0
	seto al
	# if $34.0 then L142 else L143
	test al, al
	jnz .LL142
	jmp .LL143
.LL143:
	# $38.0 @s32 = add @s32 $05.1, 6
	.loc 1 60 0
	mov r10d, ebx
	add r10d, 6
	mov DWORD PTR [rbp - 12], r10d
	# $39.0 @bool = status overflow $38.0
	seto al
	# if $39.0 then L144 else L145
	test al, al
	jnz .LL144
	jmp .LL145
.LL145:
	# $43.0 @s32 = add @s32 $05.1, 7
	.loc 1 61 0
	mov r10d, ebx
	add r10d, 7
	mov r9d, r10d
	# $44.0 @bool = status overflow $43.0
	seto al
	# if $44.0 then L146 else L147
	test al, al
	jnz .LL146
	jmp .LL147
.LL147:
	# $48.0 @s32 = add @s32 $05.1, 8
	.loc 1 62 0
	mov r10d, ebx
	add r10d, 8
	mov esi, r10d
	# $49.0 @bool = status overflow $48.0
	seto al
	# if $49.0 then L148 else L149
	test al, al
	jnz .LL148
	jmp .LL149
.LL149:
	# $52.0 @s32 = add @s32 $03.1, $13.0
	.loc 1 63 0
	mov r10d, r8d
	add r10d, edx
	mov edx, r10d
	# $53.0 @bool = status overflow $52.0
	seto al
	# if $53.0 then L150 else L151
	test al, al
	jnz .LL150
	jmp .LL151
.LL151:
	# $55.0 @s32 = add @s32 $52.0, $18.0
	.loc 1 63 0
	add edx, edi
	# $56.0 @bool = status overflow $55.0
	seto al
	# if $56.0 then L152 else L153
	test al, al
	jnz .LL152
	jmp .LL153
.LL153:
	# $58.0 @s32 = add @s32 $55.0, $23.0
	.loc 1 63 0
	mov r10d, edx
	add r10d, ecx
	mov eax, r10d
	# $59.0 @bool = status overflow $58.0
	seto cl
	# if $59.0 then L154 else L155
	test cl, cl
	jnz .LL154
	jmp .LL155
.LL155:
	# $61.0 @s32 = add @s32 $58.0, $28.0
	.loc 1 63 0
	add eax, DWORD PTR [rbp - 4]
	# $62.0 @bool = status overflow $61.0
	seto cl
	# if $62.0 then L156 else L157
	test cl, cl
	jnz .LL156
	jmp .LL157
.LL157:
	# $64.0 @s32 = add @s32 $61.0, $33.0
	.loc 1 63 0
	add eax, DWORD PTR [rbp - 8]
	# $65.0 @bool = status overflow $64.0
	seto cl
	# if $65.0 then L158 else L159
	test cl, cl
	jnz .LL158
	jmp .LL159
.LL159:
	# $67.0 @s32 = add @s32 $64.0, $38.0
	.loc 1 63 0
	add eax, DWORD PTR [rbp - 12]
	# $68.0 @bool = status overflow $67.0
	seto cl
	# if $68.0 then L160 else L161
	test cl, cl
	jnz .LL160
	jmp .LL161
.LL161:
	# $70.0 @s32 = add @s32 $67.0, $43.0
	.loc 1 63 0
	add eax, r9d
	# $71.0 @bool = status overflow $70.0
	seto cl
	# if $71.0 then L162 else L163
	test cl, cl
	jnz .LL162
	jmp .LL163
.LL163:
	# $73.0 @s32 = add @s32 $70.0, $48.0
	.loc 1 63 0
	mov r10d, eax
	add r10d, esi
	mov ecx, r10d
	# $74.0 @bool = status overflow $73.0
	seto al
	# if $74.0 then L164 else L165
	test al, al
	jnz .LL164
	jmp .LL165
.LL165:
	# $76.0 @s32 = sub @s32 $73.0, $05.1
	.loc 1 63 0
	mov r10d, ecx
	sub r10d, ebx
	mov r13d, r10d
	# $77.0 @bool = status overflow $76.0
	seto al
	# if $77.0 then L166 else L167
	test al, al
	jnz .LL166
	jmp .LL167
.LL167:
	# arg @s32 $05.1
	# $80.0 @s32 = call[arkoi] identity, 1
	.loc 1 63 0
	mov edi, ebx
	call "arkoi_identity"
	# $81.0 @s32 = add @s32 $76.0, $80.0
	.loc 1 63 0
	mov r10d, r13d
	add r10d, eax
	mov ecx, r10d
	# $82.0 @bool = status overflow $81.0
	seto al
	# if $82.0 then L168 else L169
	test al, al
	jnz .LL168
	jmp .LL169
.LL169:
	# $03.2 @s32 = $81.0
	.loc 1 63 0
	# $85.0 @s32 = add @s32 $05.1, 1
	.loc 1 64 0
	mov r10d, ebx
	add r10d, 1
	mov eax, r10d
	# $86.0 @bool = status overflow $85.0
	seto dl
	# if $86.0 then L170 else L171
	test dl, dl
	jnz .LL170
	jmp .LL171
.LL171:
	# $05.2 @s32 = $85.0
	.loc 1 64 0
	# $05.1 @s32 = $05.2
	mov ebx, eax
	# $03.1 @s32 = $03.2
	mov r8d, ecx
	# goto L131
	jmp .LL131
.LL170:
	# stop "The sum doesn't fit into @s32"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext31]
	mov rdx, 87
	jmp .Lstop
.LL168:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL166:
	# stop "The difference doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext33]
	mov rdx, 94
	jmp .Lstop
.LL164:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL162:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL160:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL158:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL156:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL154:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL152:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL150:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 87
	jmp .Lstop
.LL148:
	# stop "The sum doesn't fit into @s32"
	.loc 1 62 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL146:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext35]
	mov rdx, 87
	jmp .Lstop
.LL144:
	# stop "The sum doesn't fit into @s32"
	.loc 1 60 0
	lea rsi, QWORD PTR [rip + .Ltext36]
	mov rdx, 87
	jmp .Lstop
.LL142:
	# stop "The sum doesn't fit into @s32"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext37]
	mov rdx, 87
	jmp .Lstop
.LL140:
	# stop "The sum doesn't fit into @s32"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext38]
	mov rdx, 87
	jmp .Lstop
.LL138:
	# stop "The sum doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext39]
	mov rdx, 87
	jmp .Lstop
.LL136:
	# stop "The sum doesn't fit into @s32"
	.loc 1 56 0
	lea rsi, QWORD PTR [rip + .Ltext40]
	mov rdx, 87
	jmp .Lstop
.LL134:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext41]
	mov rdx, 87
	jmp .Lstop
.size "arkoi_in_loop", .-"arkoi_in_loop"

.global "arkoi_with_floats"
.type "arkoi_with_floats", @function
"arkoi_with_floats":
	# $02.0 @f64 = $p.0
	movsd xmm15, xmm0
	# $06.0 @f64 = add @f64 $02.0, 1
	.loc 1 68 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat42]
	movsd xmm14, xmm10
	# $10.0 @f64 = add @f64 $02.0, 2
	.loc 1 69 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat43]
	movsd QWORD PTR [rsp - 8], xmm10
	# $14.0 @f64 = add @f64 $02.0, 3
	.loc 1 70 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat44]
	movsd QWORD PTR [rsp - 16], xmm10
	# $18.0 @f64 = add @f64 $02.0, 4
	.loc 1 71 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat45]
	movsd xmm8, xmm10
	# $22.0 @f64 = add @f64 $02.0, 5
	.loc 1 72 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat46]
	movsd xmm13, xmm10
	# $26.0 @f64 = add @f64 $02.0, 6
	.loc 1 73 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat47]
	movsd QWORD PTR [rsp - 24], xmm10
	# $30.0 @f64 = add @f64 $02.0, 7
	.loc 1 74 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat48]
	movsd xmm12, xmm10
	# $34.0 @f64 = add @f64 $02.0, 8
	.loc 1 75 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat49]
	movsd xmm9, xmm10
	# $38.0 @f64 = add @f64 $02.0, 9
	.loc 1 76 0
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat50]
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

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	55
	.Lfloat42: .double	1
	.Lfloat43: .double	2
	.Lfloat44: .double	3
	.Lfloat45: .double	4
	.Lfloat46: .double	5
	.Lfloat47: .double	6
	.Lfloat48: .double	7
	.Lfloat49: .double	8
	.Lfloat50: .double	9
.section .rodata
	.Ltext2: .string	"arkoi_language/e2e/programs/register_pressure.ark:25:12: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/register_pressure.ark:24:14: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/register_pressure.ark:23:14: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/register_pressure.ark:22:14: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/register_pressure.ark:21:14: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/register_pressure.ark:20:14: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/register_pressure.ark:19:14: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/register_pressure.ark:18:14: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/register_pressure.ark:17:14: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/register_pressure.ark:16:14: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/register_pressure.ark:38:12: The sum doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/register_pressure.ark:37:23: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/register_pressure.ark:36:23: The sum doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/register_pressure.ark:35:23: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/register_pressure.ark:34:23: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/register_pressure.ark:33:23: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/register_pressure.ark:32:23: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/register_pressure.ark:31:23: The sum doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/register_pressure.ark:30:23: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/register_pressure.ark:49:12: The difference doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/register_pressure.ark:49:12: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/register_pressure.ark:48:19: The sum doesn't fit into @s32\012"
	.Ltext24: .string	"arkoi_language/e2e/programs/register_pressure.ark:47:14: The sum doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/register_pressure.ark:46:14: The sum doesn't fit into @s32\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/register_pressure.ark:45:14: The sum doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/register_pressure.ark:44:14: The sum doesn't fit into @s32\012"
	.Ltext28: .string	"arkoi_language/e2e/programs/register_pressure.ark:43:14: The sum doesn't fit into @s32\012"
	.Ltext29: .string	"arkoi_language/e2e/programs/register_pressure.ark:42:14: The sum doesn't fit into @s32\012"
	.Ltext30: .string	"arkoi_language/e2e/programs/register_pressure.ark:41:14: The sum doesn't fit into @s32\012"
	.Ltext31: .string	"arkoi_language/e2e/programs/register_pressure.ark:64:17: The sum doesn't fit into @s32\012"
	.Ltext32: .string	"arkoi_language/e2e/programs/register_pressure.ark:63:18: The sum doesn't fit into @s32\012"
	.Ltext33: .string	"arkoi_language/e2e/programs/register_pressure.ark:63:18: The difference doesn't fit into @s32\012"
	.Ltext34: .string	"arkoi_language/e2e/programs/register_pressure.ark:62:18: The sum doesn't fit into @s32\012"
	.Ltext35: .string	"arkoi_language/e2e/programs/register_pressure.ark:61:18: The sum doesn't fit into @s32\012"
	.Ltext36: .string	"arkoi_language/e2e/programs/register_pressure.ark:60:18: The sum doesn't fit into @s32\012"
	.Ltext37: .string	"arkoi_language/e2e/programs/register_pressure.ark:59:18: The sum doesn't fit into @s32\012"
	.Ltext38: .string	"arkoi_language/e2e/programs/register_pressure.ark:58:18: The sum doesn't fit into @s32\012"
	.Ltext39: .string	"arkoi_language/e2e/programs/register_pressure.ark:57:18: The sum doesn't fit into @s32\012"
	.Ltext40: .string	"arkoi_language/e2e/programs/register_pressure.ark:56:18: The sum doesn't fit into @s32\012"
	.Ltext41: .string	"arkoi_language/e2e/programs/register_pressure.ark:55:18: The sum doesn't fit into @s32\012"
