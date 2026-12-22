.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/numeric_operand_scope.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @bool = 1
	.loc 1 2 0
	mov al, 1
	# $03.0 @f64 = 42.5
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# arg @bool 1
	# arg @f64 42.5
	# $06.0 @f64 = call[arkoi] select, 2
	mov dil, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "arkoi_select"
	movsd xmm9, xmm0
	# $07.0 @f64 = 42.5
	.loc 1 2 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $08.0 @bool = equ @f64 $06.0, 42.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat3]
	sete al
	setnp r10b
	and al, r10b
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# $10.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.0 @s32 = 1
	mov eax, 1
	# $01.1 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $11.0 @s32 = $01.1
	# ret $11.0
	leave
	ret
.LL2:
	# $09.0 @s32 = 0
	.loc 1 2 0
	mov eax, 0
	# $01.2 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_select"
.type "arkoi_select", @function
"arkoi_select":
	# $02.0 @bool = $condition.0
	mov al, dil
	# $03.0 @f64 = $value.0
	movsd xmm8, xmm0
	# $04.0 @bool = $02.0
	.loc 1 6 0
	# if $04.0 then L7 else L8
	test al, al
	jnz .LL7
	jmp .LL8
.LL8:
	# $06.0 @f64 = 0
	.loc 1 7 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $01.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# $01.1 @f64 = $01.0
	# goto L6
	jmp .LL6
.LL6:
	# $07.0 @f64 = $01.1
	# ret $07.0
	movsd xmm0, xmm8
	ret
.LL7:
	# $05.0 @f64 = $03.0
	.loc 1 6 0
	# $01.2 @f64 = $05.0
	# $01.1 @f64 = $01.2
	# goto L6
	jmp .LL6
.size "arkoi_select", .-"arkoi_select"

.section .data
	.Lfloat0: .double	42.5
	.Lfloat1: .double	42.5
	.Lfloat2: .double	42.5
	.Lfloat3: .double	42.5
	.Lfloat4: .double	0
	.Lfloat5: .double	0
