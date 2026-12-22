.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/stack_parameters.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $16.0 @s64 = call[arkoi] seven_integers, 7
	.loc 1 2 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_seven_integers"
	add rsp, 16
	# $18.0 @bool = neq @s64 $16.0, 7
	.loc 1 2 0
	cmp rax, 7
	setne al
	# if $18.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 1
	# arg @s32 2
	# arg @s32 3
	# arg @s32 4
	# arg @s32 5
	# arg @s32 6
	# arg @s32 70
	# arg @s32 8
	# $36.0 @s32 = call[arkoi] eight_integers, 8
	.loc 1 4 0
	sub rsp, 16
	mov edi, 1
	mov esi, 2
	mov edx, 3
	mov ecx, 4
	mov r8d, 5
	mov r9d, 6
	mov DWORD PTR [rsp], 70
	mov DWORD PTR [rsp + 8], 8
	call "arkoi_eight_integers"
	add rsp, 16
	# $38.0 @bool = neq @s32 $36.0, 62
	.loc 1 4 0
	cmp eax, 62
	setne al
	# if $38.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @f64 1
	# arg @f64 2
	# arg @f64 3
	# arg @f64 4
	# arg @f64 5
	# arg @f64 6
	# arg @f64 7
	# arg @f64 8
	# arg @f64 9.5
	# $58.0 @f64 = call[arkoi] nine_floats, 9
	.loc 1 6 0
	sub rsp, 16
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	movsd xmm1, QWORD PTR [rip + .Lfloat1]
	movsd xmm2, QWORD PTR [rip + .Lfloat2]
	movsd xmm3, QWORD PTR [rip + .Lfloat3]
	movsd xmm4, QWORD PTR [rip + .Lfloat4]
	movsd xmm5, QWORD PTR [rip + .Lfloat5]
	movsd xmm6, QWORD PTR [rip + .Lfloat6]
	movsd xmm7, QWORD PTR [rip + .Lfloat7]
	movsd xmm10, QWORD PTR [rip + .Lfloat8]
	movsd QWORD PTR [rsp], xmm10
	call "arkoi_nine_floats"
	add rsp, 16
	movsd xmm8, xmm0
	# $60.0 @bool = neq @f64 $58.0, 10.5
	.loc 1 6 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $60.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s64 1
	# arg @f64 1.5
	# arg @s64 2
	# arg @f64 2.5
	# arg @s64 3
	# arg @f64 3.5
	# arg @s64 4
	# arg @f64 4.5
	# arg @s64 5
	# arg @f64 5.5
	# arg @s64 6
	# arg @f64 6.5
	# arg @s64 70
	# arg @f64 7.5
	# arg @s64 8
	# arg @f64 8.5
	# arg @f64 90.5
	# $96.0 @f64 = call[arkoi] mixed, 17
	.loc 1 8 0
	sub rsp, 32
	mov rdi, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	mov rsi, 2
	movsd xmm1, QWORD PTR [rip + .Lfloat11]
	mov rdx, 3
	movsd xmm2, QWORD PTR [rip + .Lfloat12]
	mov rcx, 4
	movsd xmm3, QWORD PTR [rip + .Lfloat13]
	mov r8, 5
	movsd xmm4, QWORD PTR [rip + .Lfloat14]
	mov r9, 6
	movsd xmm5, QWORD PTR [rip + .Lfloat15]
	mov QWORD PTR [rsp], 70
	movsd xmm6, QWORD PTR [rip + .Lfloat16]
	mov QWORD PTR [rsp + 8], 8
	movsd xmm7, QWORD PTR [rip + .Lfloat17]
	movsd xmm10, QWORD PTR [rip + .Lfloat18]
	movsd QWORD PTR [rsp + 16], xmm10
	call "arkoi_mixed"
	add rsp, 32
	movsd xmm8, xmm0
	# $98.0 @bool = neq @f64 $96.0, 252.5
	.loc 1 8 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat19]
	setne al
	setp r10b
	or al, r10b
	# if $98.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 1
	# arg @s32 2
	# arg @s32 3
	# arg @s32 4
	# arg @s32 5
	# arg @s32 6
	# arg @s32 -7
	# arg @u32 300
	# arg @bool 1
	# arg @s32 -70000
	# $120.0 @s32 = call[arkoi] small_types, 10
	.loc 1 10 0
	sub rsp, 32
	mov edi, 1
	mov esi, 2
	mov edx, 3
	mov ecx, 4
	mov r8d, 5
	mov r9d, 6
	mov BYTE PTR [rsp], -7
	mov WORD PTR [rsp + 8], 300
	mov BYTE PTR [rsp + 16], 1
	mov DWORD PTR [rsp + 24], -70000
	call "arkoi_small_types"
	add rsp, 32
	# $122.0 @bool = neq @s32 $120.0, -69707
	.loc 1 10 0
	cmp eax, -69707
	setne al
	# if $122.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @f32 1
	# arg @f32 2
	# arg @f32 3
	# arg @f32 4
	# arg @f32 5
	# arg @f32 6
	# arg @f32 7
	# arg @f32 8
	# arg @f32 9.5
	# arg @f32 0.5
	# $144.0 @f32 = call[arkoi] single_precision, 10
	.loc 1 12 0
	sub rsp, 16
	movss xmm0, DWORD PTR [rip + .Lfloat20]
	movss xmm1, DWORD PTR [rip + .Lfloat21]
	movss xmm2, DWORD PTR [rip + .Lfloat22]
	movss xmm3, DWORD PTR [rip + .Lfloat23]
	movss xmm4, DWORD PTR [rip + .Lfloat24]
	movss xmm5, DWORD PTR [rip + .Lfloat25]
	movss xmm6, DWORD PTR [rip + .Lfloat26]
	movss xmm7, DWORD PTR [rip + .Lfloat27]
	movss xmm10, DWORD PTR [rip + .Lfloat28]
	movss DWORD PTR [rsp], xmm10
	movss xmm10, DWORD PTR [rip + .Lfloat29]
	movss DWORD PTR [rsp + 8], xmm10
	call "arkoi_single_precision"
	add rsp, 16
	movss xmm8, xmm0
	# $146.0 @bool = neq @f32 $144.0, 9
	.loc 1 12 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat30]
	setne al
	setp r10b
	or al, r10b
	# if $146.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @u64 1
	# arg @u64 2
	# arg @u64 3
	# arg @u64 4
	# arg @u64 5
	# arg @u64 6
	# arg @u64 9223372036854775807
	# $162.0 @u64 = call[arkoi] wide_constant, 7
	.loc 1 14 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov r10, 9223372036854775807
	mov QWORD PTR [rsp], r10
	call "arkoi_wide_constant"
	add rsp, 16
	# $164.0 @bool = neq @u64 $162.0, 9223372036854775807
	.loc 1 14 0
	mov r11, 9223372036854775807
	cmp rax, r11
	setne al
	# if $164.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $182.0 @s64 = call[arkoi] unused, 8
	.loc 1 16 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_unused"
	add rsp, 16
	# $184.0 @bool = neq @s64 $182.0, 1
	.loc 1 16 0
	cmp rax, 1
	setne al
	# if $184.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @s64 5
	# $188.0 @s64 = call[arkoi] nested, 1
	.loc 1 18 0
	mov rdi, 5
	call "arkoi_nested"
	# $190.0 @bool = neq @s64 $188.0, 47
	.loc 1 18 0
	cmp rax, 47
	setne al
	# if $190.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# arg @s64 8
	# $208.0 @s64 = call[arkoi] reversed, 8
	.loc 1 20 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	mov QWORD PTR [rsp + 8], 8
	call "arkoi_reversed"
	add rsp, 16
	# $210.0 @bool = neq @s64 $208.0, 87654321
	.loc 1 20 0
	cmp rax, 87654321
	setne al
	# if $210.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# arg @s64 5
	# arg @s64 0
	# arg @s64 0
	# arg @s64 0
	# arg @s64 0
	# arg @s64 0
	# arg @s64 1
	# arg @s64 10
	# $228.0 @s64 = call[arkoi] countdown, 8
	.loc 1 22 0
	sub rsp, 16
	mov rdi, 5
	mov rsi, 0
	mov rdx, 0
	mov rcx, 0
	mov r8, 0
	mov r9, 0
	mov QWORD PTR [rsp], 1
	mov QWORD PTR [rsp + 8], 10
	call "arkoi_countdown"
	add rsp, 16
	# $230.0 @bool = neq @s64 $228.0, 60
	.loc 1 22 0
	cmp rax, 60
	setne al
	# if $230.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 100
	# arg @s64 200
	# $248.0 @s64 = call[arkoi] across_calls, 8
	.loc 1 24 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 100
	mov QWORD PTR [rsp + 8], 200
	call "arkoi_across_calls"
	add rsp, 16
	# $250.0 @bool = neq @s64 $248.0, 307
	.loc 1 24 0
	cmp rax, 307
	setne al
	# if $250.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 7
	# $266.0 @s64 = call[arkoi] overwritten, 7
	.loc 1 26 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], 7
	call "arkoi_overwritten"
	add rsp, 16
	# $268.0 @bool = neq @s64 $266.0, 21
	.loc 1 26 0
	cmp rax, 21
	setne al
	# if $268.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# $01.0 @s32 = 0
	.loc 1 28 0
	mov eax, 0
	# $01.13 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.13
	leave
	ret
.LL38:
	# $01.1 @s32 = 13
	.loc 1 27 0
	mov eax, 13
	# $01.13 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL35:
	# $01.2 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.13 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL32:
	# $01.3 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.13 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL29:
	# $01.4 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.13 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL26:
	# $01.5 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.13 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL23:
	# $01.6 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.13 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL20:
	# $01.7 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.13 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL17:
	# $01.8 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.13 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL14:
	# $01.9 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.13 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL11:
	# $01.10 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.13 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL8:
	# $01.11 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.13 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL5:
	# $01.12 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.13 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL2:
	# $01.14 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.13 @s32 = $01.14
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_seven_integers"
.type "arkoi_seven_integers", @function
"arkoi_seven_integers":
	enter 0, 0
	# $08.0 @s64 = $g.0
	mov rax, QWORD PTR [rbp + 16]
	# ret $08.0
	leave
	ret
.size "arkoi_seven_integers", .-"arkoi_seven_integers"

.global "arkoi_eight_integers"
.type "arkoi_eight_integers", @function
"arkoi_eight_integers":
	enter 0, 0
	# $08.0 @s32 = $g.0
	mov ecx, DWORD PTR [rbp + 16]
	# $09.0 @s32 = $h.0
	mov eax, DWORD PTR [rbp + 24]
	# $12.0 @s32 = sub @s32 $08.0, $09.0
	.loc 1 34 0
	mov r10d, ecx
	sub r10d, eax
	mov eax, r10d
	# ret $12.0
	leave
	ret
.size "arkoi_eight_integers", .-"arkoi_eight_integers"

.global "arkoi_nine_floats"
.type "arkoi_nine_floats", @function
"arkoi_nine_floats":
	enter 0, 0
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $10.0 @f64 = $i.0
	movsd xmm8, QWORD PTR [rbp + 16]
	# $13.0 @f64 = add @f64 $02.0, $10.0
	.loc 1 37 0
	movsd xmm10, xmm9
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $13.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_nine_floats", .-"arkoi_nine_floats"

.global "arkoi_mixed"
.type "arkoi_mixed", @function
"arkoi_mixed":
	enter 64, 0
	# $02.0 @s64 = $a.0
	mov QWORD PTR [rbp - 8], rdi
	# $03.0 @f64 = $b.0
	movsd QWORD PTR [rbp - 16], xmm0
	# $04.0 @s64 = $c.0
	mov QWORD PTR [rbp - 24], rsi
	# $05.0 @f64 = $d.0
	movsd xmm14, xmm1
	# $06.0 @s64 = $e.0
	mov QWORD PTR [rbp - 32], rdx
	# $07.0 @f64 = $f.0
	movsd QWORD PTR [rbp - 40], xmm2
	# $08.0 @s64 = $g.0
	mov QWORD PTR [rbp - 48], rcx
	# $09.0 @f64 = $h.0
	movsd QWORD PTR [rbp - 56], xmm3
	# $10.0 @s64 = $i.0
	mov rdi, r8
	# $11.0 @f64 = $j.0
	movsd xmm15, xmm4
	# $12.0 @s64 = $k.0
	mov rsi, r9
	# $13.0 @f64 = $l.0
	movsd xmm12, xmm5
	# $14.0 @s64 = $m.0
	mov rax, QWORD PTR [rbp + 16]
	# $15.0 @f64 = $n.0
	movsd xmm13, xmm6
	# $16.0 @s64 = $o.0
	mov rcx, QWORD PTR [rbp + 24]
	# $17.0 @f64 = $p.0
	movsd xmm8, xmm7
	# $18.0 @f64 = $q.0
	movsd xmm9, QWORD PTR [rbp + 32]
	# $22.0 @s64 = add @s64 $02.0, $04.0
	.loc 1 40 0
	mov r10, QWORD PTR [rbp - 8]
	add r10, QWORD PTR [rbp - 24]
	mov rdx, r10
	# $24.0 @s64 = add @s64 $22.0, $06.0
	add rdx, QWORD PTR [rbp - 32]
	# $26.0 @s64 = add @s64 $24.0, $08.0
	add rdx, QWORD PTR [rbp - 48]
	# $28.0 @s64 = add @s64 $26.0, $10.0
	add rdx, rdi
	# $30.0 @s64 = add @s64 $28.0, $12.0
	add rdx, rsi
	# $33.0 @s64 = mul @s64 $14.0, 1
	imul rax, 1
	# $34.0 @s64 = add @s64 $30.0, $33.0
	mov r10, rdx
	add r10, rax
	mov rax, r10
	# $36.0 @s64 = add @s64 $34.0, $16.0
	add rax, rcx
	# $40.0 @f64 = add @f64 $03.0, $05.0
	.loc 1 41 0
	movsd xmm10, QWORD PTR [rbp - 16]
	addsd xmm10, xmm14
	movsd xmm14, xmm10
	# $42.0 @f64 = add @f64 $40.0, $07.0
	addsd xmm14, QWORD PTR [rbp - 40]
	# $44.0 @f64 = add @f64 $42.0, $09.0
	addsd xmm14, QWORD PTR [rbp - 56]
	# $46.0 @f64 = add @f64 $44.0, $11.0
	addsd xmm14, xmm15
	# $48.0 @f64 = add @f64 $46.0, $13.0
	movsd xmm10, xmm14
	addsd xmm10, xmm12
	movsd xmm12, xmm10
	# $50.0 @f64 = add @f64 $48.0, $15.0
	addsd xmm12, xmm13
	# $52.0 @f64 = add @f64 $50.0, $17.0
	movsd xmm10, xmm12
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $37.0 @f64 = $52.0
	# $55.0 @bool = neq @s64 $36.0, 99
	.loc 1 42 0
	cmp rax, 99
	setne al
	# if $55.0 then L49 else L50
	test al, al
	jnz .LL49
	jmp .LL50
.LL50:
	# $59.0 @f64 = add @f64 $37.0, $18.0
	.loc 1 44 0
	addsd xmm8, xmm9
	# $61.0 @f64 = add @f64 $59.0, 99
	addsd xmm8, QWORD PTR [rip + .Lfloat31]
	# $63.0 @f64 = add @f64 $61.0, 23
	addsd xmm8, QWORD PTR [rip + .Lfloat32]
	# $01.0 @f64 = $63.0
	# $01.1 @f64 = $01.0
	# goto L48
	jmp .LL48
.LL48:
	# ret $01.1
	movsd xmm0, xmm8
	leave
	ret
.LL49:
	# $01.2 @f64 = 0
	.loc 1 43 0
	movsd xmm8, QWORD PTR [rip + .Lfloat33]
	# $01.1 @f64 = $01.2
	# goto L48
	jmp .LL48
.size "arkoi_mixed", .-"arkoi_mixed"

.global "arkoi_small_types"
.type "arkoi_small_types", @function
"arkoi_small_types":
	enter 0, 0
	# $08.0 @s8 = $g.0
	mov dl, BYTE PTR [rbp + 16]
	# $09.0 @u16 = $h.0
	mov ax, WORD PTR [rbp + 24]
	# $10.0 @bool = $i.0
	mov cl, BYTE PTR [rbp + 32]
	# $11.0 @s32 = $j.0
	mov esi, DWORD PTR [rbp + 40]
	# $14.0 @s32 = cast @s8 $08.0
	.loc 1 47 0
	movsx edx, dl
	# $12.0 @s32 = $14.0
	# $17.0 @s32 = cast @u16 $09.0
	.loc 1 48 0
	movzx eax, ax
	# $15.0 @s32 = $17.0
	# if $10.0 then L54 else L55
	.loc 1 49 0
	test cl, cl
	jnz .LL54
	jmp .LL55
.LL55:
	# $01.0 @s32 = 0
	.loc 1 51 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L53
	jmp .LL53
.LL53:
	# ret $01.1
	leave
	ret
.LL54:
	# $21.0 @s32 = add @s32 $12.0, $15.0
	.loc 1 50 0
	mov r10d, edx
	add r10d, eax
	mov eax, r10d
	# $23.0 @s32 = add @s32 $21.0, $11.0
	add eax, esi
	# $01.2 @s32 = $23.0
	# $01.1 @s32 = $01.2
	# goto L53
	jmp .LL53
.size "arkoi_small_types", .-"arkoi_small_types"

.global "arkoi_single_precision"
.type "arkoi_single_precision", @function
"arkoi_single_precision":
	enter 0, 0
	# $10.0 @f32 = $i.0
	movss xmm9, DWORD PTR [rbp + 16]
	# $11.0 @f32 = $j.0
	movss xmm8, DWORD PTR [rbp + 24]
	# $14.0 @f32 = sub @f32 $10.0, $11.0
	.loc 1 54 0
	movss xmm10, xmm9
	subss xmm10, xmm8
	movss xmm8, xmm10
	# ret $14.0
	movss xmm0, xmm8
	leave
	ret
.size "arkoi_single_precision", .-"arkoi_single_precision"

.global "arkoi_wide_constant"
.type "arkoi_wide_constant", @function
"arkoi_wide_constant":
	enter 0, 0
	# $08.0 @u64 = $g.0
	mov rax, QWORD PTR [rbp + 16]
	# ret $08.0
	leave
	ret
.size "arkoi_wide_constant", .-"arkoi_wide_constant"

.global "arkoi_unused"
.type "arkoi_unused", @function
"arkoi_unused":
	enter 0, 0
	# $02.0 @s64 = $a.0
	mov rax, rdi
	# ret $02.0
	leave
	ret
.size "arkoi_unused", .-"arkoi_unused"

.global "arkoi_nested"
.type "arkoi_nested", @function
"arkoi_nested":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	mov rbx, rdi
	# $18.0 @s64 = add @s64 $02.0, 37
	.loc 1 63 0
	mov r10, rbx
	add r10, 37
	mov rax, r10
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 $18.0
	# $26.0 @s64 = call[arkoi] seven_integers, 7
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], rax
	call "arkoi_seven_integers"
	add rsp, 16
	# arg @s64 1
	# arg @s64 2
	# arg @s64 3
	# arg @s64 4
	# arg @s64 5
	# arg @s64 6
	# arg @s64 $26.0
	# $34.0 @s64 = call[arkoi] seven_integers, 7
	.loc 1 63 0
	sub rsp, 16
	mov rdi, 1
	mov rsi, 2
	mov rdx, 3
	mov rcx, 4
	mov r8, 5
	mov r9, 6
	mov QWORD PTR [rsp], rax
	call "arkoi_seven_integers"
	add rsp, 16
	# $35.0 @s64 = add @s64 $02.0, $34.0
	.loc 1 63 0
	mov r10, rbx
	add r10, rax
	mov rax, r10
	# ret $35.0
	pop rbx
	leave
	ret
.size "arkoi_nested", .-"arkoi_nested"

.global "arkoi_reversed"
.type "arkoi_reversed", @function
"arkoi_reversed":
	enter 32, 0
	# $02.0 @s64 = $a.0
	mov QWORD PTR [rbp - 8], rdi
	# $03.0 @s64 = $b.0
	mov QWORD PTR [rbp - 16], rsi
	# $04.0 @s64 = $c.0
	mov QWORD PTR [rbp - 24], rdx
	# $05.0 @s64 = $d.0
	mov rax, rcx
	# $06.0 @s64 = $e.0
	mov rcx, r8
	# $07.0 @s64 = $f.0
	mov rdx, r9
	# $08.0 @s64 = $g.0
	mov rsi, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rdi, QWORD PTR [rbp + 24]
	# arg @s64 $09.0
	# arg @s64 $08.0
	# arg @s64 $07.0
	# arg @s64 $06.0
	# arg @s64 $05.0
	# arg @s64 $04.0
	# arg @s64 $03.0
	# arg @s64 $02.0
	# $26.0 @s64 = call[arkoi] in_order, 8
	.loc 1 66 0
	sub rsp, 16
	mov r8, rax
	mov r9, QWORD PTR [rbp - 24]
	mov r10, QWORD PTR [rbp - 16]
	mov QWORD PTR [rsp], r10
	mov r10, QWORD PTR [rbp - 8]
	mov QWORD PTR [rsp + 8], r10
	call "arkoi_in_order"
	add rsp, 16
	# ret $26.0
	leave
	ret
.size "arkoi_reversed", .-"arkoi_reversed"

.global "arkoi_in_order"
.type "arkoi_in_order", @function
"arkoi_in_order":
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
	mov rcx, r8
	# $07.0 @s64 = $f.0
	mov r8, r9
	# $08.0 @s64 = $g.0
	mov rdi, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov rdx, QWORD PTR [rbp + 24]
	# $12.0 @s64 = mul @s64 $02.0, 10000000
	.loc 1 69 0
	mov r10, rax
	imul r10, 10000000
	mov r9, r10
	# $15.0 @s64 = mul @s64 $03.0, 1000000
	mov r10, QWORD PTR [rbp - 8]
	imul r10, 1000000
	mov rax, r10
	# $16.0 @s64 = add @s64 $12.0, $15.0
	mov r10, r9
	add r10, rax
	mov rax, r10
	# $19.0 @s64 = mul @s64 $04.0, 100000
	mov r10, QWORD PTR [rbp - 16]
	imul r10, 100000
	mov r9, r10
	# $20.0 @s64 = add @s64 $16.0, $19.0
	mov r10, rax
	add r10, r9
	mov r9, r10
	# $23.0 @s64 = mul @s64 $05.0, 10000
	mov r10, rsi
	imul r10, 10000
	mov rax, r10
	# $24.0 @s64 = add @s64 $20.0, $23.0
	mov r10, r9
	add r10, rax
	mov rax, r10
	# $27.0 @s64 = mul @s64 $06.0, 1000
	imul rcx, 1000
	# $28.0 @s64 = add @s64 $24.0, $27.0
	mov r10, rax
	add r10, rcx
	mov rcx, r10
	# $31.0 @s64 = mul @s64 $07.0, 100
	mov r10, r8
	imul r10, 100
	mov rax, r10
	# $32.0 @s64 = add @s64 $28.0, $31.0
	mov r10, rcx
	add r10, rax
	mov rax, r10
	# $35.0 @s64 = mul @s64 $08.0, 10
	mov r10, rdi
	imul r10, 10
	mov rcx, r10
	# $36.0 @s64 = add @s64 $32.0, $35.0
	add rax, rcx
	# $38.0 @s64 = add @s64 $36.0, $09.0
	add rax, rdx
	# ret $38.0
	leave
	ret
.size "arkoi_in_order", .-"arkoi_in_order"

.global "arkoi_countdown"
.type "arkoi_countdown", @function
"arkoi_countdown":
	enter 16, 0
	# $02.0 @s64 = $n.0
	mov rax, rdi
	# $03.0 @s64 = $b.0
	mov QWORD PTR [rbp - 8], rsi
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	# $06.0 @s64 = $e.0
	# $07.0 @s64 = $f.0
	# $08.0 @s64 = $step.0
	mov r10, QWORD PTR [rbp + 16]
	mov QWORD PTR [rbp - 16], r10
	# $09.0 @s64 = $sum.0
	mov rdi, QWORD PTR [rbp + 24]
	# $12.0 @bool = equ @s64 $02.0, 0
	.loc 1 72 0
	cmp rax, 0
	sete sil
	# if $12.0 then L71 else L72
	test sil, sil
	jnz .LL71
	jmp .LL72
.LL72:
	# $16.0 @s64 = sub @s64 $02.0, $08.0
	.loc 1 74 0
	mov r10, rax
	sub r10, QWORD PTR [rbp - 16]
	mov rsi, r10
	# $25.0 @s64 = add @s64 $09.0, 10
	mov r10, rdi
	add r10, 10
	mov rax, r10
	# arg @s64 $16.0
	# arg @s64 $03.0
	# arg @s64 $04.0
	# arg @s64 $05.0
	# arg @s64 $06.0
	# arg @s64 $07.0
	# arg @s64 $08.0
	# arg @s64 $25.0
	# $34.0 @s64 = call[arkoi] countdown, 8
	sub rsp, 16
	mov rdi, rsi
	mov rsi, QWORD PTR [rbp - 8]
	mov r10, QWORD PTR [rbp - 16]
	mov QWORD PTR [rsp], r10
	mov QWORD PTR [rsp + 8], rax
	call "arkoi_countdown"
	add rsp, 16
	# $01.0 @s64 = $34.0
	.loc 1 74 0
	# $01.1 @s64 = $01.0
	# goto L70
	jmp .LL70
.LL70:
	# ret $01.1
	leave
	ret
.LL71:
	# $01.2 @s64 = $09.0
	.loc 1 73 0
	mov rax, rdi
	# $01.1 @s64 = $01.2
	# goto L70
	jmp .LL70
.size "arkoi_countdown", .-"arkoi_countdown"

.global "arkoi_across_calls"
.type "arkoi_across_calls", @function
"arkoi_across_calls":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	# $06.0 @s64 = $e.0
	mov rax, r8
	# $07.0 @s64 = $f.0
	# $08.0 @s64 = $g.0
	mov rbx, QWORD PTR [rbp + 16]
	# $09.0 @s64 = $h.0
	mov r12, QWORD PTR [rbp + 24]
	# arg @s64 $02.0
	# arg @s64 $03.0
	# arg @s64 $04.0
	# arg @s64 $05.0
	# arg @s64 $06.0
	# arg @s64 $07.0
	# arg @s64 7
	# $25.0 @s64 = call[arkoi] seven_integers, 7
	.loc 1 77 0
	sub rsp, 16
	mov r8, rax
	mov QWORD PTR [rsp], 7
	call "arkoi_seven_integers"
	add rsp, 16
	# $28.0 @s64 = add @s64 $25.0, $08.0
	.loc 1 78 0
	add rax, rbx
	# $30.0 @s64 = add @s64 $28.0, $09.0
	add rax, r12
	# ret $30.0
	pop r12
	pop rbx
	leave
	ret
.size "arkoi_across_calls", .-"arkoi_across_calls"

.global "arkoi_overwritten"
.type "arkoi_overwritten", @function
"arkoi_overwritten":
	enter 8, 0
	push rbx
	# $02.0 @s64 = $a.0
	# $03.0 @s64 = $b.0
	mov rax, rsi
	# $04.0 @s64 = $c.0
	# $05.0 @s64 = $d.0
	# $06.0 @s64 = $e.0
	# $07.0 @s64 = $f.0
	# $08.0 @s64 = $g.0
	mov rsi, QWORD PTR [rbp + 16]
	# $11.0 @s64 = mul @s64 $08.0, 2
	.loc 1 81 0
	mov r10, rsi
	imul r10, 2
	mov rbx, r10
	# arg @s64 $02.0
	# arg @s64 $03.0
	# arg @s64 $04.0
	# arg @s64 $05.0
	# arg @s64 $06.0
	# arg @s64 $07.0
	# arg @s64 7
	# $27.0 @s64 = call[arkoi] seven_integers, 7
	.loc 1 82 0
	sub rsp, 16
	mov rsi, rax
	mov QWORD PTR [rsp], 7
	call "arkoi_seven_integers"
	add rsp, 16
	# $28.0 @s64 = add @s64 $11.0, $27.0
	.loc 1 82 0
	mov r10, rbx
	add r10, rax
	mov rax, r10
	# ret $28.0
	pop rbx
	leave
	ret
.size "arkoi_overwritten", .-"arkoi_overwritten"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	2
	.Lfloat2: .double	3
	.Lfloat3: .double	4
	.Lfloat4: .double	5
	.Lfloat5: .double	6
	.Lfloat6: .double	7
	.Lfloat7: .double	8
	.Lfloat8: .double	9.5
	.Lfloat9: .double	10.5
	.Lfloat10: .double	1.5
	.Lfloat11: .double	2.5
	.Lfloat12: .double	3.5
	.Lfloat13: .double	4.5
	.Lfloat14: .double	5.5
	.Lfloat15: .double	6.5
	.Lfloat16: .double	7.5
	.Lfloat17: .double	8.5
	.Lfloat18: .double	90.5
	.Lfloat19: .double	252.5
	.Lfloat20: .float	1
	.Lfloat21: .float	2
	.Lfloat22: .float	3
	.Lfloat23: .float	4
	.Lfloat24: .float	5
	.Lfloat25: .float	6
	.Lfloat26: .float	7
	.Lfloat27: .float	8
	.Lfloat28: .float	9.5
	.Lfloat29: .float	0.5
	.Lfloat30: .float	9
	.Lfloat31: .double	99
	.Lfloat32: .double	23
	.Lfloat33: .double	0
