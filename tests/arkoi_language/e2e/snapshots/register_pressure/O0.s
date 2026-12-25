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
	# $07.0 @bool = status overflow $06.0
	seto cl
	# if $07.0 then L19 else L20
	test cl, cl
	jnz .LL19
	jmp .LL20
.LL20:
	# $03.0 @s32 = $06.0
	.loc 1 16 0
	mov edi, eax
	# $09.0 @s32 = $02.0
	.loc 1 17 0
	mov ecx, DWORD PTR [rsp - 4]
	# $10.0 @s32 = 2
	mov eax, 2
	# $11.0 @s32 = add @s32 $09.0, 2
	add ecx, 2
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# $08.0 @s32 = $11.0
	.loc 1 17 0
	mov DWORD PTR [rsp - 8], ecx
	# $14.0 @s32 = $02.0
	.loc 1 18 0
	mov eax, DWORD PTR [rsp - 4]
	# $15.0 @s32 = 3
	mov ecx, 3
	# $16.0 @s32 = add @s32 $14.0, 3
	add eax, 3
	# $17.0 @bool = status overflow $16.0
	seto cl
	# if $17.0 then L23 else L24
	test cl, cl
	jnz .LL23
	jmp .LL24
.LL24:
	# $13.0 @s32 = $16.0
	.loc 1 18 0
	mov r8d, eax
	# $19.0 @s32 = $02.0
	.loc 1 19 0
	mov ecx, DWORD PTR [rsp - 4]
	# $20.0 @s32 = 4
	mov eax, 4
	# $21.0 @s32 = add @s32 $19.0, 4
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $22.0 @bool = status overflow $21.0
	seto cl
	# if $22.0 then L25 else L26
	test cl, cl
	jnz .LL25
	jmp .LL26
.LL26:
	# $18.0 @s32 = $21.0
	.loc 1 19 0
	mov esi, eax
	# $24.0 @s32 = $02.0
	.loc 1 20 0
	mov ecx, DWORD PTR [rsp - 4]
	# $25.0 @s32 = 5
	mov eax, 5
	# $26.0 @s32 = add @s32 $24.0, 5
	add ecx, 5
	# $27.0 @bool = status overflow $26.0
	seto al
	# if $27.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# $23.0 @s32 = $26.0
	.loc 1 20 0
	mov DWORD PTR [rsp - 12], ecx
	# $29.0 @s32 = $02.0
	.loc 1 21 0
	mov ecx, DWORD PTR [rsp - 4]
	# $30.0 @s32 = 6
	mov eax, 6
	# $31.0 @s32 = add @s32 $29.0, 6
	mov r10d, ecx
	add r10d, 6
	mov eax, r10d
	# $32.0 @bool = status overflow $31.0
	seto cl
	# if $32.0 then L29 else L30
	test cl, cl
	jnz .LL29
	jmp .LL30
.LL30:
	# $28.0 @s32 = $31.0
	.loc 1 21 0
	# $34.0 @s32 = $02.0
	.loc 1 22 0
	mov ecx, DWORD PTR [rsp - 4]
	# $35.0 @s32 = 7
	mov edx, 7
	# $36.0 @s32 = add @s32 $34.0, 7
	add ecx, 7
	# $37.0 @bool = status overflow $36.0
	seto dl
	# if $37.0 then L31 else L32
	test dl, dl
	jnz .LL31
	jmp .LL32
.LL32:
	# $33.0 @s32 = $36.0
	.loc 1 22 0
	mov DWORD PTR [rsp - 16], ecx
	# $39.0 @s32 = $02.0
	.loc 1 23 0
	mov edx, DWORD PTR [rsp - 4]
	# $40.0 @s32 = 8
	mov ecx, 8
	# $41.0 @s32 = add @s32 $39.0, 8
	mov r10d, edx
	add r10d, 8
	mov ecx, r10d
	# $42.0 @bool = status overflow $41.0
	seto dl
	# if $42.0 then L33 else L34
	test dl, dl
	jnz .LL33
	jmp .LL34
.LL34:
	# $38.0 @s32 = $41.0
	.loc 1 23 0
	mov r9d, ecx
	# $44.0 @s32 = $02.0
	.loc 1 24 0
	mov edx, DWORD PTR [rsp - 4]
	# $45.0 @s32 = 9
	mov ecx, 9
	# $46.0 @s32 = add @s32 $44.0, 9
	mov r10d, edx
	add r10d, 9
	mov ecx, r10d
	# $47.0 @bool = status overflow $46.0
	seto dl
	# if $47.0 then L35 else L36
	test dl, dl
	jnz .LL35
	jmp .LL36
.LL36:
	# $43.0 @s32 = $46.0
	.loc 1 24 0
	# $48.0 @s32 = $03.0
	.loc 1 25 0
	mov edx, edi
	# $49.0 @s32 = $08.0
	mov edi, DWORD PTR [rsp - 8]
	# $50.0 @s32 = add @s32 $48.0, $49.0
	mov r10d, edx
	add r10d, edi
	mov edi, r10d
	# $51.0 @bool = status overflow $50.0
	seto dl
	# if $51.0 then L37 else L38
	test dl, dl
	jnz .LL37
	jmp .LL38
.LL38:
	# $52.0 @s32 = $13.0
	.loc 1 25 0
	mov edx, r8d
	# $53.0 @s32 = add @s32 $50.0, $52.0
	mov r10d, edi
	add r10d, edx
	mov edx, r10d
	# $54.0 @bool = status overflow $53.0
	seto dil
	# if $54.0 then L39 else L40
	test dil, dil
	jnz .LL39
	jmp .LL40
.LL40:
	# $55.0 @s32 = $18.0
	.loc 1 25 0
	# $56.0 @s32 = add @s32 $53.0, $55.0
	mov r10d, edx
	add r10d, esi
	mov esi, r10d
	# $57.0 @bool = status overflow $56.0
	seto dl
	# if $57.0 then L41 else L42
	test dl, dl
	jnz .LL41
	jmp .LL42
.LL42:
	# $58.0 @s32 = $23.0
	.loc 1 25 0
	mov edx, DWORD PTR [rsp - 12]
	# $59.0 @s32 = add @s32 $56.0, $58.0
	add esi, edx
	# $60.0 @bool = status overflow $59.0
	seto dl
	# if $60.0 then L43 else L44
	test dl, dl
	jnz .LL43
	jmp .LL44
.LL44:
	# $61.0 @s32 = $28.0
	.loc 1 25 0
	# $62.0 @s32 = add @s32 $59.0, $61.0
	mov r10d, esi
	add r10d, eax
	mov eax, r10d
	# $63.0 @bool = status overflow $62.0
	seto dl
	# if $63.0 then L45 else L46
	test dl, dl
	jnz .LL45
	jmp .LL46
.LL46:
	# $64.0 @s32 = $33.0
	.loc 1 25 0
	mov edx, DWORD PTR [rsp - 16]
	# $65.0 @s32 = add @s32 $62.0, $64.0
	mov r10d, eax
	add r10d, edx
	mov edx, r10d
	# $66.0 @bool = status overflow $65.0
	seto al
	# if $66.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $67.0 @s32 = $38.0
	.loc 1 25 0
	mov eax, r9d
	# $68.0 @s32 = add @s32 $65.0, $67.0
	add edx, eax
	# $69.0 @bool = status overflow $68.0
	seto al
	# if $69.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# $70.0 @s32 = $43.0
	.loc 1 25 0
	mov eax, ecx
	# $71.0 @s32 = add @s32 $68.0, $70.0
	mov r10d, edx
	add r10d, eax
	mov ecx, r10d
	# $72.0 @bool = status overflow $71.0
	seto al
	# if $72.0 then L51 else L52
	test al, al
	jnz .LL51
	jmp .LL52
.LL52:
	# $73.0 @s32 = $02.0
	.loc 1 25 0
	mov eax, DWORD PTR [rsp - 4]
	# $74.0 @s32 = add @s32 $71.0, $73.0
	add ecx, eax
	# $75.0 @bool = status overflow $74.0
	seto al
	# if $75.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# $01.0 @s32 = $74.0
	.loc 1 25 0
	mov eax, ecx
	# $76.0 @s32 = $01.0
	# ret $76.0
	ret
.LL53:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL51:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL49:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL47:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL45:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL43:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL41:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL39:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 25 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 87
	jmp .Lstop
.LL35:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 87
	jmp .Lstop
.LL33:
	# stop "The sum doesn't fit into @s32"
	.loc 1 23 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 87
	jmp .Lstop
.LL31:
	# stop "The sum doesn't fit into @s32"
	.loc 1 22 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 87
	jmp .Lstop
.LL29:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 87
	jmp .Lstop
.LL27:
	# stop "The sum doesn't fit into @s32"
	.loc 1 20 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 87
	jmp .Lstop
.LL25:
	# stop "The sum doesn't fit into @s32"
	.loc 1 19 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 87
	jmp .Lstop
.LL23:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 87
	jmp .Lstop
.LL21:
	# stop "The sum doesn't fit into @s32"
	.loc 1 17 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 87
	jmp .Lstop
.LL19:
	# stop "The sum doesn't fit into @s32"
	.loc 1 16 0
	lea rsi, QWORD PTR [rip + .Ltext13]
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
	# $07.0 @s32 = $13.0
	.loc 1 30 0
	mov r15d, eax
	# $15.0 @s32 = $02.0
	.loc 1 31 0
	mov eax, DWORD PTR [rbp - 4]
	# $16.0 @s32 = 2
	mov ecx, 2
	# $17.0 @s32 = add @s32 $15.0, 2
	mov r10d, eax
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
	# $14.0 @s32 = $20.0
	.loc 1 31 0
	mov DWORD PTR [rbp - 12], eax
	# $22.0 @s32 = $02.0
	.loc 1 32 0
	mov ecx, DWORD PTR [rbp - 4]
	# $23.0 @s32 = 3
	mov eax, 3
	# $24.0 @s32 = add @s32 $22.0, 3
	mov r10d, ecx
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
	# $21.0 @s32 = $27.0
	.loc 1 32 0
	mov DWORD PTR [rbp - 16], eax
	# $29.0 @s32 = $02.0
	.loc 1 33 0
	mov ecx, DWORD PTR [rbp - 4]
	# $30.0 @s32 = 4
	mov eax, 4
	# $31.0 @s32 = add @s32 $29.0, 4
	add ecx, 4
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
	# $28.0 @s32 = $34.0
	.loc 1 33 0
	mov ebx, eax
	# $36.0 @s32 = $02.0
	.loc 1 34 0
	mov eax, DWORD PTR [rbp - 4]
	# $37.0 @s32 = 5
	mov ecx, 5
	# $38.0 @s32 = add @s32 $36.0, 5
	mov r10d, eax
	add r10d, 5
	mov ecx, r10d
	# $39.0 @bool = status overflow $38.0
	seto al
	# if $39.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# arg @s32 $38.0
	# $41.0 @s32 = call[arkoi] identity, 1
	.loc 1 34 0
	mov edi, ecx
	call "arkoi_identity"
	# $35.0 @s32 = $41.0
	.loc 1 34 0
	mov r12d, eax
	# $43.0 @s32 = $02.0
	.loc 1 35 0
	mov ecx, DWORD PTR [rbp - 4]
	# $44.0 @s32 = 6
	mov eax, 6
	# $45.0 @s32 = add @s32 $43.0, 6
	mov r10d, ecx
	add r10d, 6
	mov eax, r10d
	# $46.0 @bool = status overflow $45.0
	seto cl
	# if $46.0 then L67 else L68
	test cl, cl
	jnz .LL67
	jmp .LL68
.LL68:
	# arg @s32 $45.0
	# $48.0 @s32 = call[arkoi] identity, 1
	.loc 1 35 0
	mov edi, eax
	call "arkoi_identity"
	# $42.0 @s32 = $48.0
	.loc 1 35 0
	mov r13d, eax
	# $50.0 @s32 = $02.0
	.loc 1 36 0
	mov ecx, DWORD PTR [rbp - 4]
	# $51.0 @s32 = 7
	mov eax, 7
	# $52.0 @s32 = add @s32 $50.0, 7
	add ecx, 7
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
	# $49.0 @s32 = $55.0
	.loc 1 36 0
	mov r14d, eax
	# $57.0 @s32 = $02.0
	.loc 1 37 0
	mov ecx, DWORD PTR [rbp - 4]
	# $58.0 @s32 = 8
	mov eax, 8
	# $59.0 @s32 = add @s32 $57.0, 8
	mov r10d, ecx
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
	# $56.0 @s32 = $62.0
	.loc 1 37 0
	# $63.0 @s32 = $03.0
	.loc 1 38 0
	mov ecx, DWORD PTR [rbp - 8]
	# $64.0 @s32 = $07.0
	mov edx, r15d
	# $65.0 @s32 = add @s32 $63.0, $64.0
	mov r10d, ecx
	add r10d, edx
	mov edx, r10d
	# $66.0 @bool = status overflow $65.0
	seto cl
	# if $66.0 then L73 else L74
	test cl, cl
	jnz .LL73
	jmp .LL74
.LL74:
	# $67.0 @s32 = $14.0
	.loc 1 38 0
	mov ecx, DWORD PTR [rbp - 12]
	# $68.0 @s32 = add @s32 $65.0, $67.0
	add edx, ecx
	# $69.0 @bool = status overflow $68.0
	seto cl
	# if $69.0 then L75 else L76
	test cl, cl
	jnz .LL75
	jmp .LL76
.LL76:
	# $70.0 @s32 = $21.0
	.loc 1 38 0
	mov ecx, DWORD PTR [rbp - 16]
	# $71.0 @s32 = add @s32 $68.0, $70.0
	add edx, ecx
	# $72.0 @bool = status overflow $71.0
	seto cl
	# if $72.0 then L77 else L78
	test cl, cl
	jnz .LL77
	jmp .LL78
.LL78:
	# $73.0 @s32 = $28.0
	.loc 1 38 0
	mov ecx, ebx
	# $74.0 @s32 = add @s32 $71.0, $73.0
	add edx, ecx
	# $75.0 @bool = status overflow $74.0
	seto cl
	# if $75.0 then L79 else L80
	test cl, cl
	jnz .LL79
	jmp .LL80
.LL80:
	# $76.0 @s32 = $35.0
	.loc 1 38 0
	mov ecx, r12d
	# $77.0 @s32 = add @s32 $74.0, $76.0
	add edx, ecx
	# $78.0 @bool = status overflow $77.0
	seto cl
	# if $78.0 then L81 else L82
	test cl, cl
	jnz .LL81
	jmp .LL82
.LL82:
	# $79.0 @s32 = $42.0
	.loc 1 38 0
	mov ecx, r13d
	# $80.0 @s32 = add @s32 $77.0, $79.0
	add edx, ecx
	# $81.0 @bool = status overflow $80.0
	seto cl
	# if $81.0 then L83 else L84
	test cl, cl
	jnz .LL83
	jmp .LL84
.LL84:
	# $82.0 @s32 = $49.0
	.loc 1 38 0
	mov ecx, r14d
	# $83.0 @s32 = add @s32 $80.0, $82.0
	add edx, ecx
	# $84.0 @bool = status overflow $83.0
	seto cl
	# if $84.0 then L85 else L86
	test cl, cl
	jnz .LL85
	jmp .LL86
.LL86:
	# $85.0 @s32 = $56.0
	.loc 1 38 0
	# $86.0 @s32 = add @s32 $83.0, $85.0
	mov r10d, edx
	add r10d, eax
	mov eax, r10d
	# $87.0 @bool = status overflow $86.0
	seto cl
	# if $87.0 then L87 else L88
	test cl, cl
	jnz .LL87
	jmp .LL88
.LL88:
	# $01.0 @s32 = $86.0
	.loc 1 38 0
	# $88.0 @s32 = $01.0
	# ret $88.0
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
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL85:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL83:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL81:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL79:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL77:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL75:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL73:
	# stop "The sum doesn't fit into @s32"
	.loc 1 38 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 87
	jmp .Lstop
.LL71:
	# stop "The sum doesn't fit into @s32"
	.loc 1 37 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 87
	jmp .Lstop
.LL69:
	# stop "The sum doesn't fit into @s32"
	.loc 1 36 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 87
	jmp .Lstop
.LL67:
	# stop "The sum doesn't fit into @s32"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 87
	jmp .Lstop
.LL65:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 87
	jmp .Lstop
.LL63:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 87
	jmp .Lstop
.LL61:
	# stop "The sum doesn't fit into @s32"
	.loc 1 32 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 87
	jmp .Lstop
.LL59:
	# stop "The sum doesn't fit into @s32"
	.loc 1 31 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 87
	jmp .Lstop
.LL57:
	# stop "The sum doesn't fit into @s32"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext22]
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
	mov r12d, esi
	# $05.0 @s32 = $02.0
	.loc 1 41 0
	mov eax, DWORD PTR [rbp - 4]
	# $06.0 @s32 = 1
	mov ecx, 1
	# $07.0 @s32 = add @s32 $05.0, 1
	add eax, 1
	# $08.0 @bool = status overflow $07.0
	seto cl
	# if $08.0 then L91 else L92
	test cl, cl
	jnz .LL91
	jmp .LL92
.LL92:
	# $04.0 @s32 = $07.0
	.loc 1 41 0
	mov ebx, eax
	# $10.0 @s32 = $02.0
	.loc 1 42 0
	mov eax, DWORD PTR [rbp - 4]
	# $11.0 @s32 = 2
	mov ecx, 2
	# $12.0 @s32 = add @s32 $10.0, 2
	mov r10d, eax
	add r10d, 2
	mov ecx, r10d
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L93 else L94
	test al, al
	jnz .LL93
	jmp .LL94
.LL94:
	# $09.0 @s32 = $12.0
	.loc 1 42 0
	mov r13d, ecx
	# $15.0 @s32 = $02.0
	.loc 1 43 0
	mov eax, DWORD PTR [rbp - 4]
	# $16.0 @s32 = 3
	mov ecx, 3
	# $17.0 @s32 = add @s32 $15.0, 3
	mov r10d, eax
	add r10d, 3
	mov ecx, r10d
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L95 else L96
	test al, al
	jnz .LL95
	jmp .LL96
.LL96:
	# $14.0 @s32 = $17.0
	.loc 1 43 0
	mov DWORD PTR [rbp - 8], ecx
	# $20.0 @s32 = $02.0
	.loc 1 44 0
	mov eax, DWORD PTR [rbp - 4]
	# $21.0 @s32 = 4
	mov ecx, 4
	# $22.0 @s32 = add @s32 $20.0, 4
	mov r10d, eax
	add r10d, 4
	mov ecx, r10d
	# $23.0 @bool = status overflow $22.0
	seto al
	# if $23.0 then L97 else L98
	test al, al
	jnz .LL97
	jmp .LL98
.LL98:
	# $19.0 @s32 = $22.0
	.loc 1 44 0
	mov r15d, ecx
	# $25.0 @s32 = $02.0
	.loc 1 45 0
	mov ecx, DWORD PTR [rbp - 4]
	# $26.0 @s32 = 5
	mov eax, 5
	# $27.0 @s32 = add @s32 $25.0, 5
	mov r10d, ecx
	add r10d, 5
	mov eax, r10d
	# $28.0 @bool = status overflow $27.0
	seto cl
	# if $28.0 then L99 else L100
	test cl, cl
	jnz .LL99
	jmp .LL100
.LL100:
	# $24.0 @s32 = $27.0
	.loc 1 45 0
	mov DWORD PTR [rbp - 12], eax
	# $30.0 @s32 = $02.0
	.loc 1 46 0
	mov eax, DWORD PTR [rbp - 4]
	# $31.0 @s32 = 6
	mov ecx, 6
	# $32.0 @s32 = add @s32 $30.0, 6
	add eax, 6
	# $33.0 @bool = status overflow $32.0
	seto cl
	# if $33.0 then L101 else L102
	test cl, cl
	jnz .LL101
	jmp .LL102
.LL102:
	# $29.0 @s32 = $32.0
	.loc 1 46 0
	mov DWORD PTR [rbp - 16], eax
	# $35.0 @s32 = $02.0
	.loc 1 47 0
	mov eax, DWORD PTR [rbp - 4]
	# $36.0 @s32 = 7
	mov ecx, 7
	# $37.0 @s32 = add @s32 $35.0, 7
	mov r10d, eax
	add r10d, 7
	mov ecx, r10d
	# $38.0 @bool = status overflow $37.0
	seto al
	# if $38.0 then L103 else L104
	test al, al
	jnz .LL103
	jmp .LL104
.LL104:
	# $34.0 @s32 = $37.0
	.loc 1 47 0
	mov DWORD PTR [rbp - 20], ecx
	# $40.0 @s32 = $03.0
	.loc 1 48 0
	mov eax, r12d
	# arg @s32 $40.0
	# $42.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	mov r14d, eax
	# $43.0 @s32 = $04.0
	.loc 1 48 0
	mov eax, ebx
	# arg @s32 $43.0
	# $45.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $46.0 @s32 = add @s32 $42.0, $45.0
	.loc 1 48 0
	mov r10d, r14d
	add r10d, eax
	mov ecx, r10d
	# $47.0 @bool = status overflow $46.0
	seto al
	# if $47.0 then L105 else L106
	test al, al
	jnz .LL105
	jmp .LL106
.LL106:
	# $39.0 @s32 = $46.0
	.loc 1 48 0
	mov eax, ecx
	# $48.0 @s32 = $39.0
	.loc 1 49 0
	# $49.0 @s32 = $04.0
	mov ecx, ebx
	# $50.0 @s32 = add @s32 $48.0, $49.0
	add eax, ecx
	# $51.0 @bool = status overflow $50.0
	seto cl
	# if $51.0 then L107 else L108
	test cl, cl
	jnz .LL107
	jmp .LL108
.LL108:
	# $52.0 @s32 = $09.0
	.loc 1 49 0
	mov ecx, r13d
	# $53.0 @s32 = add @s32 $50.0, $52.0
	add eax, ecx
	# $54.0 @bool = status overflow $53.0
	seto cl
	# if $54.0 then L109 else L110
	test cl, cl
	jnz .LL109
	jmp .LL110
.LL110:
	# $55.0 @s32 = $14.0
	.loc 1 49 0
	mov ecx, DWORD PTR [rbp - 8]
	# $56.0 @s32 = add @s32 $53.0, $55.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $57.0 @bool = status overflow $56.0
	seto al
	# if $57.0 then L111 else L112
	test al, al
	jnz .LL111
	jmp .LL112
.LL112:
	# $58.0 @s32 = $19.0
	.loc 1 49 0
	mov eax, r15d
	# $59.0 @s32 = add @s32 $56.0, $58.0
	add ecx, eax
	# $60.0 @bool = status overflow $59.0
	seto al
	# if $60.0 then L113 else L114
	test al, al
	jnz .LL113
	jmp .LL114
.LL114:
	# $61.0 @s32 = $24.0
	.loc 1 49 0
	mov eax, DWORD PTR [rbp - 12]
	# $62.0 @s32 = add @s32 $59.0, $61.0
	add ecx, eax
	# $63.0 @bool = status overflow $62.0
	seto al
	# if $63.0 then L115 else L116
	test al, al
	jnz .LL115
	jmp .LL116
.LL116:
	# $64.0 @s32 = $29.0
	.loc 1 49 0
	mov eax, DWORD PTR [rbp - 16]
	# $65.0 @s32 = add @s32 $62.0, $64.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $66.0 @bool = status overflow $65.0
	seto cl
	# if $66.0 then L117 else L118
	test cl, cl
	jnz .LL117
	jmp .LL118
.LL118:
	# $67.0 @s32 = $34.0
	.loc 1 49 0
	mov ecx, DWORD PTR [rbp - 20]
	# $68.0 @s32 = add @s32 $65.0, $67.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $69.0 @bool = status overflow $68.0
	seto al
	# if $69.0 then L119 else L120
	test al, al
	jnz .LL119
	jmp .LL120
.LL120:
	# $70.0 @s32 = $02.0
	.loc 1 49 0
	mov eax, DWORD PTR [rbp - 4]
	# $71.0 @s32 = add @s32 $68.0, $70.0
	add ecx, eax
	# $72.0 @bool = status overflow $71.0
	seto al
	# if $72.0 then L121 else L122
	test al, al
	jnz .LL121
	jmp .LL122
.LL122:
	# $73.0 @s32 = $03.0
	.loc 1 49 0
	mov eax, r12d
	# $74.0 @s32 = add @s32 $71.0, $73.0
	mov r10d, ecx
	add r10d, eax
	mov ebx, r10d
	# $75.0 @bool = status overflow $74.0
	seto al
	# if $75.0 then L123 else L124
	test al, al
	jnz .LL123
	jmp .LL124
.LL124:
	# $76.0 @s32 = $03.0
	.loc 1 49 0
	mov eax, r12d
	# arg @s32 $76.0
	# $78.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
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
	# $81.0 @s32 = $02.0
	.loc 1 49 0
	mov eax, DWORD PTR [rbp - 4]
	# arg @s32 $81.0
	# $83.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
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
	# $01.0 @s32 = $84.0
	.loc 1 49 0
	# $86.0 @s32 = $01.0
	# ret $86.0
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
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 94
	jmp .Lstop
.LL125:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL123:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL121:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL119:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL117:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL115:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL113:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL111:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL109:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL107:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 87
	jmp .Lstop
.LL105:
	# stop "The sum doesn't fit into @s32"
	.loc 1 48 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 87
	jmp .Lstop
.LL103:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 87
	jmp .Lstop
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 46 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 87
	jmp .Lstop
.LL99:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext28]
	mov rdx, 87
	jmp .Lstop
.LL97:
	# stop "The sum doesn't fit into @s32"
	.loc 1 44 0
	lea rsi, QWORD PTR [rip + .Ltext29]
	mov rdx, 87
	jmp .Lstop
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext30]
	mov rdx, 87
	jmp .Lstop
.LL93:
	# stop "The sum doesn't fit into @s32"
	.loc 1 42 0
	lea rsi, QWORD PTR [rip + .Ltext31]
	mov rdx, 87
	jmp .Lstop
.LL91:
	# stop "The sum doesn't fit into @s32"
	.loc 1 41 0
	lea rsi, QWORD PTR [rip + .Ltext32]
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
	mov edx, ecx
	# goto L131
	jmp .LL131
.LL131:
	# $07.0 @s32 = $05.1
	.loc 1 54 0
	mov ecx, r12d
	# $08.0 @s32 = $02.0
	mov eax, ebx
	# $09.0 @bool = lth @s32 $07.0, $08.0
	cmp ecx, eax
	setl al
	# if $09.0 then L132 else L133
	test al, al
	jnz .LL132
	jmp .LL133
.LL133:
	# $87.0 @s32 = $03.1
	.loc 1 65 0
	mov eax, edx
	# $01.0 @s32 = $87.0
	# $88.0 @s32 = $01.0
	# ret $88.0
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL132:
	# $11.0 @s32 = $05.1
	.loc 1 55 0
	mov ecx, r12d
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = add @s32 $11.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L134 else L135
	test cl, cl
	jnz .LL134
	jmp .LL135
.LL135:
	# $10.0 @s32 = $13.0
	.loc 1 55 0
	mov r8d, eax
	# $16.0 @s32 = $05.1
	.loc 1 56 0
	mov eax, r12d
	# $17.0 @s32 = 2
	mov ecx, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L136 else L137
	test cl, cl
	jnz .LL136
	jmp .LL137
.LL137:
	# $15.0 @s32 = $18.0
	.loc 1 56 0
	mov esi, eax
	# $21.0 @s32 = $05.1
	.loc 1 57 0
	mov eax, r12d
	# $22.0 @s32 = 3
	mov ecx, 3
	# $23.0 @s32 = add @s32 $21.0, 3
	mov r10d, eax
	add r10d, 3
	mov ecx, r10d
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L138 else L139
	test al, al
	jnz .LL138
	jmp .LL139
.LL139:
	# $20.0 @s32 = $23.0
	.loc 1 57 0
	mov DWORD PTR [rbp - 4], ecx
	# $26.0 @s32 = $05.1
	.loc 1 58 0
	mov eax, r12d
	# $27.0 @s32 = 4
	mov ecx, 4
	# $28.0 @s32 = add @s32 $26.0, 4
	add eax, 4
	# $29.0 @bool = status overflow $28.0
	seto cl
	# if $29.0 then L140 else L141
	test cl, cl
	jnz .LL140
	jmp .LL141
.LL141:
	# $25.0 @s32 = $28.0
	.loc 1 58 0
	mov DWORD PTR [rbp - 8], eax
	# $31.0 @s32 = $05.1
	.loc 1 59 0
	mov ecx, r12d
	# $32.0 @s32 = 5
	mov eax, 5
	# $33.0 @s32 = add @s32 $31.0, 5
	add ecx, 5
	# $34.0 @bool = status overflow $33.0
	seto al
	# if $34.0 then L142 else L143
	test al, al
	jnz .LL142
	jmp .LL143
.LL143:
	# $30.0 @s32 = $33.0
	.loc 1 59 0
	mov DWORD PTR [rbp - 12], ecx
	# $36.0 @s32 = $05.1
	.loc 1 60 0
	mov ecx, r12d
	# $37.0 @s32 = 6
	mov eax, 6
	# $38.0 @s32 = add @s32 $36.0, 6
	add ecx, 6
	# $39.0 @bool = status overflow $38.0
	seto al
	# if $39.0 then L144 else L145
	test al, al
	jnz .LL144
	jmp .LL145
.LL145:
	# $35.0 @s32 = $38.0
	.loc 1 60 0
	mov r9d, ecx
	# $41.0 @s32 = $05.1
	.loc 1 61 0
	mov eax, r12d
	# $42.0 @s32 = 7
	mov ecx, 7
	# $43.0 @s32 = add @s32 $41.0, 7
	mov r10d, eax
	add r10d, 7
	mov ecx, r10d
	# $44.0 @bool = status overflow $43.0
	seto al
	# if $44.0 then L146 else L147
	test al, al
	jnz .LL146
	jmp .LL147
.LL147:
	# $40.0 @s32 = $43.0
	.loc 1 61 0
	# $46.0 @s32 = $05.1
	.loc 1 62 0
	mov eax, r12d
	# $47.0 @s32 = 8
	mov edi, 8
	# $48.0 @s32 = add @s32 $46.0, 8
	mov r10d, eax
	add r10d, 8
	mov edi, r10d
	# $49.0 @bool = status overflow $48.0
	seto al
	# if $49.0 then L148 else L149
	test al, al
	jnz .LL148
	jmp .LL149
.LL149:
	# $45.0 @s32 = $48.0
	.loc 1 62 0
	mov eax, edi
	# $50.0 @s32 = $03.1
	.loc 1 63 0
	# $51.0 @s32 = $10.0
	mov edi, r8d
	# $52.0 @s32 = add @s32 $50.0, $51.0
	mov r10d, edx
	add r10d, edi
	mov edi, r10d
	# $53.0 @bool = status overflow $52.0
	seto dl
	# if $53.0 then L150 else L151
	test dl, dl
	jnz .LL150
	jmp .LL151
.LL151:
	# $54.0 @s32 = $15.0
	.loc 1 63 0
	mov edx, esi
	# $55.0 @s32 = add @s32 $52.0, $54.0
	mov r10d, edi
	add r10d, edx
	mov edx, r10d
	# $56.0 @bool = status overflow $55.0
	seto sil
	# if $56.0 then L152 else L153
	test sil, sil
	jnz .LL152
	jmp .LL153
.LL153:
	# $57.0 @s32 = $20.0
	.loc 1 63 0
	mov esi, DWORD PTR [rbp - 4]
	# $58.0 @s32 = add @s32 $55.0, $57.0
	mov r10d, edx
	add r10d, esi
	mov esi, r10d
	# $59.0 @bool = status overflow $58.0
	seto dl
	# if $59.0 then L154 else L155
	test dl, dl
	jnz .LL154
	jmp .LL155
.LL155:
	# $60.0 @s32 = $25.0
	.loc 1 63 0
	mov edx, DWORD PTR [rbp - 8]
	# $61.0 @s32 = add @s32 $58.0, $60.0
	add esi, edx
	# $62.0 @bool = status overflow $61.0
	seto dl
	# if $62.0 then L156 else L157
	test dl, dl
	jnz .LL156
	jmp .LL157
.LL157:
	# $63.0 @s32 = $30.0
	.loc 1 63 0
	mov edx, DWORD PTR [rbp - 12]
	# $64.0 @s32 = add @s32 $61.0, $63.0
	mov r10d, esi
	add r10d, edx
	mov edx, r10d
	# $65.0 @bool = status overflow $64.0
	seto sil
	# if $65.0 then L158 else L159
	test sil, sil
	jnz .LL158
	jmp .LL159
.LL159:
	# $66.0 @s32 = $35.0
	.loc 1 63 0
	mov esi, r9d
	# $67.0 @s32 = add @s32 $64.0, $66.0
	mov r10d, edx
	add r10d, esi
	mov esi, r10d
	# $68.0 @bool = status overflow $67.0
	seto dl
	# if $68.0 then L160 else L161
	test dl, dl
	jnz .LL160
	jmp .LL161
.LL161:
	# $69.0 @s32 = $40.0
	.loc 1 63 0
	# $70.0 @s32 = add @s32 $67.0, $69.0
	mov r10d, esi
	add r10d, ecx
	mov ecx, r10d
	# $71.0 @bool = status overflow $70.0
	seto dl
	# if $71.0 then L162 else L163
	test dl, dl
	jnz .LL162
	jmp .LL163
.LL163:
	# $72.0 @s32 = $45.0
	.loc 1 63 0
	# $73.0 @s32 = add @s32 $70.0, $72.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $74.0 @bool = status overflow $73.0
	seto cl
	# if $74.0 then L164 else L165
	test cl, cl
	jnz .LL164
	jmp .LL165
.LL165:
	# $75.0 @s32 = $05.1
	.loc 1 63 0
	mov ecx, r12d
	# $76.0 @s32 = sub @s32 $73.0, $75.0
	mov r10d, eax
	sub r10d, ecx
	mov r13d, r10d
	# $77.0 @bool = status overflow $76.0
	seto al
	# if $77.0 then L166 else L167
	test al, al
	jnz .LL166
	jmp .LL167
.LL167:
	# $78.0 @s32 = $05.1
	.loc 1 63 0
	mov eax, r12d
	# arg @s32 $78.0
	# $80.0 @s32 = call[arkoi] identity, 1
	mov edi, eax
	call "arkoi_identity"
	# $81.0 @s32 = add @s32 $76.0, $80.0
	.loc 1 63 0
	mov r10d, r13d
	add r10d, eax
	mov eax, r10d
	# $82.0 @bool = status overflow $81.0
	seto cl
	# if $82.0 then L168 else L169
	test cl, cl
	jnz .LL168
	jmp .LL169
.LL169:
	# $03.2 @s32 = $81.0
	.loc 1 63 0
	mov edx, eax
	# $83.0 @s32 = $05.1
	.loc 1 64 0
	mov eax, r12d
	# $84.0 @s32 = 1
	mov ecx, 1
	# $85.0 @s32 = add @s32 $83.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $86.0 @bool = status overflow $85.0
	seto al
	# if $86.0 then L170 else L171
	test al, al
	jnz .LL170
	jmp .LL171
.LL171:
	# $05.2 @s32 = $85.0
	.loc 1 64 0
	mov eax, ecx
	# $05.1 @s32 = $05.2
	mov r12d, eax
	# $03.1 @s32 = $03.2
	# goto L131
	jmp .LL131
.LL170:
	# stop "The sum doesn't fit into @s32"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext33]
	mov rdx, 87
	jmp .Lstop
.LL168:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL166:
	# stop "The difference doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext35]
	mov rdx, 94
	jmp .Lstop
.LL164:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL162:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL160:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL158:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL156:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL154:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL152:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL150:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 87
	jmp .Lstop
.LL148:
	# stop "The sum doesn't fit into @s32"
	.loc 1 62 0
	lea rsi, QWORD PTR [rip + .Ltext36]
	mov rdx, 87
	jmp .Lstop
.LL146:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext37]
	mov rdx, 87
	jmp .Lstop
.LL144:
	# stop "The sum doesn't fit into @s32"
	.loc 1 60 0
	lea rsi, QWORD PTR [rip + .Ltext38]
	mov rdx, 87
	jmp .Lstop
.LL142:
	# stop "The sum doesn't fit into @s32"
	.loc 1 59 0
	lea rsi, QWORD PTR [rip + .Ltext39]
	mov rdx, 87
	jmp .Lstop
.LL140:
	# stop "The sum doesn't fit into @s32"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext40]
	mov rdx, 87
	jmp .Lstop
.LL138:
	# stop "The sum doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext41]
	mov rdx, 87
	jmp .Lstop
.LL136:
	# stop "The sum doesn't fit into @s32"
	.loc 1 56 0
	lea rsi, QWORD PTR [rip + .Ltext42]
	mov rdx, 87
	jmp .Lstop
.LL134:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext43]
	mov rdx, 87
	jmp .Lstop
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
	movsd xmm8, QWORD PTR [rip + .Lfloat44]
	# $06.0 @f64 = add @f64 $04.0, 1
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat45]
	movsd xmm8, xmm10
	# $03.0 @f64 = $06.0
	movsd xmm9, xmm8
	# $08.0 @f64 = $02.0
	.loc 1 69 0
	movsd xmm12, QWORD PTR [rsp - 8]
	# $09.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat46]
	# $10.0 @f64 = add @f64 $08.0, 2
	movsd xmm10, xmm12
	addsd xmm10, QWORD PTR [rip + .Lfloat47]
	movsd xmm8, xmm10
	# $07.0 @f64 = $10.0
	movsd xmm14, xmm8
	# $12.0 @f64 = $02.0
	.loc 1 70 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $13.0 @f64 = 3
	movsd xmm12, QWORD PTR [rip + .Lfloat48]
	# $14.0 @f64 = add @f64 $12.0, 3
	addsd xmm8, QWORD PTR [rip + .Lfloat49]
	# $11.0 @f64 = $14.0
	movsd QWORD PTR [rsp - 16], xmm8
	# $16.0 @f64 = $02.0
	.loc 1 71 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $17.0 @f64 = 4
	movsd xmm12, QWORD PTR [rip + .Lfloat50]
	# $18.0 @f64 = add @f64 $16.0, 4
	addsd xmm8, QWORD PTR [rip + .Lfloat51]
	# $15.0 @f64 = $18.0
	movsd QWORD PTR [rsp - 24], xmm8
	# $20.0 @f64 = $02.0
	.loc 1 72 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $21.0 @f64 = 5
	movsd xmm12, QWORD PTR [rip + .Lfloat52]
	# $22.0 @f64 = add @f64 $20.0, 5
	addsd xmm8, QWORD PTR [rip + .Lfloat53]
	# $19.0 @f64 = $22.0
	movsd QWORD PTR [rsp - 32], xmm8
	# $24.0 @f64 = $02.0
	.loc 1 73 0
	movsd xmm8, QWORD PTR [rsp - 8]
	# $25.0 @f64 = 6
	movsd xmm12, QWORD PTR [rip + .Lfloat54]
	# $26.0 @f64 = add @f64 $24.0, 6
	addsd xmm8, QWORD PTR [rip + .Lfloat55]
	# $23.0 @f64 = $26.0
	movsd QWORD PTR [rsp - 40], xmm8
	# $28.0 @f64 = $02.0
	.loc 1 74 0
	movsd xmm12, QWORD PTR [rsp - 8]
	# $29.0 @f64 = 7
	movsd xmm8, QWORD PTR [rip + .Lfloat56]
	# $30.0 @f64 = add @f64 $28.0, 7
	movsd xmm10, xmm12
	addsd xmm10, QWORD PTR [rip + .Lfloat57]
	movsd xmm8, xmm10
	# $27.0 @f64 = $30.0
	movsd xmm12, xmm8
	# $32.0 @f64 = $02.0
	.loc 1 75 0
	movsd xmm13, QWORD PTR [rsp - 8]
	# $33.0 @f64 = 8
	movsd xmm8, QWORD PTR [rip + .Lfloat58]
	# $34.0 @f64 = add @f64 $32.0, 8
	movsd xmm10, xmm13
	addsd xmm10, QWORD PTR [rip + .Lfloat59]
	movsd xmm8, xmm10
	# $31.0 @f64 = $34.0
	movsd xmm13, xmm8
	# $36.0 @f64 = $02.0
	.loc 1 76 0
	movsd xmm15, QWORD PTR [rsp - 8]
	# $37.0 @f64 = 9
	movsd xmm8, QWORD PTR [rip + .Lfloat60]
	# $38.0 @f64 = add @f64 $36.0, 9
	movsd xmm10, xmm15
	addsd xmm10, QWORD PTR [rip + .Lfloat61]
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

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	1
	.Lfloat2: .double	55
	.Lfloat3: .double	55
	.Lfloat44: .double	1
	.Lfloat45: .double	1
	.Lfloat46: .double	2
	.Lfloat47: .double	2
	.Lfloat48: .double	3
	.Lfloat49: .double	3
	.Lfloat50: .double	4
	.Lfloat51: .double	4
	.Lfloat52: .double	5
	.Lfloat53: .double	5
	.Lfloat54: .double	6
	.Lfloat55: .double	6
	.Lfloat56: .double	7
	.Lfloat57: .double	7
	.Lfloat58: .double	8
	.Lfloat59: .double	8
	.Lfloat60: .double	9
	.Lfloat61: .double	9
.section .rodata
	.Ltext4: .string	"arkoi_language/e2e/programs/register_pressure.ark:25:12: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/register_pressure.ark:24:14: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/register_pressure.ark:23:14: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/register_pressure.ark:22:14: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/register_pressure.ark:21:14: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/register_pressure.ark:20:14: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/register_pressure.ark:19:14: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/register_pressure.ark:18:14: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/register_pressure.ark:17:14: The sum doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/register_pressure.ark:16:14: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/register_pressure.ark:38:12: The sum doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/register_pressure.ark:37:23: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/register_pressure.ark:36:23: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/register_pressure.ark:35:23: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/register_pressure.ark:34:23: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/register_pressure.ark:33:23: The sum doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/register_pressure.ark:32:23: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/register_pressure.ark:31:23: The sum doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/register_pressure.ark:30:23: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/register_pressure.ark:49:12: The difference doesn't fit into @s32\012"
	.Ltext24: .string	"arkoi_language/e2e/programs/register_pressure.ark:49:12: The sum doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/register_pressure.ark:48:19: The sum doesn't fit into @s32\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/register_pressure.ark:47:14: The sum doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/register_pressure.ark:46:14: The sum doesn't fit into @s32\012"
	.Ltext28: .string	"arkoi_language/e2e/programs/register_pressure.ark:45:14: The sum doesn't fit into @s32\012"
	.Ltext29: .string	"arkoi_language/e2e/programs/register_pressure.ark:44:14: The sum doesn't fit into @s32\012"
	.Ltext30: .string	"arkoi_language/e2e/programs/register_pressure.ark:43:14: The sum doesn't fit into @s32\012"
	.Ltext31: .string	"arkoi_language/e2e/programs/register_pressure.ark:42:14: The sum doesn't fit into @s32\012"
	.Ltext32: .string	"arkoi_language/e2e/programs/register_pressure.ark:41:14: The sum doesn't fit into @s32\012"
	.Ltext33: .string	"arkoi_language/e2e/programs/register_pressure.ark:64:17: The sum doesn't fit into @s32\012"
	.Ltext34: .string	"arkoi_language/e2e/programs/register_pressure.ark:63:18: The sum doesn't fit into @s32\012"
	.Ltext35: .string	"arkoi_language/e2e/programs/register_pressure.ark:63:18: The difference doesn't fit into @s32\012"
	.Ltext36: .string	"arkoi_language/e2e/programs/register_pressure.ark:62:18: The sum doesn't fit into @s32\012"
	.Ltext37: .string	"arkoi_language/e2e/programs/register_pressure.ark:61:18: The sum doesn't fit into @s32\012"
	.Ltext38: .string	"arkoi_language/e2e/programs/register_pressure.ark:60:18: The sum doesn't fit into @s32\012"
	.Ltext39: .string	"arkoi_language/e2e/programs/register_pressure.ark:59:18: The sum doesn't fit into @s32\012"
	.Ltext40: .string	"arkoi_language/e2e/programs/register_pressure.ark:58:18: The sum doesn't fit into @s32\012"
	.Ltext41: .string	"arkoi_language/e2e/programs/register_pressure.ark:57:18: The sum doesn't fit into @s32\012"
	.Ltext42: .string	"arkoi_language/e2e/programs/register_pressure.ark:56:18: The sum doesn't fit into @s32\012"
	.Ltext43: .string	"arkoi_language/e2e/programs/register_pressure.ark:55:18: The sum doesn't fit into @s32\012"
