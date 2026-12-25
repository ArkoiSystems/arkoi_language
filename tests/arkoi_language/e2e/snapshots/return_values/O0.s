.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/return_values.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] constants, 0
	.loc 1 2 0
	call "arkoi_constants"
	mov ecx, eax
	# $03.0 @s32 = 0
	.loc 1 2 0
	mov eax, 0
	# $04.0 @bool = neq @s32 $02.0, 0
	cmp ecx, 0
	setne al
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s32 = call[arkoi] parameters, 0
	.loc 1 4 0
	call "arkoi_parameters"
	mov ecx, eax
	# $07.0 @s32 = 0
	.loc 1 4 0
	mov eax, 0
	# $08.0 @bool = neq @s32 $06.0, 0
	cmp ecx, 0
	setne al
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s32 = call[arkoi] live_across_calls, 0
	.loc 1 6 0
	call "arkoi_live_across_calls"
	# $11.0 @s32 = 0
	.loc 1 6 0
	mov ecx, 0
	# $12.0 @bool = neq @s32 $10.0, 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# $14.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $15.0 @s32 = $01.3
	# ret $15.0
	leave
	ret
.LL8:
	# $13.0 @s32 = call[arkoi] live_across_calls, 0
	.loc 1 7 0
	call "arkoi_live_across_calls"
	# $01.1 @s32 = $13.0
	.loc 1 7 0
	# $01.3 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] parameters, 0
	.loc 1 5 0
	call "arkoi_parameters"
	# $01.2 @s32 = $09.0
	.loc 1 5 0
	# $01.3 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] constants, 0
	.loc 1 3 0
	call "arkoi_constants"
	# $01.4 @s32 = $05.0
	.loc 1 3 0
	# $01.3 @s32 = $01.4
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_constants"
.type "arkoi_constants", @function
"arkoi_constants":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] seven, 0
	.loc 1 12 0
	call "arkoi_seven"
	mov ecx, eax
	# $03.0 @s32 = 7
	.loc 1 12 0
	mov eax, 7
	# $04.0 @bool = neq @s32 $02.0, 7
	cmp ecx, 7
	setne al
	# if $04.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $06.0 @s32 = call[arkoi] negative, 0
	.loc 1 14 0
	call "arkoi_negative"
	mov ecx, eax
	# $07.0 @s32 = -7
	.loc 1 14 0
	mov eax, -7
	# $08.0 @bool = neq @s32 $06.0, -7
	cmp ecx, -7
	setne al
	# if $08.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $10.0 @s64 = call[arkoi] wide, 0
	.loc 1 16 0
	call "arkoi_wide"
	mov rcx, rax
	# $11.0 @s64 = -5000000000
	.loc 1 16 0
	mov rax, -5000000000
	# $12.0 @bool = neq @s64 $10.0, -5000000000
	mov r11, -5000000000
	cmp rcx, r11
	setne al
	# if $12.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $14.0 @f64 = call[arkoi] half, 0
	.loc 1 18 0
	call "arkoi_half"
	movsd xmm9, xmm0
	# $15.0 @f64 = 0.5
	.loc 1 18 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $16.0 @bool = neq @f64 $14.0, 0.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $16.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# goto L24
	jmp .LL24
.LL24:
	# $18.0 @f32 = call[arkoi] single_half, 0
	.loc 1 20 0
	call "arkoi_single_half"
	movss xmm9, xmm0
	# $19.0 @f32 = 0.5
	.loc 1 20 0
	movss xmm8, DWORD PTR [rip + .Lfloat2]
	# $20.0 @bool = neq @f32 $18.0, 0.5
	ucomiss xmm9, DWORD PTR [rip + .Lfloat3]
	setne al
	setp r10b
	or al, r10b
	# if $20.0 then L25 else L26
	test al, al
	jnz .LL25
	jmp .LL26
.LL26:
	# goto L27
	jmp .LL27
.LL27:
	# $22.0 @bool = call[arkoi] yes, 0
	.loc 1 22 0
	call "arkoi_yes"
	mov cl, al
	# $23.0 @bool = 0
	.loc 1 22 0
	mov al, 0
	# $24.0 @bool = equ @bool $22.0, 0
	cmp cl, 0
	sete al
	# if $24.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $26.0 @s32 = 0
	.loc 1 24 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.6 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $27.0 @s32 = $01.6
	# ret $27.0
	leave
	ret
.LL28:
	# $25.0 @s32 = 6
	.loc 1 23 0
	mov eax, 6
	# $01.1 @s32 = 6
	mov eax, 6
	# $01.6 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL25:
	# $21.0 @s32 = 5
	.loc 1 21 0
	mov eax, 5
	# $01.2 @s32 = 5
	mov eax, 5
	# $01.6 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL22:
	# $17.0 @s32 = 4
	.loc 1 19 0
	mov eax, 4
	# $01.3 @s32 = 4
	mov eax, 4
	# $01.6 @s32 = $01.3
	# goto L12
	jmp .LL12
.LL19:
	# $13.0 @s32 = 3
	.loc 1 17 0
	mov eax, 3
	# $01.4 @s32 = 3
	mov eax, 3
	# $01.6 @s32 = $01.4
	# goto L12
	jmp .LL12
.LL16:
	# $09.0 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.5 @s32 = 2
	mov eax, 2
	# $01.6 @s32 = $01.5
	# goto L12
	jmp .LL12
.LL13:
	# $05.0 @s32 = 1
	.loc 1 13 0
	mov eax, 1
	# $01.7 @s32 = 1
	mov eax, 1
	# $01.6 @s32 = $01.7
	# goto L12
	jmp .LL12
.size "arkoi_constants", .-"arkoi_constants"

.global "arkoi_parameters"
.type "arkoi_parameters", @function
"arkoi_parameters":
	enter 0, 0
	# $02.0 @s32 = 42
	.loc 1 28 0
	mov eax, 42
	# $03.0 @s32 = 7
	mov eax, 7
	# arg @s32 42
	# arg @s32 7
	# $06.0 @s32 = call[arkoi] first, 2
	mov edi, 42
	mov esi, 7
	call "arkoi_first"
	# $07.0 @s32 = 42
	.loc 1 28 0
	mov ecx, 42
	# $08.0 @bool = neq @s32 $06.0, 42
	cmp eax, 42
	setne al
	# if $08.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $10.0 @s32 = 7
	.loc 1 30 0
	mov eax, 7
	# $11.0 @s32 = 42
	mov eax, 42
	# arg @s32 7
	# arg @s32 42
	# $14.0 @s32 = call[arkoi] second, 2
	mov edi, 7
	mov esi, 42
	call "arkoi_second"
	mov ecx, eax
	# $15.0 @s32 = 42
	.loc 1 30 0
	mov eax, 42
	# $16.0 @bool = neq @s32 $14.0, 42
	cmp ecx, 42
	setne al
	# if $16.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $18.0 @f64 = 7.5
	.loc 1 32 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $19.0 @f64 = 42.5
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# arg @f64 7.5
	# arg @f64 42.5
	# $22.0 @f64 = call[arkoi] second_float, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	movsd xmm1, QWORD PTR [rip + .Lfloat7]
	call "arkoi_second_float"
	movsd xmm9, xmm0
	# $23.0 @f64 = 42.5
	.loc 1 32 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $24.0 @bool = neq @f64 $22.0, 42.5
	ucomisd xmm9, QWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $24.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $26.0 @s32 = 0
	.loc 1 34 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# $27.0 @s32 = $01.3
	# ret $27.0
	leave
	ret
.LL39:
	# $25.0 @s32 = 9
	.loc 1 33 0
	mov eax, 9
	# $01.1 @s32 = 9
	mov eax, 9
	# $01.3 @s32 = $01.1
	# goto L32
	jmp .LL32
.LL36:
	# $17.0 @s32 = 8
	.loc 1 31 0
	mov eax, 8
	# $01.2 @s32 = 8
	mov eax, 8
	# $01.3 @s32 = $01.2
	# goto L32
	jmp .LL32
.LL33:
	# $09.0 @s32 = 7
	.loc 1 29 0
	mov eax, 7
	# $01.4 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.4
	# goto L32
	jmp .LL32
.size "arkoi_parameters", .-"arkoi_parameters"

.global "arkoi_live_across_calls"
.type "arkoi_live_across_calls", @function
"arkoi_live_across_calls":
	enter 0, 0
	# $02.0 @s32 = 41
	.loc 1 38 0
	mov eax, 41
	# arg @s32 41
	# $04.0 @s32 = call[arkoi] returned_after_call, 1
	mov edi, 41
	call "arkoi_returned_after_call"
	mov ecx, eax
	# $05.0 @s32 = 42
	.loc 1 38 0
	mov eax, 42
	# $06.0 @bool = neq @s32 $04.0, 42
	cmp ecx, 42
	setne al
	# if $06.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $08.0 @s32 = 0
	.loc 1 40 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# $09.0 @s32 = $01.1
	# ret $09.0
	leave
	ret
.LL44:
	# $07.0 @s32 = 10
	.loc 1 39 0
	mov eax, 10
	# $01.2 @s32 = 10
	mov eax, 10
	# $01.1 @s32 = $01.2
	# goto L43
	jmp .LL43
.size "arkoi_live_across_calls", .-"arkoi_live_across_calls"

.global "arkoi_seven"
.type "arkoi_seven", @function
"arkoi_seven":
	# $02.0 @s32 = 7
	.loc 1 43 0
	mov eax, 7
	# $01.0 @s32 = 7
	mov eax, 7
	# $03.0 @s32 = 7
	mov eax, 7
	# ret 7
	mov eax, 7
	ret
.size "arkoi_seven", .-"arkoi_seven"

.global "arkoi_negative"
.type "arkoi_negative", @function
"arkoi_negative":
	# $02.0 @s32 = -7
	.loc 1 46 0
	mov eax, -7
	# $01.0 @s32 = -7
	mov eax, -7
	# $03.0 @s32 = -7
	mov eax, -7
	# ret -7
	mov eax, -7
	ret
.size "arkoi_negative", .-"arkoi_negative"

.global "arkoi_wide"
.type "arkoi_wide", @function
"arkoi_wide":
	# $02.0 @s64 = -5000000000
	.loc 1 49 0
	mov rax, -5000000000
	# $01.0 @s64 = -5000000000
	mov rax, -5000000000
	# $03.0 @s64 = -5000000000
	mov rax, -5000000000
	# ret -5000000000
	mov rax, -5000000000
	ret
.size "arkoi_wide", .-"arkoi_wide"

.global "arkoi_half"
.type "arkoi_half", @function
"arkoi_half":
	# $02.0 @f64 = 0.5
	.loc 1 52 0
	movsd xmm8, QWORD PTR [rip + .Lfloat10]
	# $01.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat11]
	# $03.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# ret 0.5
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	ret
.size "arkoi_half", .-"arkoi_half"

.global "arkoi_single_half"
.type "arkoi_single_half", @function
"arkoi_single_half":
	# $02.0 @f32 = 0.5
	.loc 1 55 0
	movss xmm8, DWORD PTR [rip + .Lfloat14]
	# $01.0 @f32 = 0.5
	movss xmm8, DWORD PTR [rip + .Lfloat15]
	# $03.0 @f32 = 0.5
	movss xmm8, DWORD PTR [rip + .Lfloat16]
	# ret 0.5
	movss xmm0, DWORD PTR [rip + .Lfloat17]
	ret
.size "arkoi_single_half", .-"arkoi_single_half"

.global "arkoi_yes"
.type "arkoi_yes", @function
"arkoi_yes":
	# $02.0 @bool = 1
	.loc 1 58 0
	mov al, 1
	# $01.0 @bool = 1
	mov al, 1
	# $03.0 @bool = 1
	mov al, 1
	# ret 1
	mov al, 1
	ret
.size "arkoi_yes", .-"arkoi_yes"

.global "arkoi_first"
.type "arkoi_first", @function
"arkoi_first":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $02.0
	.loc 1 61 0
	mov eax, ecx
	# $01.0 @s32 = $04.0
	# $05.0 @s32 = $01.0
	# ret $05.0
	ret
.size "arkoi_first", .-"arkoi_first"

.global "arkoi_second"
.type "arkoi_second", @function
"arkoi_second":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $b.0
	mov eax, esi
	# $04.0 @s32 = $03.0
	.loc 1 64 0
	# $01.0 @s32 = $04.0
	# $05.0 @s32 = $01.0
	# ret $05.0
	ret
.size "arkoi_second", .-"arkoi_second"

.global "arkoi_second_float"
.type "arkoi_second_float", @function
"arkoi_second_float":
	# $02.0 @f64 = $a.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @f64 = $03.0
	.loc 1 67 0
	# $01.0 @f64 = $04.0
	# $05.0 @f64 = $01.0
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_second_float", .-"arkoi_second_float"

.global "arkoi_increment"
.type "arkoi_increment", @function
"arkoi_increment":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $02.0
	.loc 1 70 0
	mov ecx, eax
	# $04.0 @s32 = 1
	mov eax, 1
	# $05.0 @s32 = add @s32 $03.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $06.0 @bool = status overflow $05.0
	seto cl
	# if $06.0 then L67 else L68
	test cl, cl
	jnz .LL67
	jmp .LL68
.LL68:
	# $01.0 @s32 = $05.0
	.loc 1 70 0
	# $07.0 @s32 = $01.0
	# ret $07.0
	ret
.LL67:
	# stop "The sum doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_increment", .-"arkoi_increment"

.global "arkoi_returned_after_call"
.type "arkoi_returned_after_call", @function
"arkoi_returned_after_call":
	enter 8, 0
	push rbx
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 73 0
	# arg @s32 $04.0
	# $06.0 @s32 = call[arkoi] increment, 1
	mov edi, eax
	call "arkoi_increment"
	# $03.0 @s32 = $06.0
	.loc 1 73 0
	mov ebx, eax
	# $07.0 @s32 = 100
	.loc 1 74 0
	mov eax, 100
	# arg @s32 100
	# $09.0 @s32 = call[arkoi] increment, 1
	mov edi, 100
	call "arkoi_increment"
	# $10.0 @s32 = $03.0
	.loc 1 75 0
	mov eax, ebx
	# $01.0 @s32 = $10.0
	# $11.0 @s32 = $01.0
	# ret $11.0
	pop rbx
	leave
	ret
.size "arkoi_returned_after_call", .-"arkoi_returned_after_call"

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
	.Lfloat2: .float	0.5
	.Lfloat3: .float	0.5
	.Lfloat4: .double	7.5
	.Lfloat5: .double	42.5
	.Lfloat6: .double	7.5
	.Lfloat7: .double	42.5
	.Lfloat8: .double	42.5
	.Lfloat9: .double	42.5
	.Lfloat10: .double	0.5
	.Lfloat11: .double	0.5
	.Lfloat12: .double	0.5
	.Lfloat13: .double	0.5
	.Lfloat14: .float	0.5
	.Lfloat15: .float	0.5
	.Lfloat16: .float	0.5
	.Lfloat17: .float	0.5
.section .rodata
	.Ltext18: .string	"arkoi_language/e2e/programs/return_values.ark:70:12: The sum doesn't fit into @s32\012"
