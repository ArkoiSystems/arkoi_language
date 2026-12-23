.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/reserved_names.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @f64 = call[arkoi] rax, 0
	.loc 1 2 0
	call "arkoi_rax"
	movsd xmm8, xmm0
	# $04.0 @bool = neq @f64 $02.0, 0.5
	.loc 1 2 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat0]
	setne al
	setp r10b
	or al, r10b
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @f64 = call[arkoi] xmm0, 0
	.loc 1 4 0
	call "arkoi_xmm0"
	movsd xmm8, xmm0
	# $08.0 @bool = neq @f64 $06.0, 1.5
	.loc 1 4 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @f64 = call[arkoi] offset, 0
	.loc 1 6 0
	call "arkoi_offset"
	movsd xmm8, xmm0
	# $12.0 @bool = neq @f64 $10.0, 2.5
	.loc 1 6 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	setne al
	setp r10b
	or al, r10b
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @f64 = call[arkoi] byte, 0
	.loc 1 8 0
	call "arkoi_byte"
	movsd xmm8, xmm0
	# $16.0 @bool = neq @f64 $14.0, 3.5
	.loc 1 8 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $18.0 @f64 = call[arkoi] xor, 0
	.loc 1 10 0
	call "arkoi_xor"
	movsd xmm8, xmm0
	# $20.0 @bool = neq @f64 $18.0, 4.5
	.loc 1 10 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat4]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $22.0 @f64 = call[arkoi] mod, 0
	.loc 1 12 0
	call "arkoi_mod"
	movsd xmm8, xmm0
	# $24.0 @bool = neq @f64 $22.0, 5.5
	.loc 1 12 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $24.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $26.0 @f64 = call[arkoi] _start, 0
	.loc 1 14 0
	call "arkoi__start"
	movsd xmm8, xmm0
	# $28.0 @bool = neq @f64 $26.0, 6.5
	.loc 1 14 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat6]
	setne al
	setp r10b
	or al, r10b
	# if $28.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $30.0 @f64 = call[arkoi] L1, 0
	.loc 1 16 0
	call "arkoi_L1"
	movsd xmm8, xmm0
	# $32.0 @bool = neq @f64 $30.0, 7.5
	.loc 1 16 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	setne al
	setp r10b
	or al, r10b
	# if $32.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $34.0 @f64 = call[arkoi] float0, 0
	.loc 1 18 0
	call "arkoi_float0"
	movsd xmm8, xmm0
	# $36.0 @bool = neq @f64 $34.0, 8.5
	.loc 1 18 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat8]
	setne al
	setp r10b
	or al, r10b
	# if $36.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $38.0 @f64 = call[arkoi] arkoi_rax, 0
	.loc 1 20 0
	call "arkoi_arkoi_rax"
	movsd xmm8, xmm0
	# $40.0 @bool = neq @f64 $38.0, 9.5
	.loc 1 20 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $40.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# $01.0 @s32 = 0
	.loc 1 22 0
	mov eax, 0
	# $01.10 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.10
	leave
	ret
.LL29:
	# $01.1 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.10 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL26:
	# $01.2 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.10 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $01.3 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.10 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL20:
	# $01.4 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.10 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL17:
	# $01.5 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.10 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL14:
	# $01.6 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.10 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL11:
	# $01.7 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.10 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL8:
	# $01.8 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.10 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL5:
	# $01.9 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.10 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# $01.11 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.10 @s32 = $01.11
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_rax"
.type "arkoi_rax", @function
"arkoi_rax":
	# ret 0.5
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	ret
.size "arkoi_rax", .-"arkoi_rax"

.global "arkoi_xmm0"
.type "arkoi_xmm0", @function
"arkoi_xmm0":
	# ret 1.5
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	ret
.size "arkoi_xmm0", .-"arkoi_xmm0"

.global "arkoi_offset"
.type "arkoi_offset", @function
"arkoi_offset":
	# ret 2.5
	movsd xmm0, QWORD PTR [rip + .Lfloat12]
	ret
.size "arkoi_offset", .-"arkoi_offset"

.global "arkoi_byte"
.type "arkoi_byte", @function
"arkoi_byte":
	# ret 3.5
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	ret
.size "arkoi_byte", .-"arkoi_byte"

.global "arkoi_xor"
.type "arkoi_xor", @function
"arkoi_xor":
	# ret 4.5
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	ret
.size "arkoi_xor", .-"arkoi_xor"

.global "arkoi_mod"
.type "arkoi_mod", @function
"arkoi_mod":
	# ret 5.5
	movsd xmm0, QWORD PTR [rip + .Lfloat15]
	ret
.size "arkoi_mod", .-"arkoi_mod"

.global "arkoi__start"
.type "arkoi__start", @function
"arkoi__start":
	# ret 6.5
	movsd xmm0, QWORD PTR [rip + .Lfloat16]
	ret
.size "arkoi__start", .-"arkoi__start"

.global "arkoi_L1"
.type "arkoi_L1", @function
"arkoi_L1":
	# ret 7.5
	movsd xmm0, QWORD PTR [rip + .Lfloat17]
	ret
.size "arkoi_L1", .-"arkoi_L1"

.global "arkoi_float0"
.type "arkoi_float0", @function
"arkoi_float0":
	# ret 8.5
	movsd xmm0, QWORD PTR [rip + .Lfloat18]
	ret
.size "arkoi_float0", .-"arkoi_float0"

.global "arkoi_arkoi_rax"
.type "arkoi_arkoi_rax", @function
"arkoi_arkoi_rax":
	# ret 9.5
	movsd xmm0, QWORD PTR [rip + .Lfloat19]
	ret
.size "arkoi_arkoi_rax", .-"arkoi_arkoi_rax"

.section .data
	.Lfloat0: .double	0.5
	.Lfloat1: .double	1.5
	.Lfloat2: .double	2.5
	.Lfloat3: .double	3.5
	.Lfloat4: .double	4.5
	.Lfloat5: .double	5.5
	.Lfloat6: .double	6.5
	.Lfloat7: .double	7.5
	.Lfloat8: .double	8.5
	.Lfloat9: .double	9.5
	.Lfloat10: .double	0.5
	.Lfloat11: .double	1.5
	.Lfloat12: .double	2.5
	.Lfloat13: .double	3.5
	.Lfloat14: .double	4.5
	.Lfloat15: .double	5.5
	.Lfloat16: .double	6.5
	.Lfloat17: .double	7.5
	.Lfloat18: .double	8.5
	.Lfloat19: .double	9.5
