.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/numeric_operand_scope.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @bool 1
	# arg @f64 42.5
	# $06.0 @f64 = call[arkoi] select, 2
	.loc 1 2 0
	mov dil, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	call "arkoi_select"
	movsd xmm8, xmm0
	# $08.0 @bool = equ @f64 $06.0, 42.5
	.loc 1 2 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
	sete al
	setnp r10b
	and al, r10b
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# $01.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.1 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.1
	leave
	ret
.LL2:
	# $01.2 @s32 = 0
	.loc 1 2 0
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
	# if $02.0 then L7 else L8
	.loc 1 6 0
	test al, al
	jnz .LL7
	jmp .LL8
.LL8:
	# $01.0 @f64 = 0
	.loc 1 7 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $01.1 @f64 = $01.0
	# goto L6
	jmp .LL6
.LL6:
	# ret $01.1
	movsd xmm0, xmm8
	ret
.LL7:
	# $01.2 @f64 = $03.0
	.loc 1 6 0
	# $01.1 @f64 = $01.2
	# goto L6
	jmp .LL6
.size "arkoi_select", .-"arkoi_select"

.section .data
	.Lfloat0: .double	42.5
	.Lfloat1: .double	42.5
	.Lfloat2: .double	0
