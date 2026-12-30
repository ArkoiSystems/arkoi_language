.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/literals_next_to_integers.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# $03.0 @s32 = 3
	.loc 1 3 0
	mov eax, 3
	# $02.0 @s32 = 3
	mov eax, 3
	# $05.0 @s32 = 3
	.loc 1 4 0
	mov eax, 3
	# $06.0 @f64 = cast @s32 3
	mov r10d, 3
	cvtsi2sd xmm10, r10d
	movsd xmm9, xmm10
	# $07.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $08.0 @f64 = mul @f64 $06.0, 1.5
	movsd xmm10, xmm9
	mulsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $04.0 @f64 = $08.0
	# $09.0 @f64 = $04.0
	.loc 1 5 0
	movsd xmm9, xmm8
	# $10.0 @f64 = 4.5
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $11.0 @bool = neq @f64 $09.0, 4.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat3]
	# if $11.0 then L2 else L3
	jp .LL2
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $14.0 @s16 = -7
	.loc 1 9 0
	mov ax, -7
	# $13.0 @s16 = -7
	mov ax, -7
	# $15.0 @s16 = -7
	.loc 1 10 0
	mov ax, -7
	# $16.0 @f64 = cast @s16 -7
	mov r10w, -7
	movsx r10d, r10w
	cvtsi2sd xmm10, r10d
	movsd xmm8, xmm10
	# $17.0 @f64 = 2
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $18.0 @f64 = div @f64 $16.0, 2
	divsd xmm8, QWORD PTR [rip + .Lfloat5]
	# $19.0 @f64 = -3.5
	movsd xmm9, QWORD PTR [rip + .Lfloat6]
	# $20.0 @bool = neq @f64 $18.0, -3.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat7]
	# if $20.0 then L5 else L6
	jp .LL5
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $23.0 @u8 = 255
	.loc 1 13 0
	mov al, 255
	# $22.0 @u8 = 255
	mov al, 255
	# $24.0 @f64 = 0.5
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $25.0 @u8 = 255
	mov al, 255
	# $26.0 @f64 = cast @u8 255
	mov r10b, 255
	movzx r10d, r10b
	cvtsi2sd xmm10, r10d
	movsd xmm8, xmm10
	# $27.0 @f64 = add @f64 0.5, $26.0
	movsd xmm10, QWORD PTR [rip + .Lfloat9]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $28.0 @f64 = 255.5
	movsd xmm9, QWORD PTR [rip + .Lfloat10]
	# $29.0 @bool = neq @f64 $27.0, 255.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat11]
	# if $29.0 then L8 else L9
	jp .LL8
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $31.0 @s32 = 3
	.loc 1 18 0
	mov eax, 3
	# $32.0 @f64 = cast @s32 3
	mov r10d, 3
	cvtsi2sd xmm10, r10d
	movsd xmm9, xmm10
	# $33.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# $34.0 @s32 = 1
	mov eax, 1
	# $35.0 @f64 = cast @s32 1
	mov r10d, 1
	cvtsi2sd xmm10, r10d
	movsd xmm8, xmm10
	# $36.0 @f64 = add @f64 0.5, $35.0
	movsd xmm10, QWORD PTR [rip + .Lfloat13]
	addsd xmm10, xmm8
	movsd xmm8, xmm10
	# $37.0 @f64 = mul @f64 $32.0, $36.0
	mulsd xmm9, xmm8
	# $38.0 @f64 = 4.5
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# $39.0 @bool = neq @f64 $37.0, 4.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat15]
	# if $39.0 then L11 else L12
	jp .LL11
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $42.0 @s64 = 9007199254740993
	.loc 1 22 0
	mov rax, 9007199254740993
	# $41.0 @s64 = 9007199254740993
	mov rax, 9007199254740993
	# $43.0 @s64 = 9007199254740993
	.loc 1 23 0
	mov rax, 9007199254740993
	# $44.0 @f64 = 9007199254740992
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $46.0 @f64 = cast @s64 9007199254740993
	mov r10, 9007199254740993
	cvtsi2sd xmm10, r10
	movsd xmm8, xmm10
	# $47.0 @bool = equ @f64 $46.0, 9007199254740992
	ucomisd xmm8, QWORD PTR [rip + .Lfloat17]
	# if $47.0 then L19 else L18
	jp .LL18
	je .LL19
	jmp .LL18
.LL18:
	# $48.0 @bool = loe @f64 $46.0, 9007199254740992
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat18]
	ucomisd xmm10, xmm8
	setae al
	# $45.0 @bool = $48.0
	# $45.1 @bool = $45.0
	# goto L17
	jmp .LL17
.LL17:
	# $52.0 @bool = $45.1
	.loc 1 23 0
	# if $52.0 then L14 else L15
	test al, al
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $54.0 @s32 = 3
	.loc 1 27 0
	mov eax, 3
	# $55.0 @s32 = 2
	mov eax, 2
	# $56.0 @bool = equ @s32 2, 0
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
	idiv DWORD PTR [rip + .Lint19]
	mov rdx, r11
	# $60.0 @s32 = 1
	mov ecx, 1
	# $61.0 @bool = neq @s32 $59.0, 1
	cmp eax, 1
	# if $61.0 then L22 else L23
	jne .LL22
	jmp .LL23
.LL23:
	# $63.0 @s32 = 0
	.loc 1 30 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $64.0 @s32 = $01.6
	# ret $64.0
	ret
.LL22:
	# $62.0 @s32 = 6
	.loc 1 28 0
	mov eax, 6
	# $01.1 @s32 = 6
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
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 99
	jmp .Lstop
.LL25:
	# stop "Division by zero"
	.loc 1 27 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 81
	jmp .Lstop
.LL14:
	# $53.0 @s32 = 5
	.loc 1 24 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL19:
	# $49.0 @bool = equ @f64 9007199254740992, 9223372036854775808
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat22]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat23]
	# if $49.0 then L20 else L21
	jp .LL21
	je .LL20
	jmp .LL21
.LL21:
	# $50.0 @s64 = cast @f64 9007199254740992
	.loc 1 23 0
	cvttsd2si r10, QWORD PTR [rip + .Lfloat24]
	mov rax, r10
	# $51.0 @bool = loe @s64 9007199254740993, $50.0
	mov r10, 9007199254740993
	cmp r10, rax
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
	# $40.0 @s32 = 4
	.loc 1 19 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $30.0 @s32 = 3
	.loc 1 15 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $21.0 @s32 = 2
	.loc 1 11 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $12.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.7 @s32 = 1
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
	.Lfloat0: .double	1.5
	.Lfloat1: .double	1.5
	.Lfloat2: .double	4.5
	.Lfloat3: .double	4.5
	.Lfloat4: .double	2
	.Lfloat5: .double	2
	.Lfloat6: .double	-3.5
	.Lfloat7: .double	-3.5
	.Lfloat8: .double	0.5
	.Lfloat9: .double	0.5
	.Lfloat10: .double	255.5
	.Lfloat11: .double	255.5
	.Lfloat12: .double	0.5
	.Lfloat13: .double	0.5
	.Lfloat14: .double	4.5
	.Lfloat15: .double	4.5
	.Lfloat16: .double	9007199254740992
	.Lfloat17: .double	9007199254740992
	.Lfloat18: .double	9007199254740992
	.Lint19: .long	2
	.Lfloat22: .double	9007199254740992
	.Lfloat23: .double	9223372036854775808
	.Lfloat24: .double	9007199254740992
.section .rodata
	.Ltext20: .string	"arkoi_language/e2e/programs/literals_next_to_integers.ark:27:8: The quotient doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/literals_next_to_integers.ark:27:8: Division by zero\012"
