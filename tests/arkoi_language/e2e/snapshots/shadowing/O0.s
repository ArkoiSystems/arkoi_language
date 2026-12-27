.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/shadowing.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = 5
	.loc 1 2 0
	mov eax, 5
	# arg @s32 5
	# $04.0 @s32 = call[arkoi] shadow_parameter, 1
	mov edi, 5
	call "arkoi_shadow_parameter"
	# $05.0 @s32 = 6
	.loc 1 2 0
	mov ecx, 6
	# $06.0 @bool = neq @s32 $04.0, 6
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
	# $08.0 @s32 = 5
	.loc 1 4 0
	mov eax, 5
	# arg @s32 5
	# $10.0 @s32 = call[arkoi] shadow_in_branch, 1
	mov edi, 5
	call "arkoi_shadow_in_branch"
	# $11.0 @s32 = 115
	.loc 1 4 0
	mov ecx, 115
	# $12.0 @bool = neq @s32 $10.0, 115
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
	# $14.0 @s32 = 3
	.loc 1 6 0
	mov eax, 3
	# arg @s32 3
	# $16.0 @s32 = call[arkoi] shadow_in_loop, 1
	mov edi, 3
	call "arkoi_shadow_in_loop"
	mov ecx, eax
	# $17.0 @s32 = 33
	.loc 1 6 0
	mov eax, 33
	# $18.0 @bool = neq @s32 $16.0, 33
	cmp ecx, 33
	setne al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $20.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# arg @s32 2
	# $22.0 @f64 = call[arkoi] shadow_with_other_type, 1
	mov edi, 2
	call "arkoi_shadow_with_other_type"
	movsd xmm8, xmm0
	# $23.0 @f64 = 2.5
	.loc 1 8 0
	movsd xmm9, QWORD PTR [rip + .Lfloat0]
	# $24.0 @bool = neq @f64 $22.0, 2.5
	ucomisd xmm8, QWORD PTR [rip + .Lfloat1]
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
	# $26.0 @s32 = 1
	.loc 1 10 0
	mov eax, 1
	# arg @s32 1
	# $28.0 @s32 = call[arkoi] shadow_twice, 1
	mov edi, 1
	call "arkoi_shadow_twice"
	# $29.0 @s32 = 111
	.loc 1 10 0
	mov ecx, 111
	# $30.0 @bool = neq @s32 $28.0, 111
	cmp eax, 111
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# $32.0 @s32 = 0
	.loc 1 12 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $33.0 @s32 = $01.5
	# ret $33.0
	leave
	ret
.LL14:
	# $31.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.1 @s32 = 5
	mov eax, 5
	# $01.5 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.2 @s32 = 4
	mov eax, 4
	# $01.5 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.3 @s32 = 3
	mov eax, 3
	# $01.5 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.4 @s32 = 2
	mov eax, 2
	# $01.5 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.6 @s32 = 1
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
	# $04.0 @s32 = $02.0
	.loc 1 16 0
	# $05.0 @s32 = 1
	mov ecx, 1
	# $06.0 @s32 = add @s32 $04.0, 1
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
	# $03.0 @s32 = $06.0
	.loc 1 16 0
	mov eax, ecx
	# $08.0 @s32 = $03.0
	.loc 1 17 0
	# $01.0 @s32 = $08.0
	# $09.0 @s32 = $01.0
	# ret $09.0
	ret
.LL19:
	# stop "The sum doesn't fit into @s32"
	.loc 1 16 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_parameter", .-"arkoi_shadow_parameter"

.global "arkoi_shadow_in_branch"
.type "arkoi_shadow_in_branch", @function
"arkoi_shadow_in_branch":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $04.0 @s32 = 0
	.loc 1 21 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov esi, 0
	# $05.0 @s32 = $02.0
	.loc 1 22 0
	mov edx, ecx
	# $06.0 @s32 = 0
	mov eax, 0
	# $07.0 @bool = gth @s32 $05.0, 0
	cmp edx, 0
	setg al
	# if $07.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# $03.1 @s32 = $03.0
	mov eax, esi
	# goto L25
	jmp .LL25
.LL25:
	# $18.0 @s32 = $03.1
	.loc 1 26 0
	mov edx, eax
	# $19.0 @s32 = $02.0
	mov eax, ecx
	# $20.0 @s32 = add @s32 $18.0, $19.0
	mov r10d, edx
	add r10d, eax
	mov eax, r10d
	# $21.0 @bool = status overflow $20.0
	seto cl
	# if $21.0 then L30 else L31
	test cl, cl
	jnz .LL30
	jmp .LL31
.LL31:
	# $01.0 @s32 = $20.0
	.loc 1 26 0
	# $22.0 @s32 = $01.0
	# ret $22.0
	ret
.LL30:
	# stop "The sum doesn't fit into @s32"
	.loc 1 26 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 79
	jmp .Lstop
.LL23:
	# $09.0 @s32 = $02.0
	.loc 1 23 0
	mov eax, ecx
	# $10.0 @s32 = 2
	mov edx, 2
	# $11.0 @s32 = mul @s32 $09.0, 2
	mov r10d, eax
	imul r10d, 2
	mov edx, r10d
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# $08.0 @s32 = $11.0
	.loc 1 23 0
	mov eax, edx
	# $13.0 @s32 = $08.0
	.loc 1 24 0
	# $14.0 @s32 = 100
	mov edx, 100
	# $15.0 @s32 = add @s32 $13.0, 100
	mov r10d, eax
	add r10d, 100
	mov edx, r10d
	# $16.0 @bool = status overflow $15.0
	seto al
	# if $16.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $08.1 @s32 = $15.0
	.loc 1 24 0
	mov eax, edx
	# $17.0 @s32 = $08.1
	.loc 1 25 0
	# $03.2 @s32 = $17.0
	# $03.1 @s32 = $03.2
	# goto L25
	jmp .LL25
.LL28:
	# stop "The sum doesn't fit into @s32"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 79
	jmp .Lstop
.LL26:
	# stop "The product doesn't fit into @s32"
	.loc 1 23 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 83
	jmp .Lstop
.size "arkoi_shadow_in_branch", .-"arkoi_shadow_in_branch"

.global "arkoi_shadow_in_loop"
.type "arkoi_shadow_in_loop", @function
"arkoi_shadow_in_loop":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $04.0 @s32 = 10
	.loc 1 30 0
	mov ecx, 10
	# $03.0 @s32 = 10
	mov ecx, 10
	# $06.0 @s32 = 0
	.loc 1 31 0
	mov ecx, 0
	# $05.0 @s32 = 0
	mov ecx, 0
	# $05.1 @s32 = $05.0
	mov esi, ecx
	# $02.1 @s32 = $02.0
	mov edx, eax
	# goto L34
	jmp .LL34
.LL34:
	# $07.0 @s32 = $02.1
	.loc 1 32 0
	mov ecx, edx
	# $08.0 @s32 = 0
	mov eax, 0
	# $09.0 @bool = gth @s32 $07.0, 0
	cmp ecx, 0
	setg al
	# if $09.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# $23.0 @s32 = $05.1
	.loc 1 36 0
	mov eax, esi
	# $01.0 @s32 = $23.0
	# $24.0 @s32 = $01.0
	# ret $24.0
	ret
.LL35:
	# $11.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = add @s32 10, 1
	mov r10d, 10
	add r10d, 1
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto cl
	# if $14.0 then L37 else L38
	test cl, cl
	jnz .LL37
	jmp .LL38
.LL38:
	# $10.0 @s32 = $13.0
	.loc 1 33 0
	mov ecx, eax
	# $15.0 @s32 = $05.1
	.loc 1 34 0
	mov eax, esi
	# $16.0 @s32 = $10.0
	# $17.0 @s32 = add @s32 $15.0, $16.0
	mov r10d, eax
	add r10d, ecx
	mov ecx, r10d
	# $18.0 @bool = status overflow $17.0
	seto al
	# if $18.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $05.2 @s32 = $17.0
	.loc 1 34 0
	mov eax, ecx
	# $19.0 @s32 = $02.1
	.loc 1 35 0
	mov ecx, edx
	# $20.0 @s32 = 1
	mov edx, 1
	# $21.0 @s32 = sub @s32 $19.0, 1
	sub ecx, 1
	# $22.0 @bool = status overflow $21.0
	seto dl
	# if $22.0 then L41 else L42
	test dl, dl
	jnz .LL41
	jmp .LL42
.LL42:
	# $02.2 @s32 = $21.0
	.loc 1 35 0
	# $05.1 @s32 = $05.2
	mov esi, eax
	# $02.1 @s32 = $02.2
	mov edx, ecx
	# goto L34
	jmp .LL34
.LL41:
	# stop "The difference doesn't fit into @s32"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 86
	jmp .Lstop
.LL39:
	# stop "The sum doesn't fit into @s32"
	.loc 1 34 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 79
	jmp .Lstop
.LL37:
	# stop "The sum doesn't fit into @s32"
	.loc 1 33 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 79
	jmp .Lstop
.size "arkoi_shadow_in_loop", .-"arkoi_shadow_in_loop"

.global "arkoi_shadow_with_other_type"
.type "arkoi_shadow_with_other_type", @function
"arkoi_shadow_with_other_type":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 39 0
	# $05.0 @f64 = cast @s32 $04.0
	cvtsi2sd xmm10, eax
	movsd xmm8, xmm10
	# $03.0 @f64 = $05.0
	# $06.0 @f64 = $03.0
	.loc 1 40 0
	movsd xmm9, xmm8
	# $07.0 @f64 = 0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# $08.0 @f64 = add @f64 $06.0, 0.5
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat10]
	movsd xmm8, xmm10
	# $01.0 @f64 = $08.0
	# $09.0 @f64 = $01.0
	# ret $09.0
	movsd xmm0, xmm8
	ret
.size "arkoi_shadow_with_other_type", .-"arkoi_shadow_with_other_type"

.global "arkoi_shadow_twice"
.type "arkoi_shadow_twice", @function
"arkoi_shadow_twice":
	# $02.0 @s32 = $n.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 43 0
	# $05.0 @s32 = 10
	mov ecx, 10
	# $06.0 @s32 = add @s32 $04.0, 10
	mov r10d, eax
	add r10d, 10
	mov ecx, r10d
	# $07.0 @bool = status overflow $06.0
	seto al
	# if $07.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $03.0 @s32 = $06.0
	.loc 1 43 0
	mov eax, ecx
	# $08.0 @bool = 1
	.loc 1 44 0
	mov cl, 1
	# goto L49
	jmp .LL49
.LL49:
	# $10.0 @s32 = $03.0
	.loc 1 45 0
	mov ecx, eax
	# $11.0 @s32 = 100
	mov eax, 100
	# $12.0 @s32 = add @s32 $10.0, 100
	mov r10d, ecx
	add r10d, 100
	mov eax, r10d
	# $13.0 @bool = status overflow $12.0
	seto cl
	# if $13.0 then L52 else L53
	test cl, cl
	jnz .LL52
	jmp .LL53
.LL53:
	# $09.0 @s32 = $12.0
	.loc 1 45 0
	# $14.0 @s32 = $09.0
	.loc 1 46 0
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL52:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 79
	jmp .Lstop
.LL47:
	# stop "The sum doesn't fit into @s32"
	.loc 1 43 0
	lea rsi, QWORD PTR [rip + .Ltext12]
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
	.Lfloat1: .double	2.5
	.Lfloat9: .double	0.5
	.Lfloat10: .double	0.5
.section .rodata
	.Ltext2: .string	"arkoi_language/e2e/programs/shadowing.ark:16:14: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/shadowing.ark:26:12: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/shadowing.ark:24:13: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/shadowing.ark:23:18: The product doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/shadowing.ark:35:13: The difference doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/shadowing.ark:34:15: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/shadowing.ark:33:22: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/shadowing.ark:45:18: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/shadowing.ark:43:14: The sum doesn't fit into @s32\012"
