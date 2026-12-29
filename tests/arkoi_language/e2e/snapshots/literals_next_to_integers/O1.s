.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/literals_next_to_integers.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# $08.0 @f64 = mul @f64 3, 1.5
	.loc 1 4 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	mulsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $11.0 @bool = neq @f64 $08.0, 4.5
	.loc 1 5 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	# if $11.0 then L2 else L3
	jp .LL2
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $18.0 @f64 = div @f64 -7, 2
	.loc 1 10 0
	movsd xmm10, QWORD PTR [rip + .Lfloat3]
	divsd xmm10, QWORD PTR [rip + .Lfloat4]
	movsd xmm8, xmm10
	# $20.0 @bool = neq @f64 $18.0, -3.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	# if $20.0 then L5 else L6
	jp .LL5
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $27.0 @f64 = add @f64 0.5, 255
	.loc 1 14 0
	movsd xmm10, QWORD PTR [rip + .Lfloat6]
	addsd xmm10, QWORD PTR [rip + .Lfloat7]
	movsd xmm8, xmm10
	# $29.0 @bool = neq @f64 $27.0, 255.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat8]
	# if $29.0 then L8 else L9
	jp .LL8
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $36.0 @f64 = add @f64 0.5, 1
	.loc 1 18 0
	movsd xmm10, QWORD PTR [rip + .Lfloat9]
	addsd xmm10, QWORD PTR [rip + .Lfloat10]
	movsd xmm8, xmm10
	# $37.0 @f64 = mul @f64 3, $36.0
	movsd xmm10, QWORD PTR [rip + .Lfloat11]
	mulsd xmm10, xmm8
	movsd xmm8, xmm10
	# $39.0 @bool = neq @f64 $37.0, 4.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat12]
	# if $39.0 then L11 else L12
	jp .LL11
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $47.0 @bool = equ @f64 9007199254740992, 9007199254740992
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat13]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat14]
	# if $47.0 then L19 else L18
	jp .LL18
	je .LL19
	jmp .LL18
.LL18:
	# $48.0 @bool = loe @f64 9007199254740992, 9007199254740992
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat16]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat15]
	setae al
	# $45.1 @bool = $48.0
	# goto L17
	jmp .LL17
.LL17:
	# if $45.1 then L14 else L15
	.loc 1 23 0
	test al, al
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $56.0 @bool = equ @s32 2, 0
	.loc 1 27 0
	mov r10d, 2
	cmp r10d, 0
	# if $56.0 then L25 else L26
	je .LL25
	jmp .LL26
.LL26:
	# $57.0 @bool = equ @s32 2, -1
	.loc 1 27 0
	mov r10d, 2
	cmp r10d, -1
	# if $57.0 then L29 else L28
	je .LL29
	jmp .LL28
.LL28:
	# $59.0 @s32 = div @s32 3, 2
	.loc 1 27 0
	mov r11, rdx
	mov eax, 3
	cdq
	idiv DWORD PTR [rip + .Lint17]
	mov rdx, r11
	# $61.0 @bool = neq @s32 $59.0, 1
	cmp eax, 1
	# if $61.0 then L22 else L23
	jne .LL22
	jmp .LL23
.LL23:
	# $01.0 @s32 = 0
	.loc 1 30 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.6
	ret
.LL22:
	# $01.1 @s32 = 6
	.loc 1 28 0
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL29:
	# $58.0 @bool = equ @s32 3, -2147483648
	.loc 1 27 0
	mov r10d, 3
	cmp r10d, -2147483648
	# if $58.0 then L27 else L28
	je .LL27
	jmp .LL28
.LL27:
	# stop "The quotient doesn't fit into @s32"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 99
	jmp .Lstop
.LL25:
	# stop "Division by zero"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 81
	jmp .Lstop
.LL14:
	# $01.2 @s32 = 5
	.loc 1 24 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL19:
	# $49.0 @bool = equ @f64 9007199254740992, 9223372036854775808
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat20]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat21]
	# if $49.0 then L20 else L21
	jp .LL21
	je .LL20
	jmp .LL21
.LL21:
	# $51.0 @bool = loe @s64 9007199254740993, 9007199254740992
	.loc 1 23 0
	mov r10, 9007199254740993
	mov r11, 9007199254740992
	cmp r10, r11
	setle al
	# $45.2 @bool = $51.0
	# $45.1 @bool = $45.2
	# goto L17
	jmp .LL17
.LL20:
	# $45.3 @bool = 1
	.loc 1 23 0
	mov al, 1
	# $45.1 @bool = $45.3
	# goto L17
	jmp .LL17
.LL11:
	# $01.3 @s32 = 4
	.loc 1 19 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $01.4 @s32 = 3
	.loc 1 15 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $01.5 @s32 = 2
	.loc 1 11 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $01.7 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L1
	jmp .LL1
.size "main", .-"main"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	3
	.Lfloat1: .double	1.5
	.Lfloat2: .double	4.5
	.Lfloat3: .double	-7
	.Lfloat4: .double	2
	.Lfloat5: .double	-3.5
	.Lfloat6: .double	0.5
	.Lfloat7: .double	255
	.Lfloat8: .double	255.5
	.Lfloat9: .double	0.5
	.Lfloat10: .double	1
	.Lfloat11: .double	3
	.Lfloat12: .double	4.5
	.Lfloat13: .double	9007199254740992
	.Lfloat14: .double	9007199254740992
	.Lfloat15: .double	9007199254740992
	.Lfloat16: .double	9007199254740992
	.Lint17: .long	2
	.Lfloat20: .double	9007199254740992
	.Lfloat21: .double	9223372036854775808
.section .rodata
	.Ltext18: .string	"arkoi_language/e2e/programs/literals_next_to_integers.ark:27:8: The quotient doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/literals_next_to_integers.ark:27:8: Division by zero\012"
