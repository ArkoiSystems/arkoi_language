.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/calculation_registers.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 3
	.loc 1 2 0
	mov eax, 3
	# arg @s32 3
	# $04.0 @s32 = call[arkoi] reversed_difference, 1
	mov edi, 3
	call "arkoi_reversed_difference"
	# $05.0 @s32 = 7
	.loc 1 2 0
	mov ecx, 7
	# $06.0 @bool = neq @s32 $04.0, 7
	cmp eax, 7
	# if $06.0 then L2 else L4
	jne .LL2
.LL4:
	# $08.0 @s32 = 21
	.loc 1 4 0
	mov eax, 21
	# arg @s32 21
	# $10.0 @s32 = call[arkoi] doubled, 1
	mov edi, 21
	call "arkoi_doubled"
	mov ecx, eax
	# $11.0 @s32 = 42
	.loc 1 4 0
	mov eax, 42
	# $12.0 @bool = neq @s32 $10.0, 42
	cmp ecx, 42
	# if $12.0 then L5 else L7
	jne .LL5
.LL7:
	# $14.0 @s32 = 5
	.loc 1 6 0
	mov eax, 5
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] tripled, 1
	mov edi, 5
	call "arkoi_tripled"
	# $17.0 @s32 = 15
	.loc 1 6 0
	mov ecx, 15
	# $18.0 @bool = neq @s32 $16.0, 15
	cmp eax, 15
	# if $18.0 then L8 else L10
	jne .LL8
.LL10:
	# $20.0 @f64 = 0.5
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# arg @f64 0.5
	# $22.0 @f64 = call[arkoi] reversed_difference_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "arkoi_reversed_difference_f64"
	movsd xmm8, xmm0
	# $23.0 @f64 = 1
	.loc 1 8 0
	movsd xmm9, QWORD PTR [rip + .Lfloat2]
	# $24.0 @bool = neq @f64 $22.0, 1
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	# if $24.0 then L11 else L13
	jp .LL11
	jne .LL11
.LL13:
	# $26.0 @f64 = 1.25
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# arg @f64 1.25
	# $28.0 @f64 = call[arkoi] doubled_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat5]
	call "arkoi_doubled_f64"
	movsd xmm8, xmm0
	# $29.0 @f64 = 2.5
	.loc 1 10 0
	movsd xmm9, QWORD PTR [rip + .Lfloat6]
	# $30.0 @bool = neq @f64 $28.0, 2.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	# if $30.0 then L14 else L16
	jp .LL14
	jne .LL14
.LL16:
	# $32.0 @f64 = 1.5
	.loc 1 12 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# arg @f64 1.5
	# $34.0 @f64 = call[arkoi] tripled_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat9]
	call "arkoi_tripled_f64"
	movsd xmm8, xmm0
	# $35.0 @f64 = 4.5
	.loc 1 12 0
	movsd xmm9, QWORD PTR [rip + .Lfloat10]
	# $36.0 @bool = neq @f64 $34.0, 4.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat11]
	# if $36.0 then L17 else L19
	jp .LL17
	jne .LL17
.LL19:
	# $38.0 @f64 = 4
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# arg @f64 4
	# $40.0 @f64 = call[arkoi] reversed_quotient_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	call "arkoi_reversed_quotient_f64"
	movsd xmm9, xmm0
	# $41.0 @f64 = 0.25
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $42.0 @bool = neq @f64 $40.0, 0.25
	ucomisd xmm9, QWORD PTR [rip + .Lfloat15]
	# if $42.0 then L20 else L22
	jp .LL20
	jne .LL20
.LL22:
	# $44.0 @u8 = 3
	.loc 1 16 0
	mov al, 3
	# arg @u32 3
	# $46.0 @u8 = call[arkoi] reversed_difference_u8, 1
	mov dil, 3
	call "arkoi_reversed_difference_u8"
	mov cl, al
	# $47.0 @u8 = 7
	.loc 1 16 0
	mov al, 7
	# $48.0 @bool = neq @u8 $46.0, 7
	cmp cl, 7
	# if $48.0 then L23 else L25
	jne .LL23
.LL25:
	# $50.0 @s32 = 0
	.loc 1 18 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
.LL1:
	# $51.0 @s32 = $01.8
	# ret $51.0
	leave
	ret
.LL23:
	# $49.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL20:
	# $43.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.3 @s32 = 6
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.4 @s32 = 5
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.5 @s32 = 4
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.6 @s32 = 3
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.7 @s32 = 2
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.9 @s32 = 1
	mov eax, 1
	# $01.8 @s32 = $01.9
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_reversed_difference"
.type "arkoi_reversed_difference", @function
"arkoi_reversed_difference":
	# $02.0 @s32 = $x.0
	mov ecx, edi
	# $03.0 @s32 = 10
	.loc 1 22 0
	mov eax, 10
	# $04.0 @s32 = $02.0
	mov eax, ecx
	# $05.0 @s32 = sub @s32 10, $04.0
	mov r10d, 10
	sub r10d, eax
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L28 else L29
	jo .LL28
.LL29:
	# $01.0 @s32 = $05.0
	.loc 1 22 0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
.LL28:
	# stop "The difference doesn't fit into @s32"
	.loc 1 22 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 98
	jmp .Lstop
.size "arkoi_reversed_difference", .-"arkoi_reversed_difference"

.global "arkoi_doubled"
.type "arkoi_doubled", @function
"arkoi_doubled":
	# $02.0 @s32 = $x.0
	mov ecx, edi
	# $03.0 @s32 = $02.0
	.loc 1 26 0
	mov eax, ecx
	# $04.0 @s32 = $02.0
	# $05.0 @s32 = add @s32 $03.0, $04.0
	add eax, ecx
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L32 else L33
	jo .LL32
.LL33:
	# $01.0 @s32 = $05.0
	.loc 1 26 0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
.LL32:
	# stop "The sum doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 91
	jmp .Lstop
.size "arkoi_doubled", .-"arkoi_doubled"

.global "arkoi_tripled"
.type "arkoi_tripled", @function
"arkoi_tripled":
	# $02.0 @s32 = $x.0
	mov ecx, edi
	# $03.0 @s32 = 3
	.loc 1 30 0
	mov eax, 3
	# $04.0 @s32 = $02.0
	mov eax, ecx
	# $05.0 @s32 = mul @s32 3, $04.0
	imul eax, 3
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L36 else L37
	jo .LL36
.LL37:
	# $01.0 @s32 = $05.0
	.loc 1 30 0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
.LL36:
	# stop "The product doesn't fit into @s32"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 95
	jmp .Lstop
.size "arkoi_tripled", .-"arkoi_tripled"

.global "arkoi_reversed_difference_f64"
.type "arkoi_reversed_difference_f64", @function
"arkoi_reversed_difference_f64":
	# $02.0 @f64 = $x.0
	movsd xmm9, xmm0
	# $03.0 @f64 = 1.5
	.loc 1 33 0
	movsd xmm8, QWORD PTR [rip + .Lfloat19]
	# $04.0 @f64 = $02.0
	movsd xmm8, xmm9
	# $05.0 @f64 = sub @f64 1.5, $04.0
	movsd xmm10, QWORD PTR [rip + .Lfloat20]
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_reversed_difference_f64", .-"arkoi_reversed_difference_f64"

.global "arkoi_doubled_f64"
.type "arkoi_doubled_f64", @function
"arkoi_doubled_f64":
	# $02.0 @f64 = $x.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 36 0
	movsd xmm8, xmm9
	# $04.0 @f64 = $02.0
	# $05.0 @f64 = add @f64 $03.0, $04.0
	addsd xmm8, xmm9
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_doubled_f64", .-"arkoi_doubled_f64"

.global "arkoi_tripled_f64"
.type "arkoi_tripled_f64", @function
"arkoi_tripled_f64":
	# $02.0 @f64 = $x.0
	movsd xmm9, xmm0
	# $03.0 @f64 = 3
	.loc 1 39 0
	movsd xmm8, QWORD PTR [rip + .Lfloat21]
	# $04.0 @f64 = $02.0
	movsd xmm8, xmm9
	# $05.0 @f64 = mul @f64 3, $04.0
	mulsd xmm8, QWORD PTR [rip + .Lfloat22]
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_tripled_f64", .-"arkoi_tripled_f64"

.global "arkoi_reversed_quotient_f64"
.type "arkoi_reversed_quotient_f64", @function
"arkoi_reversed_quotient_f64":
	# $02.0 @f64 = $x.0
	movsd xmm9, xmm0
	# $03.0 @f64 = 1
	.loc 1 42 0
	movsd xmm8, QWORD PTR [rip + .Lfloat23]
	# $04.0 @f64 = $02.0
	movsd xmm8, xmm9
	# $05.0 @f64 = div @f64 1, $04.0
	movsd xmm10, QWORD PTR [rip + .Lfloat24]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_reversed_quotient_f64", .-"arkoi_reversed_quotient_f64"

.global "arkoi_reversed_difference_u8"
.type "arkoi_reversed_difference_u8", @function
"arkoi_reversed_difference_u8":
	# $02.0 @u8 = $x.0
	mov cl, dil
	# $03.0 @u8 = 10
	.loc 1 45 0
	mov al, 10
	# $04.0 @u8 = $02.0
	mov al, cl
	# $05.0 @u8 = sub @u8 10, $04.0
	mov r10b, 10
	sub r10b, al
	mov al, r10b
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L48 else L49
	jc .LL48
.LL49:
	# $01.0 @u8 = $05.0
	.loc 1 45 0
	# $07.0 @u8 = $01.0
	# ret $07.0
	ret
.LL48:
	# stop "The difference doesn't fit into @u8"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 97
	jmp .Lstop
.size "arkoi_reversed_difference_u8", .-"arkoi_reversed_difference_u8"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	0.5
	.Lfloat1: .double	0.5
	.Lfloat2: .double	1
	.Lfloat3: .double	1
	.Lfloat4: .double	1.25
	.Lfloat5: .double	1.25
	.Lfloat6: .double	2.5
	.Lfloat7: .double	2.5
	.Lfloat8: .double	1.5
	.Lfloat9: .double	1.5
	.Lfloat10: .double	4.5
	.Lfloat11: .double	4.5
	.Lfloat12: .double	4
	.Lfloat13: .double	4
	.Lfloat14: .double	0.25
	.Lfloat15: .double	0.25
	.Lfloat19: .double	1.5
	.Lfloat20: .double	1.5
	.Lfloat21: .double	3
	.Lfloat22: .double	3
	.Lfloat23: .double	1
	.Lfloat24: .double	1
.section .rodata
	.Ltext16: .string	"arkoi_language/e2e/programs/calculation_registers.ark:22:12: The difference doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/calculation_registers.ark:26:12: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/calculation_registers.ark:30:12: The product doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/calculation_registers.ark:45:12: The difference doesn't fit into @u8\012"
