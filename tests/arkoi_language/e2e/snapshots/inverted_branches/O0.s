.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/inverted_branches.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 16, 0
	# $02.0 @f64 = 1
	.loc 1 2 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $03.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $04.0 @bool = 1
	mov al, 1
	# arg @f64 1
	# arg @f64 1
	# arg @bool 1
	# $08.0 @s32 = call[arkoi] both_equal, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	movsd xmm1, QWORD PTR [rip + .Lfloat3]
	mov dil, 1
	call "arkoi_both_equal"
	mov ecx, eax
	# $09.0 @s32 = 1
	.loc 1 2 0
	mov eax, 1
	# $10.0 @bool = neq @s32 $08.0, 1
	cmp ecx, 1
	# if $10.0 then L2 else L4
	jne .LL2
.LL4:
	# $12.0 @f64 = 1
	.loc 1 4 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $13.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# $14.0 @bool = 1
	mov al, 1
	# arg @f64 1
	# arg @f64 2
	# arg @bool 1
	# $18.0 @s32 = call[arkoi] both_equal, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	movsd xmm1, QWORD PTR [rip + .Lfloat7]
	mov dil, 1
	call "arkoi_both_equal"
	# $19.0 @s32 = 0
	.loc 1 4 0
	mov ecx, 0
	# $20.0 @bool = neq @s32 $18.0, 0
	cmp eax, 0
	# if $20.0 then L5 else L7
	jne .LL5
.LL7:
	# $22.0 @f64 = 0
	.loc 1 6 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# arg @f64 0
	# $24.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat9]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 8], xmm0
	# $25.0 @f64 = 0
	.loc 1 6 0
	movsd xmm8, QWORD PTR [rip + .Lfloat10]
	# arg @f64 0
	# $27.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# $28.0 @bool = 1
	.loc 1 6 0
	mov al, 1
	# arg @f64 $24.0
	# arg @f64 $27.0
	# arg @bool 1
	# $32.0 @s32 = call[arkoi] both_equal, 3
	movsd xmm0, QWORD PTR [rbp - 8]
	movsd xmm1, xmm8
	mov dil, 1
	call "arkoi_both_equal"
	mov ecx, eax
	# $33.0 @s32 = 0
	.loc 1 6 0
	mov eax, 0
	# $34.0 @bool = neq @s32 $32.0, 0
	cmp ecx, 0
	# if $34.0 then L8 else L10
	jne .LL8
.LL10:
	# $36.0 @f64 = 1
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# $37.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat13]
	# $38.0 @bool = 1
	mov al, 1
	# arg @f64 1
	# arg @f64 1
	# arg @bool 1
	# $42.0 @s32 = call[arkoi] both_unequal, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	movsd xmm1, QWORD PTR [rip + .Lfloat15]
	mov dil, 1
	call "arkoi_both_unequal"
	mov ecx, eax
	# $43.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $44.0 @bool = neq @s32 $42.0, 0
	cmp ecx, 0
	# if $44.0 then L11 else L13
	jne .LL11
.LL13:
	# $46.0 @f64 = 1
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $47.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat17]
	# $48.0 @bool = 1
	mov al, 1
	# arg @f64 1
	# arg @f64 2
	# arg @bool 1
	# $52.0 @s32 = call[arkoi] both_unequal, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat18]
	movsd xmm1, QWORD PTR [rip + .Lfloat19]
	mov dil, 1
	call "arkoi_both_unequal"
	# $53.0 @s32 = 1
	.loc 1 10 0
	mov ecx, 1
	# $54.0 @bool = neq @s32 $52.0, 1
	cmp eax, 1
	# if $54.0 then L14 else L16
	jne .LL14
.LL16:
	# $56.0 @f64 = 0
	.loc 1 12 0
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# arg @f64 0
	# $58.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat21]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 16], xmm0
	# $59.0 @f64 = 0
	.loc 1 12 0
	movsd xmm8, QWORD PTR [rip + .Lfloat22]
	# arg @f64 0
	# $61.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat23]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# $62.0 @bool = 1
	.loc 1 12 0
	mov al, 1
	# arg @f64 $58.0
	# arg @f64 $61.0
	# arg @bool 1
	# $66.0 @s32 = call[arkoi] both_unequal, 3
	movsd xmm0, QWORD PTR [rbp - 16]
	movsd xmm1, xmm8
	mov dil, 1
	call "arkoi_both_unequal"
	# $67.0 @s32 = 1
	.loc 1 12 0
	mov ecx, 1
	# $68.0 @bool = neq @s32 $66.0, 1
	cmp eax, 1
	# if $68.0 then L17 else L19
	jne .LL17
.LL19:
	# $70.0 @f64 = 2
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# $71.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat25]
	# $72.0 @bool = 1
	mov al, 1
	# arg @f64 2
	# arg @f64 1
	# arg @bool 1
	# $76.0 @s32 = call[arkoi] both_greater, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat26]
	movsd xmm1, QWORD PTR [rip + .Lfloat27]
	mov dil, 1
	call "arkoi_both_greater"
	mov ecx, eax
	# $77.0 @s32 = 1
	.loc 1 14 0
	mov eax, 1
	# $78.0 @bool = neq @s32 $76.0, 1
	cmp ecx, 1
	# if $78.0 then L20 else L22
	jne .LL20
.LL22:
	# $80.0 @f64 = 1
	.loc 1 16 0
	movsd xmm8, QWORD PTR [rip + .Lfloat28]
	# $81.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat29]
	# $82.0 @bool = 1
	mov al, 1
	# arg @f64 1
	# arg @f64 1
	# arg @bool 1
	# $86.0 @s32 = call[arkoi] both_greater, 3
	movsd xmm0, QWORD PTR [rip + .Lfloat30]
	movsd xmm1, QWORD PTR [rip + .Lfloat31]
	mov dil, 1
	call "arkoi_both_greater"
	mov ecx, eax
	# $87.0 @s32 = 0
	.loc 1 16 0
	mov eax, 0
	# $88.0 @bool = neq @s32 $86.0, 0
	cmp ecx, 0
	# if $88.0 then L23 else L25
	jne .LL23
.LL25:
	# $90.0 @f64 = 0
	.loc 1 18 0
	movsd xmm8, QWORD PTR [rip + .Lfloat32]
	# arg @f64 0
	# $92.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat33]
	call "arkoi_nan_f64"
	movsd xmm9, xmm0
	# $93.0 @f64 = 1
	.loc 1 18 0
	movsd xmm8, QWORD PTR [rip + .Lfloat34]
	# $94.0 @bool = 1
	mov al, 1
	# arg @f64 $92.0
	# arg @f64 1
	# arg @bool 1
	# $98.0 @s32 = call[arkoi] both_greater, 3
	movsd xmm0, xmm9
	movsd xmm1, QWORD PTR [rip + .Lfloat35]
	mov dil, 1
	call "arkoi_both_greater"
	# $99.0 @s32 = 0
	.loc 1 18 0
	mov ecx, 0
	# $100.0 @bool = neq @s32 $98.0, 0
	cmp eax, 0
	# if $100.0 then L26 else L28
	jne .LL26
.LL28:
	# $102.0 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $103.0 @s32 = 2
	mov eax, 2
	# $104.0 @bool = 1
	mov al, 1
	# arg @s32 1
	# arg @s32 2
	# arg @bool 1
	# $108.0 @s32 = call[arkoi] both_less, 3
	mov edi, 1
	mov esi, 2
	mov dl, 1
	call "arkoi_both_less"
	mov ecx, eax
	# $109.0 @s32 = 1
	.loc 1 20 0
	mov eax, 1
	# $110.0 @bool = neq @s32 $108.0, 1
	cmp ecx, 1
	# if $110.0 then L29 else L31
	jne .LL29
.LL31:
	# $112.0 @s32 = 2
	.loc 1 22 0
	mov eax, 2
	# $113.0 @s32 = 2
	mov eax, 2
	# $114.0 @bool = 1
	mov al, 1
	# arg @s32 2
	# arg @s32 2
	# arg @bool 1
	# $118.0 @s32 = call[arkoi] both_less, 3
	mov edi, 2
	mov esi, 2
	mov dl, 1
	call "arkoi_both_less"
	# $119.0 @s32 = 0
	.loc 1 22 0
	mov ecx, 0
	# $120.0 @bool = neq @s32 $118.0, 0
	cmp eax, 0
	# if $120.0 then L32 else L34
	jne .LL32
.LL34:
	# $122.0 @s32 = 1
	.loc 1 24 0
	mov eax, 1
	# $123.0 @s32 = 2
	mov eax, 2
	# $124.0 @bool = 0
	mov al, 0
	# arg @s32 1
	# arg @s32 2
	# arg @bool 0
	# $128.0 @s32 = call[arkoi] both_less, 3
	mov edi, 1
	mov esi, 2
	mov dl, 0
	call "arkoi_both_less"
	# $129.0 @s32 = 0
	.loc 1 24 0
	mov ecx, 0
	# $130.0 @bool = neq @s32 $128.0, 0
	cmp eax, 0
	# if $130.0 then L35 else L37
	jne .LL35
.LL37:
	# $132.0 @s32 = 0
	.loc 1 26 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.12 @s32 = $01.0
	# goto L1
.LL1:
	# $133.0 @s32 = $01.12
	# ret $133.0
	leave
	ret
.LL35:
	# $131.0 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.1 @s32 = 12
	mov eax, 12
	# $01.12 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL32:
	# $121.0 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.2 @s32 = 11
	mov eax, 11
	# $01.12 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL29:
	# $111.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.3 @s32 = 10
	mov eax, 10
	# $01.12 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL26:
	# $101.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.4 @s32 = 9
	mov eax, 9
	# $01.12 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL23:
	# $89.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.5 @s32 = 8
	mov eax, 8
	# $01.12 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL20:
	# $79.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.6 @s32 = 7
	mov eax, 7
	# $01.12 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL17:
	# $69.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.7 @s32 = 6
	mov eax, 6
	# $01.12 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL14:
	# $55.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.8 @s32 = 5
	mov eax, 5
	# $01.12 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL11:
	# $45.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.9 @s32 = 4
	mov eax, 4
	# $01.12 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL8:
	# $35.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.10 @s32 = 3
	mov eax, 3
	# $01.12 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL5:
	# $21.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.11 @s32 = 2
	mov eax, 2
	# $01.12 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL2:
	# $11.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.13 @s32 = 1
	mov eax, 1
	# $01.12 @s32 = $01.13
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_nan_f64"
.type "arkoi_nan_f64", @function
"arkoi_nan_f64":
	# $02.0 @f64 = $zero.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $02.0
	.loc 1 29 0
	movsd xmm9, xmm8
	# $04.0 @f64 = $02.0
	# $05.0 @f64 = div @f64 $03.0, $04.0
	movsd xmm10, xmm9
	divsd xmm10, xmm8
	movsd xmm8, xmm10
	# $01.0 @f64 = $05.0
	# $06.0 @f64 = $01.0
	# ret $06.0
	movsd xmm0, xmm8
	ret
.size "arkoi_nan_f64", .-"arkoi_nan_f64"

.global "arkoi_both_equal"
.type "arkoi_both_equal", @function
"arkoi_both_equal":
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @bool = $c.0
	mov cl, dil
	# $06.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov esi, 0
	# $07.0 @bool = 0
	.loc 1 34 0
	mov al, 0
	# $08.0 @bool = $04.0
	mov dl, cl
	# $07.1 @bool = $07.0
	mov cl, al
	# if $08.0 then L46 else L47
	test dl, dl
	jne .LL46
.LL47:
	# $12.0 @bool = $07.1
	.loc 1 34 0
	mov al, cl
	# if $12.0 then L42 else L43
	test al, al
	jne .LL42
.LL43:
	# $05.1 @s32 = $05.0
	mov eax, esi
	# goto L44
.LL44:
	# $14.0 @s32 = $05.1
	.loc 1 36 0
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL42:
	# $13.0 @s32 = 1
	.loc 1 35 0
	mov eax, 1
	# $05.2 @s32 = 1
	mov eax, 1
	# $05.1 @s32 = $05.2
	# goto L44
	jmp .LL44
.LL46:
	# $09.0 @f64 = $02.0
	.loc 1 34 0
	# $10.0 @f64 = $03.0
	# $11.0 @bool = equ @f64 $09.0, $10.0
	ucomisd xmm9, xmm8
	# $07.1 @bool = $07.0
	mov cl, al
	# if $11.0 then L45 else L47
	jp .LL47
	jne .LL47
.LL45:
	# $07.2 @bool = 1
	.loc 1 34 0
	mov al, 1
	# $07.1 @bool = $07.2
	mov cl, al
	# goto L47
	jmp .LL47
.size "arkoi_both_equal", .-"arkoi_both_equal"

.global "arkoi_both_unequal"
.type "arkoi_both_unequal", @function
"arkoi_both_unequal":
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @bool = $c.0
	mov cl, dil
	# $06.0 @s32 = 0
	.loc 1 40 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov esi, 0
	# $07.0 @bool = 0
	.loc 1 41 0
	mov al, 0
	# $08.0 @bool = $04.0
	mov dl, cl
	# $07.1 @bool = $07.0
	mov cl, al
	# if $08.0 then L54 else L55
	test dl, dl
	jne .LL54
.LL55:
	# $12.0 @bool = $07.1
	.loc 1 41 0
	mov al, cl
	# if $12.0 then L50 else L51
	test al, al
	jne .LL50
.LL51:
	# $05.1 @s32 = $05.0
	mov eax, esi
	# goto L52
.LL52:
	# $14.0 @s32 = $05.1
	.loc 1 43 0
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL50:
	# $13.0 @s32 = 1
	.loc 1 42 0
	mov eax, 1
	# $05.2 @s32 = 1
	mov eax, 1
	# $05.1 @s32 = $05.2
	# goto L52
	jmp .LL52
.LL54:
	# $09.0 @f64 = $02.0
	.loc 1 41 0
	# $10.0 @f64 = $03.0
	# $11.0 @bool = neq @f64 $09.0, $10.0
	ucomisd xmm9, xmm8
	# $07.1 @bool = $07.0
	mov cl, al
	# if $11.0 then L53 else L55
	jp .LL53
	je .LL55
.LL53:
	# $07.2 @bool = 1
	.loc 1 41 0
	mov al, 1
	# $07.1 @bool = $07.2
	mov cl, al
	# goto L55
	jmp .LL55
.size "arkoi_both_unequal", .-"arkoi_both_unequal"

.global "arkoi_both_greater"
.type "arkoi_both_greater", @function
"arkoi_both_greater":
	# $02.0 @f64 = $a.0
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $04.0 @bool = $c.0
	mov cl, dil
	# $06.0 @s32 = 0
	.loc 1 46 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov esi, 0
	# $07.0 @bool = 0
	.loc 1 47 0
	mov al, 0
	# $08.0 @bool = $04.0
	mov dl, cl
	# $07.1 @bool = $07.0
	mov cl, al
	# if $08.0 then L62 else L63
	test dl, dl
	jne .LL62
.LL63:
	# $12.0 @bool = $07.1
	.loc 1 47 0
	mov al, cl
	# if $12.0 then L58 else L59
	test al, al
	jne .LL58
.LL59:
	# $05.1 @s32 = $05.0
	mov eax, esi
	# goto L60
.LL60:
	# $14.0 @s32 = $05.1
	.loc 1 49 0
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL58:
	# $13.0 @s32 = 1
	.loc 1 48 0
	mov eax, 1
	# $05.2 @s32 = 1
	mov eax, 1
	# $05.1 @s32 = $05.2
	# goto L60
	jmp .LL60
.LL62:
	# $09.0 @f64 = $02.0
	.loc 1 47 0
	# $10.0 @f64 = $03.0
	# $11.0 @bool = gth @f64 $09.0, $10.0
	ucomisd xmm9, xmm8
	# $07.1 @bool = $07.0
	mov cl, al
	# if $11.0 then L61 else L63
	jbe .LL63
.LL61:
	# $07.2 @bool = 1
	.loc 1 47 0
	mov al, 1
	# $07.1 @bool = $07.2
	mov cl, al
	# goto L63
	jmp .LL63
.size "arkoi_both_greater", .-"arkoi_both_greater"

.global "arkoi_both_less"
.type "arkoi_both_less", @function
"arkoi_both_less":
	# $02.0 @s32 = $a.0
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $04.0 @bool = $c.0
	# $06.0 @s32 = 0
	.loc 1 52 0
	mov eax, 0
	# $05.0 @s32 = 0
	mov esi, 0
	# $07.0 @bool = 0
	.loc 1 53 0
	mov al, 0
	# $08.0 @bool = $04.0
	mov r8b, dl
	# $07.1 @bool = $07.0
	mov dl, al
	# if $08.0 then L70 else L71
	test r8b, r8b
	jne .LL70
.LL71:
	# $12.0 @bool = $07.1
	.loc 1 53 0
	mov al, dl
	# if $12.0 then L66 else L67
	test al, al
	jne .LL66
.LL67:
	# $05.1 @s32 = $05.0
	mov eax, esi
	# goto L68
.LL68:
	# $14.0 @s32 = $05.1
	.loc 1 55 0
	# $01.0 @s32 = $14.0
	# $15.0 @s32 = $01.0
	# ret $15.0
	ret
.LL66:
	# $13.0 @s32 = 1
	.loc 1 54 0
	mov eax, 1
	# $05.2 @s32 = 1
	mov eax, 1
	# $05.1 @s32 = $05.2
	# goto L68
	jmp .LL68
.LL70:
	# $09.0 @s32 = $02.0
	.loc 1 53 0
	mov edx, edi
	# $10.0 @s32 = $03.0
	# $11.0 @bool = lth @s32 $09.0, $10.0
	cmp edx, ecx
	# $07.1 @bool = $07.0
	mov dl, al
	# if $11.0 then L69 else L71
	jge .LL71
.LL69:
	# $07.2 @bool = 1
	.loc 1 53 0
	mov al, 1
	# $07.1 @bool = $07.2
	mov dl, al
	# goto L71
	jmp .LL71
.size "arkoi_both_less", .-"arkoi_both_less"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	1
	.Lfloat2: .double	1
	.Lfloat3: .double	1
	.Lfloat4: .double	1
	.Lfloat5: .double	2
	.Lfloat6: .double	1
	.Lfloat7: .double	2
	.Lfloat8: .double	0
	.Lfloat9: .double	0
	.Lfloat10: .double	0
	.Lfloat11: .double	0
	.Lfloat12: .double	1
	.Lfloat13: .double	1
	.Lfloat14: .double	1
	.Lfloat15: .double	1
	.Lfloat16: .double	1
	.Lfloat17: .double	2
	.Lfloat18: .double	1
	.Lfloat19: .double	2
	.Lfloat20: .double	0
	.Lfloat21: .double	0
	.Lfloat22: .double	0
	.Lfloat23: .double	0
	.Lfloat24: .double	2
	.Lfloat25: .double	1
	.Lfloat26: .double	2
	.Lfloat27: .double	1
	.Lfloat28: .double	1
	.Lfloat29: .double	1
	.Lfloat30: .double	1
	.Lfloat31: .double	1
	.Lfloat32: .double	0
	.Lfloat33: .double	0
	.Lfloat34: .double	1
	.Lfloat35: .double	1
