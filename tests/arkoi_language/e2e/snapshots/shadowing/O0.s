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
	add eax, 1
	# $03.0 @s32 = $06.0
	# $07.0 @s32 = $03.0
	.loc 1 17 0
	# $01.0 @s32 = $07.0
	# $08.0 @s32 = $01.0
	# ret $08.0
	ret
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
	mov edx, 0
	# $05.0 @s32 = $02.0
	.loc 1 22 0
	mov eax, ecx
	# $06.0 @s32 = 0
	mov esi, 0
	# $07.0 @bool = gth @s32 $05.0, 0
	cmp eax, 0
	setg al
	# if $07.0 then L21 else L22
	test al, al
	jnz .LL21
	jmp .LL22
.LL22:
	# $03.1 @s32 = $03.0
	mov eax, edx
	# goto L23
	jmp .LL23
.LL23:
	# $16.0 @s32 = $03.1
	.loc 1 26 0
	# $17.0 @s32 = $02.0
	# $18.0 @s32 = add @s32 $16.0, $17.0
	add eax, ecx
	# $01.0 @s32 = $18.0
	# $19.0 @s32 = $01.0
	# ret $19.0
	ret
.LL21:
	# $09.0 @s32 = $02.0
	.loc 1 23 0
	mov eax, ecx
	# $10.0 @s32 = 2
	mov edx, 2
	# $11.0 @s32 = mul @s32 $09.0, 2
	imul eax, 2
	# $08.0 @s32 = $11.0
	# $12.0 @s32 = $08.0
	.loc 1 24 0
	# $13.0 @s32 = 100
	mov edx, 100
	# $14.0 @s32 = add @s32 $12.0, 100
	add eax, 100
	# $08.1 @s32 = $14.0
	# $15.0 @s32 = $08.1
	.loc 1 25 0
	# $03.2 @s32 = $15.0
	# $03.1 @s32 = $03.2
	# goto L23
	jmp .LL23
.size "arkoi_shadow_in_branch", .-"arkoi_shadow_in_branch"

.global "arkoi_shadow_in_loop"
.type "arkoi_shadow_in_loop", @function
"arkoi_shadow_in_loop":
	# $02.0 @s32 = $n.0
	mov ecx, edi
	# $04.0 @s32 = 10
	.loc 1 30 0
	mov eax, 10
	# $03.0 @s32 = 10
	mov eax, 10
	# $06.0 @s32 = 0
	.loc 1 31 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov eax, 0
	# $05.1 @s32 = $05.0
	mov esi, eax
	# $02.1 @s32 = $02.0
	mov edx, ecx
	# goto L26
	jmp .LL26
.LL26:
	# $07.0 @s32 = $02.1
	.loc 1 32 0
	mov ecx, edx
	# $08.0 @s32 = 0
	mov eax, 0
	# $09.0 @bool = gth @s32 $07.0, 0
	cmp ecx, 0
	setg al
	# if $09.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# $20.0 @s32 = $05.1
	.loc 1 36 0
	mov eax, esi
	# $01.0 @s32 = $20.0
	# $21.0 @s32 = $01.0
	# ret $21.0
	ret
.LL27:
	# $11.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = add @s32 10, 1
	mov r10d, 10
	add r10d, 1
	mov eax, r10d
	# $10.0 @s32 = $13.0
	# $14.0 @s32 = $05.1
	.loc 1 34 0
	mov ecx, esi
	# $15.0 @s32 = $10.0
	# $16.0 @s32 = add @s32 $14.0, $15.0
	mov r10d, ecx
	add r10d, eax
	mov eax, r10d
	# $05.2 @s32 = $16.0
	mov ecx, eax
	# $17.0 @s32 = $02.1
	.loc 1 35 0
	# $18.0 @s32 = 1
	mov eax, 1
	# $19.0 @s32 = sub @s32 $17.0, 1
	mov r10d, edx
	sub r10d, 1
	mov eax, r10d
	# $02.2 @s32 = $19.0
	# $05.1 @s32 = $05.2
	mov esi, ecx
	# $02.1 @s32 = $02.2
	mov edx, eax
	# goto L26
	jmp .LL26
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
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $08.0 @f64 = add @f64 $06.0, 0.5
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat3]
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
	add eax, 10
	# $03.0 @s32 = $06.0
	mov ecx, eax
	# $07.0 @bool = 1
	.loc 1 44 0
	mov al, 1
	# $09.0 @s32 = $03.0
	.loc 1 45 0
	# $10.0 @s32 = 100
	mov eax, 100
	# $11.0 @s32 = add @s32 $09.0, 100
	mov r10d, ecx
	add r10d, 100
	mov eax, r10d
	# $08.0 @s32 = $11.0
	# $12.0 @s32 = $08.0
	.loc 1 46 0
	# $01.0 @s32 = $12.0
	# $13.0 @s32 = $01.0
	# ret $13.0
	ret
.size "arkoi_shadow_twice", .-"arkoi_shadow_twice"

.section .data
	.Lfloat0: .double	2.5
	.Lfloat1: .double	2.5
	.Lfloat2: .double	0.5
	.Lfloat3: .double	0.5
