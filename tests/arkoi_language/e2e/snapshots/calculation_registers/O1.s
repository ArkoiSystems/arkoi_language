.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/calculation_registers.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 3
	# $04.0 @s32 = call[arkoi] reversed_difference, 1
	.loc 1 2 0
	mov edi, 3
	call "arkoi_reversed_difference"
	# $06.0 @bool = neq @s32 $04.0, 7
	.loc 1 2 0
	cmp eax, 7
	# if $06.0 then L2 else L4
	jne .LL2
.LL4:
	# arg @s32 21
	# $10.0 @s32 = call[arkoi] doubled, 1
	.loc 1 4 0
	mov edi, 21
	call "arkoi_doubled"
	# $12.0 @bool = neq @s32 $10.0, 42
	.loc 1 4 0
	cmp eax, 42
	# if $12.0 then L5 else L7
	jne .LL5
.LL7:
	# arg @s32 5
	# $16.0 @s32 = call[arkoi] tripled, 1
	.loc 1 6 0
	mov edi, 5
	call "arkoi_tripled"
	# $18.0 @bool = neq @s32 $16.0, 15
	.loc 1 6 0
	cmp eax, 15
	# if $18.0 then L8 else L10
	jne .LL8
.LL10:
	# arg @f64 0.5
	# $22.0 @f64 = call[arkoi] reversed_difference_f64, 1
	.loc 1 8 0
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	call "arkoi_reversed_difference_f64"
	movsd xmm8, xmm0
	# $24.0 @bool = neq @f64 $22.0, 1
	.loc 1 8 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	# if $24.0 then L11 else L13
	jp .LL11
	jne .LL11
.LL13:
	# arg @f64 1.25
	# $28.0 @f64 = call[arkoi] doubled_f64, 1
	.loc 1 10 0
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	call "arkoi_doubled_f64"
	movsd xmm8, xmm0
	# $30.0 @bool = neq @f64 $28.0, 2.5
	.loc 1 10 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat3]
	# if $30.0 then L14 else L16
	jp .LL14
	jne .LL14
.LL16:
	# arg @f64 1.5
	# $34.0 @f64 = call[arkoi] tripled_f64, 1
	.loc 1 12 0
	movsd xmm0, QWORD PTR [rip + .Lfloat4]
	call "arkoi_tripled_f64"
	movsd xmm8, xmm0
	# $36.0 @bool = neq @f64 $34.0, 4.5
	.loc 1 12 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	# if $36.0 then L17 else L19
	jp .LL17
	jne .LL17
.LL19:
	# arg @f64 4
	# $40.0 @f64 = call[arkoi] reversed_quotient_f64, 1
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	call "arkoi_reversed_quotient_f64"
	movsd xmm8, xmm0
	# $42.0 @bool = neq @f64 $40.0, 0.25
	.loc 1 14 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	# if $42.0 then L20 else L22
	jp .LL20
	jne .LL20
.LL22:
	# arg @u32 3
	# $46.0 @u8 = call[arkoi] reversed_difference_u8, 1
	.loc 1 16 0
	mov dil, 3
	call "arkoi_reversed_difference_u8"
	# $48.0 @bool = neq @u8 $46.0, 7
	.loc 1 16 0
	cmp al, 7
	# if $48.0 then L23 else L25
	jne .LL23
.LL25:
	# $01.0 @s32 = 0
	.loc 1 18 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
.LL1:
	# ret $01.8
	leave
	ret
.LL23:
	# $01.1 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL20:
	# $01.2 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL17:
	# $01.3 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL14:
	# $01.4 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL11:
	# $01.5 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL8:
	# $01.6 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL5:
	# $01.7 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL2:
	# $01.9 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.8 @s32 = $01.9
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_reversed_difference"
.type "arkoi_reversed_difference", @function
"arkoi_reversed_difference":
	# $02.0 @s32 = $x.0
	mov eax, edi
	# $05.0 @s32 = sub @s32 10, $02.0
	.loc 1 22 0
	mov r10d, 10
	sub r10d, eax
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L28 else L29
	jo .LL28
.LL29:
	# ret $05.0
	ret
.LL28:
	# stop "The difference doesn't fit into @s32"
	.loc 1 22 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 98
	jmp .Lstop
.size "arkoi_reversed_difference", .-"arkoi_reversed_difference"

.global "arkoi_doubled"
.type "arkoi_doubled", @function
"arkoi_doubled":
	# $02.0 @s32 = $x.0
	mov eax, edi
	# $05.0 @s32 = add @s32 $02.0, $02.0
	.loc 1 26 0
	add eax, eax
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L32 else L33
	jo .LL32
.LL33:
	# ret $05.0
	ret
.LL32:
	# stop "The sum doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 91
	jmp .Lstop
.size "arkoi_doubled", .-"arkoi_doubled"

.global "arkoi_tripled"
.type "arkoi_tripled", @function
"arkoi_tripled":
	# $02.0 @s32 = $x.0
	mov eax, edi
	# $05.0 @s32 = mul @s32 3, $02.0
	.loc 1 30 0
	imul eax, 3
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L36 else L37
	jo .LL36
.LL37:
	# ret $05.0
	ret
.LL36:
	# stop "The product doesn't fit into @s32"
	.loc 1 30 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 95
	jmp .Lstop
.size "arkoi_tripled", .-"arkoi_tripled"

.global "arkoi_reversed_difference_f64"
.type "arkoi_reversed_difference_f64", @function
"arkoi_reversed_difference_f64":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $05.0 @f64 = sub @f64 1.5, $02.0
	.loc 1 33 0
	movsd xmm10, QWORD PTR [rip + .Lfloat11]
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_reversed_difference_f64", .-"arkoi_reversed_difference_f64"

.global "arkoi_doubled_f64"
.type "arkoi_doubled_f64", @function
"arkoi_doubled_f64":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $05.0 @f64 = add @f64 $02.0, $02.0
	.loc 1 36 0
	addsd xmm8, xmm8
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_doubled_f64", .-"arkoi_doubled_f64"

.global "arkoi_tripled_f64"
.type "arkoi_tripled_f64", @function
"arkoi_tripled_f64":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $05.0 @f64 = mul @f64 3, $02.0
	.loc 1 39 0
	mulsd xmm8, QWORD PTR [rip + .Lfloat12]
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_tripled_f64", .-"arkoi_tripled_f64"

.global "arkoi_reversed_quotient_f64"
.type "arkoi_reversed_quotient_f64", @function
"arkoi_reversed_quotient_f64":
	# $02.0 @f64 = $x.0
	movsd xmm8, xmm0
	# $05.0 @f64 = div @f64 1, $02.0
	.loc 1 42 0
	movsd xmm10, QWORD PTR [rip + .Lfloat13]
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_reversed_quotient_f64", .-"arkoi_reversed_quotient_f64"

.global "arkoi_reversed_difference_u8"
.type "arkoi_reversed_difference_u8", @function
"arkoi_reversed_difference_u8":
	# $02.0 @u8 = $x.0
	mov al, dil
	# $05.0 @u8 = sub @u8 10, $02.0
	.loc 1 45 0
	mov r10b, 10
	sub r10b, al
	mov al, r10b
	# $06.0 @bool = status overflow $05.0
	# if $06.0 then L48 else L49
	jc .LL48
.LL49:
	# ret $05.0
	ret
.LL48:
	# stop "The difference doesn't fit into @u8"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext14]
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
	.Lfloat1: .double	1
	.Lfloat2: .double	1.25
	.Lfloat3: .double	2.5
	.Lfloat4: .double	1.5
	.Lfloat5: .double	4.5
	.Lfloat6: .double	4
	.Lfloat7: .double	0.25
	.Lfloat11: .double	1.5
	.Lfloat12: .double	3
	.Lfloat13: .double	1
.section .rodata
	.Ltext8: .string	"arkoi_language/e2e/programs/calculation_registers.ark:22:12: The difference doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/calculation_registers.ark:26:12: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/calculation_registers.ark:30:12: The product doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/calculation_registers.ark:45:12: The difference doesn't fit into @u8\012"
