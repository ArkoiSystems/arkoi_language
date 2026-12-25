.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/shadowing.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] shadow_parameter, 1
	.loc 1 2 0
	mov edi, 5
	call "arkoi_shadow_parameter"
	# $06.0 @bool = neq @s32 $04.0, 6
	.loc 1 2 0
	cmp eax, 6
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] shadow_in_branch, 1
	.loc 1 4 0
	mov edi, 5
	call "arkoi_shadow_in_branch"
	# $12.0 @bool = neq @s32 $10.0, 115
	.loc 1 4 0
	cmp eax, 115
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 3
	# $16.0 @s32 = call[arkoi] shadow_in_loop, 1
	.loc 1 6 0
	mov edi, 3
	call "arkoi_shadow_in_loop"
	# $18.0 @bool = neq @s32 $16.0, 33
	.loc 1 6 0
	cmp eax, 33
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 2
	# $22.0 @f64 = call[arkoi] shadow_with_other_type, 1
	.loc 1 8 0
	mov edi, 2
	call "arkoi_shadow_with_other_type"
	movsd xmm8, xmm0
	# $24.0 @bool = neq @f64 $22.0, 2.5
	.loc 1 8 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat0]
	setne al
	setp r10b
	or al, r10b
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 1
	# $28.0 @s32 = call[arkoi] shadow_twice, 1
	.loc 1 10 0
	mov edi, 1
	call "arkoi_shadow_twice"
	# $30.0 @bool = neq @s32 $28.0, 111
	.loc 1 10 0
	cmp eax, 111
	setne al
	# if $30.0 then L14 else L15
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

.global "arkoi_shadow_parameter"
.type "arkoi_shadow_parameter", @function
"arkoi_shadow_parameter":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $06.0 @s32 = add @s32 $02.0, 1
	.loc 1 16 0
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# ret $06.0
	mov eax, ecx
	ret
.LL19:
	# stop "The sum doesn't fit into @s32"
	.loc 1 16 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_parameter", .-"arkoi_shadow_parameter"

.global "arkoi_shadow_in_branch"
.type "arkoi_shadow_in_branch", @function
"arkoi_shadow_in_branch":
	# $02.0 @s32 = $n.0
	mov edx, edi
	# $03.0 @s32 = 0
	.loc 1 21 0
	mov ecx, 0
	# $07.0 @bool = gth @s32 $02.0, 0
	.loc 1 22 0
	cmp edx, 0
	setg al
	# if $07.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# $03.1 @s32 = $03.0
	mov eax, ecx
	# goto L25
	jmp .LL25
.LL25:
	# $19.0 @s32 = add @s32 $03.1, $02.0
	.loc 1 26 0
	mov r10d, eax
	add r10d, edx
	mov ecx, r10d
	# $20.0 @bool = status overflow $19.0
	seto al
	# if $20.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# ret $19.0
	mov eax, ecx
	ret
.LL28:
	# stop "The sum doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 79
	jmp .Lstop
.LL23:
	# $11.0 @s32 = mul @s32 $02.0, 2
	.loc 1 23 0
	mov r10d, edx
	imul r10d, 2
	mov eax, r10d
	# $14.0 @s32 = add @s32 $11.0, 100
	.loc 1 24 0
	mov r10d, eax
	add r10d, 100
	mov ecx, r10d
	# $15.0 @bool = status overflow $14.0
	seto al
	# if $15.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $03.2 @s32 = $14.0
	.loc 1 25 0
	mov eax, ecx
	# $03.1 @s32 = $03.2
	# goto L25
	jmp .LL25
.LL26:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_in_branch", .-"arkoi_shadow_in_branch"

.global "arkoi_shadow_in_loop"
.type "arkoi_shadow_in_loop", @function
"arkoi_shadow_in_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $05.0 @s32 = 0
	.loc 1 31 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov esi, eax
	# $02.1 @s32 = $02.0
	mov edx, ecx
	# goto L32
	jmp .LL32
.LL32:
	# $09.0 @bool = gth @s32 $02.1, 0
	.loc 1 32 0
	cmp edx, 0
	setg al
	# if $09.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# ret $05.1
	mov eax, esi
	ret
.LL33:
	# $13.0 @s32 = add @s32 10, 1
	.loc 1 33 0
	mov r10d, 10
	add r10d, 1
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L35 else L36
	test cl, cl
	jnz .LL35
	jmp .LL36
.LL36:
	# $17.0 @s32 = add @s32 $05.1, $13.0
	.loc 1 34 0
	mov r10d, esi
	add r10d, eax
	mov ecx, r10d
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L37 else L38
	test al, al
	jnz .LL37
	jmp .LL38
.LL38:
	# $05.2 @s32 = $17.0
	.loc 1 34 0
	# $21.0 @s32 = sub @s32 $02.1, 1
	.loc 1 35 0
	mov r10d, edx
	sub r10d, 1
	mov eax, r10d
	# $22.0 @bool = status overflow $21.0
	seto dl
	# if $22.0 then L39 else L40
	test dl, dl
	jnz .LL39
	jmp .LL40
.LL40:
	# $02.2 @s32 = $21.0
	.loc 1 35 0
	# $05.1 @s32 = $05.2
	mov esi, ecx
	# $02.1 @s32 = $02.2
	mov edx, eax
	# goto L32
	jmp .LL32
.LL39:
	# stop "The difference doesn't fit into @s32"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 86
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 79
	jmp .Lstop
.LL35:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_in_loop", .-"arkoi_shadow_in_loop"

.global "arkoi_shadow_with_other_type"
.type "arkoi_shadow_with_other_type", @function
"arkoi_shadow_with_other_type":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $05.0 @f64 = cast @s32 $02.0
	.loc 1 39 0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $08.0 @f64 = add @f64 $05.0, 0.5
	.loc 1 40 0
	addsd xmm8, QWORD PTR [rip + .Lfloat7]
	# ret $08.0
	movsd xmm0, xmm8
	ret
.size "arkoi_shadow_with_other_type", .-"arkoi_shadow_with_other_type"

.global "arkoi_shadow_twice"
.type "arkoi_shadow_twice", @function
"arkoi_shadow_twice":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $06.0 @s32 = add @s32 $02.0, 10
	.loc 1 43 0
	mov r10d, eax
	add r10d, 10
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L45 else L46
	test al, al
	jnz .LL45
	jmp .LL46
.LL46:
	# goto L47
	.loc 1 44 0
	jmp .LL47
.LL47:
	# $12.0 @s32 = add @s32 $06.0, 100
	.loc 1 45 0
	add ecx, 100
	# $13.0 @bool = status overflow $12.0
	seto al
	# if $13.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# ret $12.0
	mov eax, ecx
	ret
.LL50:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 79
	jmp .Lstop
.LL45:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_twice", .-"arkoi_shadow_twice"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	2.5
	.Lfloat7: .double	0.5
.section .rodata
	.Ltext1: .string	"arkoi_language/e2e/programs/shadowing.ark:16:14: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/shadowing.ark:26:12: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/shadowing.ark:24:13: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/shadowing.ark:35:13: The difference doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/shadowing.ark:34:15: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/shadowing.ark:33:22: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/shadowing.ark:45:18: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/shadowing.ark:43:14: The sum doesn't fit into @s32\012"
