.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/parameters.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s32 40
	# $04.0 @s32 = call[arkoi] used_after_call, 1
	.loc 1 2 0
	mov edi, 40
	call "arkoi_used_after_call"
	# $06.0 @bool = neq @s32 $04.0, 42
	.loc 1 2 0
	cmp eax, 42
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s32 30
	# arg @s32 10
	# $12.0 @s32 = call[arkoi] used_after_several_calls, 2
	.loc 1 4 0
	mov edi, 30
	mov esi, 10
	call "arkoi_used_after_several_calls"
	# $14.0 @bool = neq @s32 $12.0, 42
	.loc 1 4 0
	cmp eax, 42
	setne al
	# if $14.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s32 8
	# arg @s32 50
	# $20.0 @s32 = call[arkoi] reversed, 2
	.loc 1 6 0
	mov edi, 8
	mov esi, 50
	call "arkoi_reversed"
	# $22.0 @bool = neq @s32 $20.0, 42
	.loc 1 6 0
	cmp eax, 42
	setne al
	# if $22.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s32 1
	# arg @s32 2
	# arg @s32 3
	# $30.0 @s32 = call[arkoi] rotated, 3
	.loc 1 8 0
	mov edi, 1
	mov esi, 2
	mov edx, 3
	call "arkoi_rotated"
	# $32.0 @bool = neq @s32 $30.0, 231
	.loc 1 8 0
	cmp eax, 231
	setne al
	# if $32.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s32 2
	# arg @s32 3
	# $38.0 @s32 = call[arkoi] shifted, 2
	.loc 1 10 0
	mov edi, 2
	mov esi, 3
	call "arkoi_shifted"
	# $40.0 @bool = neq @s32 $38.0, 123
	.loc 1 10 0
	cmp eax, 123
	setne al
	# if $40.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @f64 8.5
	# arg @f64 50.5
	# $46.0 @f64 = call[arkoi] reversed_float, 2
	.loc 1 12 0
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	movsd xmm1, QWORD PTR [rip + .Lfloat1]
	call "arkoi_reversed_float"
	movsd xmm8, xmm0
	# $48.0 @bool = neq @f64 $46.0, 42
	.loc 1 12 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	setne al
	setp r10b
	or al, r10b
	# if $48.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# $01.0 @s32 = 0
	.loc 1 14 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.6
	leave
	ret
.LL17:
	# $01.1 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL14:
	# $01.2 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL11:
	# $01.3 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $01.4 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $01.5 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $01.7 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_used_after_call"
.type "arkoi_used_after_call", @function
"arkoi_used_after_call":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $a.0
	mov ebx, edi
	# arg @s32 2
	# $05.0 @s32 = call[arkoi] identity, 1
	.loc 1 18 0
	mov edi, 2
	call "arkoi_identity"
	# $07.0 @s32 = add @s32 $05.0, $02.0
	.loc 1 18 0
	add eax, ebx
	# $08.0 @bool = status overflow $07.0
	seto cl
	# if $08.0 then L22 else L23
	test cl, cl
	jnz .LL22
	jmp .LL23
.LL23:
	# ret $07.0
	pop rbx
	leave
	ret
.LL22:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 80
	jmp .Lstop
.size "arkoi_used_after_call", .-"arkoi_used_after_call"

.global "arkoi_used_after_several_calls"
.type "arkoi_used_after_several_calls", @function
"arkoi_used_after_several_calls":
	enter 0, 0
	push rbx
	push r12
	# $02.0 @s32 = $a.0
	mov r12d, edi
	# $03.0 @s32 = $b.0
	mov ebx, esi
	# arg @s32 1
	# $06.0 @s32 = call[arkoi] identity, 1
	.loc 1 21 0
	mov edi, 1
	call "arkoi_identity"
	# $08.0 @s32 = add @s32 $06.0, $02.0
	.loc 1 21 0
	mov r10d, eax
	add r10d, r12d
	mov r12d, r10d
	# $09.0 @bool = status overflow $08.0
	seto al
	# if $09.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# arg @s32 1
	# $12.0 @s32 = call[arkoi] identity, 1
	.loc 1 21 0
	mov edi, 1
	call "arkoi_identity"
	# $13.0 @s32 = add @s32 $08.0, $12.0
	.loc 1 21 0
	mov r10d, r12d
	add r10d, eax
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L28 else L29
	test cl, cl
	jnz .LL28
	jmp .LL29
.LL29:
	# $16.0 @s32 = add @s32 $13.0, $03.0
	.loc 1 21 0
	add eax, ebx
	# $17.0 @bool = status overflow $16.0
	seto cl
	# if $17.0 then L30 else L31
	test cl, cl
	jnz .LL30
	jmp .LL31
.LL31:
	# ret $16.0
	pop r12
	pop rbx
	leave
	ret
.LL30:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 80
	jmp .Lstop
.LL28:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 80
	jmp .Lstop
.LL26:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 80
	jmp .Lstop
.size "arkoi_used_after_several_calls", .-"arkoi_used_after_several_calls"

.global "arkoi_reversed"
.type "arkoi_reversed", @function
"arkoi_reversed":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# arg @s32 $03.0
	# arg @s32 $02.0
	# $08.0 @s32 = call[arkoi] sub, 2
	.loc 1 25 0
	mov edi, eax
	mov esi, ecx
	call "arkoi_sub"
	# ret $08.0
	leave
	ret
.size "arkoi_reversed", .-"arkoi_reversed"

.global "arkoi_rotated"
.type "arkoi_rotated", @function
"arkoi_rotated":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov r8d, edi
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $04.0 @s32 = $c.0
	mov eax, edx
	# arg @s32 $03.0
	# arg @s32 $04.0
	# arg @s32 $02.0
	# $11.0 @s32 = call[arkoi] digits, 3
	.loc 1 28 0
	mov edi, ecx
	mov esi, eax
	mov edx, r8d
	call "arkoi_digits"
	# ret $11.0
	leave
	ret
.size "arkoi_rotated", .-"arkoi_rotated"

.global "arkoi_shifted"
.type "arkoi_shifted", @function
"arkoi_shifted":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# arg @s32 1
	# arg @s32 $02.0
	# arg @s32 $03.0
	# $10.0 @s32 = call[arkoi] digits, 3
	.loc 1 31 0
	mov edi, 1
	mov esi, ecx
	mov edx, eax
	call "arkoi_digits"
	# ret $10.0
	leave
	ret
.size "arkoi_shifted", .-"arkoi_shifted"

.global "arkoi_reversed_float"
.type "arkoi_reversed_float", @function
"arkoi_reversed_float":
	enter 0, 0
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# arg @f64 $03.0
	# arg @f64 $02.0
	# $08.0 @f64 = call[arkoi] sub_float, 2
	.loc 1 34 0
	movsd xmm0, xmm8
	movsd xmm1, xmm9
	call "arkoi_sub_float"
	movsd xmm8, xmm0
	# ret $08.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_reversed_float", .-"arkoi_reversed_float"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# ret $02.0
	ret
.size "arkoi_identity", .-"arkoi_identity"

.global "arkoi_sub"
.type "arkoi_sub", @function
"arkoi_sub":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $06.0 @s32 = sub @s32 $02.0, $03.0
	.loc 1 40 0
	sub ecx, eax
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# ret $06.0
	mov eax, ecx
	ret
.LL44:
	# stop "The difference doesn't fit into @s32"
	.loc 1 40 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 87
	jmp .Lstop
.size "arkoi_sub", .-"arkoi_sub"

.global "arkoi_digits"
.type "arkoi_digits", @function
"arkoi_digits":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $04.0 @s32 = $c.0
	# $07.0 @s32 = mul @s32 $02.0, 100
	.loc 1 43 0
	mov r10d, eax
	imul r10d, 100
	mov esi, r10d
	# $08.0 @bool = status overflow $07.0
	seto al
	# if $08.0 then L48 else L49
	test al, al
	jnz .LL48
	jmp .LL49
.LL49:
	# $11.0 @s32 = mul @s32 $03.0, 10
	.loc 1 43 0
	imul ecx, 10
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# $13.0 @s32 = add @s32 $07.0, $11.0
	.loc 1 43 0
	mov r10d, esi
	add r10d, ecx
	mov ecx, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# $16.0 @s32 = add @s32 $13.0, $04.0
	.loc 1 43 0
	mov r10d, ecx
	add r10d, edx
	mov eax, r10d
	# $17.0 @bool = status overflow $16.0
	seto cl
	# if $17.0 then L54 else L55
	test cl, cl
	jnz .LL54
	jmp .LL55
.LL55:
	# ret $16.0
	ret
.LL54:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 80
	jmp .Lstop
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 80
	jmp .Lstop
.LL50:
	# stop "The product doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 84
	jmp .Lstop
.LL48:
	# stop "The product doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 84
	jmp .Lstop
.size "arkoi_digits", .-"arkoi_digits"

.global "arkoi_sub_float"
.type "arkoi_sub_float", @function
"arkoi_sub_float":
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $06.0 @f64 = sub @f64 $02.0, $03.0
	.loc 1 46 0
	movsd xmm10, xmm9
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_sub_float", .-"arkoi_sub_float"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	8.5
	.Lfloat1: .double	50.5
	.Lfloat2: .double	42
.section .rodata
	.Ltext3: .string	"arkoi_language/e2e/programs/parameters.ark:18:12: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/parameters.ark:21:12: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/parameters.ark:40:12: The difference doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/parameters.ark:43:12: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/parameters.ark:43:22: The product doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/parameters.ark:43:12: The product doesn't fit into @s32\012"
