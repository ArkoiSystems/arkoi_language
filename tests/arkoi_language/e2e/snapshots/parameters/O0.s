.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/parameters.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 40
	.loc 1 2 0
	mov eax, 40
	# arg @s32 40
	# $04.0 @s32 = call[arkoi] used_after_call, 1
	mov edi, 40
	call "arkoi_used_after_call"
	mov ecx, eax
	# $05.0 @s32 = 42
	.loc 1 2 0
	mov eax, 42
	# $06.0 @bool = neq @s32 $04.0, 42
	cmp ecx, 42
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $08.0 @s32 = 30
	.loc 1 4 0
	mov eax, 30
	# $09.0 @s32 = 10
	mov eax, 10
	# arg @s32 30
	# arg @s32 10
	# $12.0 @s32 = call[arkoi] used_after_several_calls, 2
	mov edi, 30
	mov esi, 10
	call "arkoi_used_after_several_calls"
	# $13.0 @s32 = 42
	.loc 1 4 0
	mov ecx, 42
	# $14.0 @bool = neq @s32 $12.0, 42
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
	# $16.0 @s32 = 8
	.loc 1 6 0
	mov eax, 8
	# $17.0 @s32 = 50
	mov eax, 50
	# arg @s32 8
	# arg @s32 50
	# $20.0 @s32 = call[arkoi] reversed, 2
	mov edi, 8
	mov esi, 50
	call "arkoi_reversed"
	# $21.0 @s32 = 42
	.loc 1 6 0
	mov ecx, 42
	# $22.0 @bool = neq @s32 $20.0, 42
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
	# $24.0 @s32 = 1
	.loc 1 8 0
	mov eax, 1
	# $25.0 @s32 = 2
	mov eax, 2
	# $26.0 @s32 = 3
	mov eax, 3
	# arg @s32 1
	# arg @s32 2
	# arg @s32 3
	# $30.0 @s32 = call[arkoi] rotated, 3
	mov edi, 1
	mov esi, 2
	mov edx, 3
	call "arkoi_rotated"
	# $31.0 @s32 = 231
	.loc 1 8 0
	mov ecx, 231
	# $32.0 @bool = neq @s32 $30.0, 231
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
	# $34.0 @s32 = 2
	.loc 1 10 0
	mov eax, 2
	# $35.0 @s32 = 3
	mov eax, 3
	# arg @s32 2
	# arg @s32 3
	# $38.0 @s32 = call[arkoi] shifted, 2
	mov edi, 2
	mov esi, 3
	call "arkoi_shifted"
	mov ecx, eax
	# $39.0 @s32 = 123
	.loc 1 10 0
	mov eax, 123
	# $40.0 @bool = neq @s32 $38.0, 123
	cmp ecx, 123
	setne al
	# if $40.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $42.0 @f64 = 8.5
	.loc 1 12 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $43.0 @f64 = 50.5
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# arg @f64 8.5
	# arg @f64 50.5
	# $46.0 @f64 = call[arkoi] reversed_float, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	movsd xmm1, QWORD PTR [rip + .Lfloat3]
	call "arkoi_reversed_float"
	movsd xmm8, xmm0
	# $47.0 @f64 = 42
	.loc 1 12 0
	movsd xmm9, QWORD PTR [rip + .Lfloat4]
	# $48.0 @bool = neq @f64 $46.0, 42
	ucomisd xmm8, QWORD PTR [rip + .Lfloat5]
	setne al
	setp r10b
	or al, r10b
	# if $48.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# $50.0 @s32 = 0
	.loc 1 14 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $51.0 @s32 = $01.6
	# ret $51.0
	leave
	ret
.LL17:
	# $49.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL14:
	# $41.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL11:
	# $33.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL8:
	# $23.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL5:
	# $15.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.7 @s32 = 1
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
	# $03.0 @s32 = 2
	.loc 1 18 0
	mov eax, 2
	# arg @s32 2
	# $05.0 @s32 = call[arkoi] identity, 1
	mov edi, 2
	call "arkoi_identity"
	# $06.0 @s32 = $02.0
	.loc 1 18 0
	mov ecx, ebx
	# $07.0 @s32 = add @s32 $05.0, $06.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $08.0 @bool = status overflow $07.0
	seto al
	# if $08.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $01.0 @s32 = $07.0
	.loc 1 18 0
	mov eax, ecx
	# $09.0 @s32 = $01.0
	# ret $09.0
	pop rbx
	leave
	ret
.LL22:
	# stop "The sum doesn't fit into @s32"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext6]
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
	mov ebx, edi
	# $03.0 @s32 = $b.0
	mov r12d, esi
	# $04.0 @s32 = 1
	.loc 1 21 0
	mov eax, 1
	# arg @s32 1
	# $06.0 @s32 = call[arkoi] identity, 1
	mov edi, 1
	call "arkoi_identity"
	mov ecx, eax
	# $07.0 @s32 = $02.0
	.loc 1 21 0
	mov eax, ebx
	# $08.0 @s32 = add @s32 $06.0, $07.0
	mov r10d, ecx
	add r10d, eax
	mov ebx, r10d
	# $09.0 @bool = status overflow $08.0
	seto al
	# if $09.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $10.0 @s32 = 1
	.loc 1 21 0
	mov eax, 1
	# arg @s32 1
	# $12.0 @s32 = call[arkoi] identity, 1
	mov edi, 1
	call "arkoi_identity"
	# $13.0 @s32 = add @s32 $08.0, $12.0
	.loc 1 21 0
	mov r10d, ebx
	add r10d, eax
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L28 else L29
	test cl, cl
	jnz .LL28
	jmp .LL29
.LL29:
	# $15.0 @s32 = $03.0
	.loc 1 21 0
	mov ecx, r12d
	# $16.0 @s32 = add @s32 $13.0, $15.0
	add eax, ecx
	# $17.0 @bool = status overflow $16.0
	seto cl
	# if $17.0 then L30 else L31
	test cl, cl
	jnz .LL30
	jmp .LL31
.LL31:
	# $01.0 @s32 = $16.0
	.loc 1 21 0
	# $18.0 @s32 = $01.0
	# ret $18.0
	pop r12
	pop rbx
	leave
	ret
.LL30:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 80
	jmp .Lstop
.LL28:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 80
	jmp .Lstop
.LL26:
	# stop "The sum doesn't fit into @s32"
	.loc 1 21 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 80
	jmp .Lstop
.size "arkoi_used_after_several_calls", .-"arkoi_used_after_several_calls"

.global "arkoi_reversed"
.type "arkoi_reversed", @function
"arkoi_reversed":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov edx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $03.0
	.loc 1 25 0
	mov ecx, eax
	# $05.0 @s32 = $02.0
	mov eax, edx
	# arg @s32 $04.0
	# arg @s32 $05.0
	# $08.0 @s32 = call[arkoi] sub, 2
	mov edi, ecx
	mov esi, eax
	call "arkoi_sub"
	# $01.0 @s32 = $08.0
	.loc 1 25 0
	# $09.0 @s32 = $01.0
	# ret $09.0
	leave
	ret
.size "arkoi_reversed", .-"arkoi_reversed"

.global "arkoi_rotated"
.type "arkoi_rotated", @function
"arkoi_rotated":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $c.0
	# $05.0 @s32 = $03.0
	.loc 1 28 0
	# $06.0 @s32 = $04.0
	# $07.0 @s32 = $02.0
	# arg @s32 $05.0
	# arg @s32 $06.0
	# arg @s32 $07.0
	# $11.0 @s32 = call[arkoi] digits, 3
	mov edi, eax
	mov esi, edx
	mov edx, ecx
	call "arkoi_digits"
	# $01.0 @s32 = $11.0
	.loc 1 28 0
	# $12.0 @s32 = $01.0
	# ret $12.0
	leave
	ret
.size "arkoi_rotated", .-"arkoi_rotated"

.global "arkoi_shifted"
.type "arkoi_shifted", @function
"arkoi_shifted":
	enter 0, 0
	# $02.0 @s32 = $a.0
	mov edx, edi
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $04.0 @s32 = 1
	.loc 1 31 0
	mov eax, 1
	# $05.0 @s32 = $02.0
	mov eax, edx
	# $06.0 @s32 = $03.0
	# arg @s32 1
	# arg @s32 $05.0
	# arg @s32 $06.0
	# $10.0 @s32 = call[arkoi] digits, 3
	mov edi, 1
	mov esi, eax
	mov edx, ecx
	call "arkoi_digits"
	# $01.0 @s32 = $10.0
	.loc 1 31 0
	# $11.0 @s32 = $01.0
	# ret $11.0
	leave
	ret
.size "arkoi_shifted", .-"arkoi_shifted"

.global "arkoi_reversed_float"
.type "arkoi_reversed_float", @function
"arkoi_reversed_float":
	enter 0, 0
	# $02.0 @f64 = $a.0
	movsd xmm12, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @f64 = $03.0
	.loc 1 34 0
	movsd xmm9, xmm8
	# $05.0 @f64 = $02.0
	movsd xmm8, xmm12
	# arg @f64 $04.0
	# arg @f64 $05.0
	# $08.0 @f64 = call[arkoi] sub_float, 2
	movsd xmm0, xmm9
	movsd xmm1, xmm8
	call "arkoi_sub_float"
	movsd xmm8, xmm0
	# $01.0 @f64 = $08.0
	.loc 1 34 0
	# $09.0 @f64 = $01.0
	# ret $09.0
	movsd xmm0, xmm8
	leave
	ret
.size "arkoi_reversed_float", .-"arkoi_reversed_float"

.global "arkoi_identity"
.type "arkoi_identity", @function
"arkoi_identity":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 37 0
	# $01.0 @s32 = $03.0
	# $04.0 @s32 = $01.0
	# ret $04.0
	ret
.size "arkoi_identity", .-"arkoi_identity"

.global "arkoi_sub"
.type "arkoi_sub", @function
"arkoi_sub":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $02.0
	.loc 1 40 0
	# $05.0 @s32 = $03.0
	# $06.0 @s32 = sub @s32 $04.0, $05.0
	sub ecx, eax
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $01.0 @s32 = $06.0
	.loc 1 40 0
	mov eax, ecx
	# $08.0 @s32 = $01.0
	# ret $08.0
	ret
.LL44:
	# stop "The difference doesn't fit into @s32"
	.loc 1 40 0
	lea rsi, QWORD PTR [rip + .Ltext8]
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
	# $05.0 @s32 = $02.0
	.loc 1 43 0
	mov esi, eax
	# $06.0 @s32 = 100
	mov eax, 100
	# $07.0 @s32 = mul @s32 $05.0, 100
	mov r10d, esi
	imul r10d, 100
	mov eax, r10d
	# $08.0 @bool = status overflow $07.0
	seto sil
	# if $08.0 then L48 else L49
	test sil, sil
	jnz .LL48
	jmp .LL49
.LL49:
	# $09.0 @s32 = $03.0
	.loc 1 43 0
	# $10.0 @s32 = 10
	mov esi, 10
	# $11.0 @s32 = mul @s32 $09.0, 10
	imul ecx, 10
	# $12.0 @bool = status overflow $11.0
	seto sil
	# if $12.0 then L50 else L51
	test sil, sil
	jnz .LL50
	jmp .LL51
.LL51:
	# $13.0 @s32 = add @s32 $07.0, $11.0
	.loc 1 43 0
	add eax, ecx
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L52 else L53
	test cl, cl
	jnz .LL52
	jmp .LL53
.LL53:
	# $15.0 @s32 = $04.0
	.loc 1 43 0
	mov ecx, edx
	# $16.0 @s32 = add @s32 $13.0, $15.0
	add eax, ecx
	# $17.0 @bool = status overflow $16.0
	seto cl
	# if $17.0 then L54 else L55
	test cl, cl
	jnz .LL54
	jmp .LL55
.LL55:
	# $01.0 @s32 = $16.0
	.loc 1 43 0
	# $18.0 @s32 = $01.0
	# ret $18.0
	ret
.LL54:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 80
	jmp .Lstop
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 80
	jmp .Lstop
.LL50:
	# stop "The product doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 84
	jmp .Lstop
.LL48:
	# stop "The product doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext11]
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
	# $04.0 @f64 = $02.0
	.loc 1 46 0
	# $05.0 @f64 = $03.0
	# $06.0 @f64 = sub @f64 $04.0, $05.0
	movsd xmm10, xmm9
	subsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $06.0
	# $07.0 @f64 = $01.0
	# ret $07.0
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
	.Lfloat2: .double	8.5
	.Lfloat3: .double	50.5
	.Lfloat4: .double	42
	.Lfloat5: .double	42
.section .rodata
	.Ltext6: .string	"arkoi_language/e2e/programs/parameters.ark:18:12: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/parameters.ark:21:12: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/parameters.ark:40:12: The difference doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/parameters.ark:43:12: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/parameters.ark:43:22: The product doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/parameters.ark:43:12: The product doesn't fit into @s32\012"
