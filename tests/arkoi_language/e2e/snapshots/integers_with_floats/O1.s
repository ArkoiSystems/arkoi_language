.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/integers_with_floats.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @s64 9007199254740993
	# arg @f64 9007199254740992
	# $06.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 5 0
	mov rdi, 9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	call "arkoi_mask_s64_f64"
	# $08.0 @bool = neq @s32 $06.0, 44
	.loc 1 5 0
	cmp eax, 44
	# if $08.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @s64 9007199254740992
	# arg @f64 9007199254740992
	# $14.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 7 0
	mov rdi, 9007199254740992
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "arkoi_mask_s64_f64"
	# $16.0 @bool = neq @s32 $14.0, 26
	.loc 1 7 0
	cmp eax, 26
	# if $16.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @s64 -9007199254740993
	# arg @f64 -9007199254740992
	# $22.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 9 0
	mov rdi, -9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	call "arkoi_mask_s64_f64"
	# $24.0 @bool = neq @s32 $22.0, 35
	.loc 1 9 0
	cmp eax, 35
	# if $24.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @s64 9223372036854775807
	# arg @f64 9223372036854775808
	# $30.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 11 0
	mov rdi, 9223372036854775807
	movsd xmm0, QWORD PTR [rip + .Lfloat3]
	call "arkoi_mask_s64_f64"
	# $32.0 @bool = neq @s32 $30.0, 35
	.loc 1 11 0
	cmp eax, 35
	# if $32.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @s64 -9223372036854775808
	# arg @f64 -9223372036854775808
	# $38.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 13 0
	mov rdi, -9223372036854775808
	movsd xmm0, QWORD PTR [rip + .Lfloat4]
	call "arkoi_mask_s64_f64"
	# $40.0 @bool = neq @s32 $38.0, 26
	.loc 1 13 0
	cmp eax, 26
	# if $40.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s64 1
	# arg @f64 1.5
	# $46.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 15 0
	mov rdi, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat5]
	call "arkoi_mask_s64_f64"
	# $48.0 @bool = neq @s32 $46.0, 35
	.loc 1 15 0
	cmp eax, 35
	# if $48.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @s64 2
	# arg @f64 1.5
	# $54.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 17 0
	mov rdi, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	call "arkoi_mask_s64_f64"
	# $56.0 @bool = neq @s32 $54.0, 44
	.loc 1 17 0
	cmp eax, 44
	# if $56.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @f64 0
	# $61.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 19 0
	movsd xmm0, QWORD PTR [rip + .Lfloat7]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @s64 0
	# arg @f64 $61.0
	# $64.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 19 0
	mov rdi, 0
	movsd xmm0, xmm8
	call "arkoi_mask_s64_f64"
	# $66.0 @bool = neq @s32 $64.0, 32
	.loc 1 19 0
	cmp eax, 32
	# if $66.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @f64 9007199254740992
	# arg @s64 9007199254740993
	# $72.0 @s32 = call[arkoi] mask_f64_s64, 2
	.loc 1 21 0
	movsd xmm0, QWORD PTR [rip + .Lfloat8]
	mov rdi, 9007199254740993
	call "arkoi_mask_f64_s64"
	# $74.0 @bool = neq @s32 $72.0, 35
	.loc 1 21 0
	cmp eax, 35
	# if $74.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @f64 9223372036854775808
	# arg @s64 9223372036854775807
	# $80.0 @s32 = call[arkoi] mask_f64_s64, 2
	.loc 1 23 0
	movsd xmm0, QWORD PTR [rip + .Lfloat9]
	mov rdi, 9223372036854775807
	call "arkoi_mask_f64_s64"
	# $82.0 @bool = neq @s32 $80.0, 44
	.loc 1 23 0
	cmp eax, 44
	# if $82.0 then L29 else L30
	jne .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# arg @f64 0
	# $86.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 25 0
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $86.0
	# arg @s64 0
	# $90.0 @s32 = call[arkoi] mask_f64_s64, 2
	.loc 1 25 0
	movsd xmm0, xmm8
	mov rdi, 0
	call "arkoi_mask_f64_s64"
	# $92.0 @bool = neq @s32 $90.0, 32
	.loc 1 25 0
	cmp eax, 32
	# if $92.0 then L32 else L33
	jne .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# arg @u64 18446744073709551615
	# arg @f64 18446744073709551616
	# $98.0 @s32 = call[arkoi] mask_u64_f64, 2
	.loc 1 27 0
	mov rdi, 18446744073709551615
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	call "arkoi_mask_u64_f64"
	# $100.0 @bool = neq @s32 $98.0, 35
	.loc 1 27 0
	cmp eax, 35
	# if $100.0 then L35 else L36
	jne .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# arg @u64 18446744073709549568
	# arg @f64 18446744073709549568
	# $106.0 @s32 = call[arkoi] mask_u64_f64, 2
	.loc 1 29 0
	mov rdi, 18446744073709549568
	movsd xmm0, QWORD PTR [rip + .Lfloat12]
	call "arkoi_mask_u64_f64"
	# $108.0 @bool = neq @s32 $106.0, 26
	.loc 1 29 0
	cmp eax, 26
	# if $108.0 then L38 else L39
	jne .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# arg @u64 9007199254740993
	# arg @f64 9007199254740992
	# $114.0 @s32 = call[arkoi] mask_u64_f64, 2
	.loc 1 31 0
	mov rdi, 9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	call "arkoi_mask_u64_f64"
	# $116.0 @bool = neq @s32 $114.0, 44
	.loc 1 31 0
	cmp eax, 44
	# if $116.0 then L41 else L42
	jne .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# arg @u64 0
	# arg @f64 -0.5
	# $122.0 @s32 = call[arkoi] mask_u64_f64, 2
	.loc 1 33 0
	mov rdi, 0
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	call "arkoi_mask_u64_f64"
	# $124.0 @bool = neq @s32 $122.0, 44
	.loc 1 33 0
	cmp eax, 44
	# if $124.0 then L44 else L45
	jne .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# arg @s64 16777217
	# arg @f32 16777216
	# $130.0 @s32 = call[arkoi] mask_s64_f32, 2
	.loc 1 35 0
	mov rdi, 16777217
	movss xmm0, DWORD PTR [rip + .Lfloat15]
	call "arkoi_mask_s64_f32"
	# $132.0 @bool = neq @s32 $130.0, 44
	.loc 1 35 0
	cmp eax, 44
	# if $132.0 then L47 else L48
	jne .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# arg @s64 9223372036854775807
	# arg @f32 9.223372e+18
	# $138.0 @s32 = call[arkoi] mask_s64_f32, 2
	.loc 1 37 0
	mov rdi, 9223372036854775807
	movss xmm0, DWORD PTR [rip + .Lfloat16]
	call "arkoi_mask_s64_f32"
	# $140.0 @bool = neq @s32 $138.0, 35
	.loc 1 37 0
	cmp eax, 35
	# if $140.0 then L50 else L51
	jne .LL50
	jmp .LL51
.LL51:
	# $01.0 @s32 = 0
	.loc 1 39 0
	mov eax, 0
	# $01.17 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.17
	leave
	ret
.LL50:
	# $01.1 @s32 = 17
	.loc 1 38 0
	mov eax, 17
	# $01.17 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL47:
	# $01.2 @s32 = 16
	.loc 1 36 0
	mov eax, 16
	# $01.17 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL44:
	# $01.3 @s32 = 15
	.loc 1 34 0
	mov eax, 15
	# $01.17 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL41:
	# $01.4 @s32 = 14
	.loc 1 32 0
	mov eax, 14
	# $01.17 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL38:
	# $01.5 @s32 = 13
	.loc 1 30 0
	mov eax, 13
	# $01.17 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL35:
	# $01.6 @s32 = 12
	.loc 1 28 0
	mov eax, 12
	# $01.17 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL32:
	# $01.7 @s32 = 11
	.loc 1 26 0
	mov eax, 11
	# $01.17 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL29:
	# $01.8 @s32 = 10
	.loc 1 24 0
	mov eax, 10
	# $01.17 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL26:
	# $01.9 @s32 = 9
	.loc 1 22 0
	mov eax, 9
	# $01.17 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL23:
	# $01.10 @s32 = 8
	.loc 1 20 0
	mov eax, 8
	# $01.17 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL20:
	# $01.11 @s32 = 7
	.loc 1 18 0
	mov eax, 7
	# $01.17 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL17:
	# $01.12 @s32 = 6
	.loc 1 16 0
	mov eax, 6
	# $01.17 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL14:
	# $01.13 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $01.17 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL11:
	# $01.14 @s32 = 4
	.loc 1 12 0
	mov eax, 4
	# $01.17 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL8:
	# $01.15 @s32 = 3
	.loc 1 10 0
	mov eax, 3
	# $01.17 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL5:
	# $01.16 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.17 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL2:
	# $01.18 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.17 @s32 = $01.18
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_nan_f64"
.type "arkoi_nan_f64", @function
"arkoi_nan_f64":
	# $02.0 @f64 = $zero.0
	movsd xmm8, xmm0
	# $05.0 @f64 = div @f64 $02.0, $02.0
	.loc 1 42 0
	divsd xmm8, xmm8
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_nan_f64", .-"arkoi_nan_f64"

.global "arkoi_mask_s64_f64"
.type "arkoi_mask_s64_f64", @function
"arkoi_mask_s64_f64":
	# $02.0 @s64 = $a.0
	mov rdx, rdi
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm0
	# $04.0 @s32 = 0
	.loc 1 45 0
	mov ecx, 0
	# $09.0 @f64 = cast @s64 $02.0
	.loc 1 46 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $10.0 @bool = equ @f64 $09.0, $03.0
	ucomisd xmm9, xmm8
	# if $10.0 then L62 else L61
	jp .LL61
	je .LL62
	jmp .LL61
.LL61:
	# $11.0 @bool = lth @f64 $09.0, $03.0
	.loc 1 46 0
	ucomisd xmm8, xmm9
	seta al
	# $08.1 @bool = $11.0
	# goto L60
	jmp .LL60
.LL60:
	# if $08.1 then L57 else L58
	.loc 1 46 0
	test al, al
	jne .LL57
	jmp .LL58
.LL58:
	# $04.1 @s32 = $04.0
	# goto L59
	jmp .LL59
.LL59:
	# $23.0 @f64 = cast @s64 $02.0
	.loc 1 48 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $24.0 @bool = equ @f64 $23.0, $03.0
	ucomisd xmm9, xmm8
	# if $24.0 then L72 else L71
	jp .LL71
	je .LL72
	jmp .LL71
.LL71:
	# $25.0 @bool = loe @f64 $23.0, $03.0
	.loc 1 48 0
	ucomisd xmm8, xmm9
	setae al
	# $22.1 @bool = $25.0
	# goto L70
	jmp .LL70
.LL70:
	# if $22.1 then L67 else L68
	.loc 1 48 0
	test al, al
	jne .LL67
	jmp .LL68
.LL68:
	# $04.2 @s32 = $04.1
	# goto L69
	jmp .LL69
.LL69:
	# $37.0 @f64 = cast @s64 $02.0
	.loc 1 50 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $38.0 @bool = equ @f64 $37.0, $03.0
	ucomisd xmm9, xmm8
	# if $38.0 then L82 else L81
	jp .LL81
	je .LL82
	jmp .LL81
.LL81:
	# $39.0 @bool = gth @f64 $37.0, $03.0
	.loc 1 50 0
	ucomisd xmm9, xmm8
	seta al
	# $36.1 @bool = $39.0
	# goto L80
	jmp .LL80
.LL80:
	# if $36.1 then L77 else L78
	.loc 1 50 0
	test al, al
	jne .LL77
	jmp .LL78
.LL78:
	# $04.3 @s32 = $04.2
	mov eax, ecx
	# goto L79
	jmp .LL79
.LL79:
	# $51.0 @f64 = cast @s64 $02.0
	.loc 1 52 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $52.0 @bool = equ @f64 $51.0, $03.0
	ucomisd xmm9, xmm8
	# if $52.0 then L92 else L91
	jp .LL91
	je .LL92
	jmp .LL91
.LL91:
	# $53.0 @bool = goe @f64 $51.0, $03.0
	.loc 1 52 0
	ucomisd xmm9, xmm8
	setae cl
	# $50.1 @bool = $53.0
	# goto L90
	jmp .LL90
.LL90:
	# if $50.1 then L87 else L88
	.loc 1 52 0
	test cl, cl
	jne .LL87
	jmp .LL88
.LL88:
	# $04.4 @s32 = $04.3
	# goto L89
	jmp .LL89
.LL89:
	# $65.0 @f64 = cast @s64 $02.0
	.loc 1 54 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $66.0 @bool = equ @f64 $65.0, $03.0
	ucomisd xmm9, xmm8
	# if $66.0 then L102 else L101
	jp .LL101
	je .LL102
	jmp .LL101
.LL101:
	# $67.0 @bool = equ @f64 $65.0, $03.0
	.loc 1 54 0
	ucomisd xmm9, xmm8
	sete cl
	setnp r10b
	and cl, r10b
	# $64.1 @bool = $67.0
	# goto L100
	jmp .LL100
.LL100:
	# if $64.1 then L97 else L98
	.loc 1 54 0
	test cl, cl
	jne .LL97
	jmp .LL98
.LL98:
	# $04.5 @s32 = $04.4
	mov ecx, eax
	# goto L99
	jmp .LL99
.LL99:
	# $79.0 @f64 = cast @s64 $02.0
	.loc 1 56 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $80.0 @bool = equ @f64 $79.0, $03.0
	ucomisd xmm9, xmm8
	# if $80.0 then L112 else L111
	jp .LL111
	je .LL112
	jmp .LL111
.LL111:
	# $81.0 @bool = neq @f64 $79.0, $03.0
	.loc 1 56 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.1 @bool = $81.0
	# goto L110
	jmp .LL110
.LL110:
	# if $78.1 then L107 else L108
	.loc 1 56 0
	test al, al
	jne .LL107
	jmp .LL108
.LL108:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L109
	jmp .LL109
.LL109:
	# ret $04.6
	ret
.LL107:
	# $88.0 @s32 = add @s32 $04.5, 32
	.loc 1 57 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $89.0 @bool = status overflow $88.0
	# if $89.0 then L115 else L116
	jo .LL115
	jmp .LL116
.LL116:
	# $04.7 @s32 = $88.0
	.loc 1 57 0
	# $04.6 @s32 = $04.7
	# goto L109
	jmp .LL109
.LL115:
	# stop "The sum doesn't fit into @s32"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 90
	jmp .Lstop
.LL112:
	# $82.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 56 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat18]
	# if $82.0 then L113 else L114
	jp .LL114
	je .LL113
	jmp .LL114
.LL114:
	# $83.0 @s64 = cast @f64 $03.0
	.loc 1 56 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $84.0 @bool = neq @s64 $02.0, $83.0
	cmp rdx, rax
	setne al
	# $78.2 @bool = $84.0
	# $78.1 @bool = $78.2
	# goto L110
	jmp .LL110
.LL113:
	# $78.3 @bool = 1
	.loc 1 56 0
	mov al, 1
	# $78.1 @bool = $78.3
	# goto L110
	jmp .LL110
.LL97:
	# $74.0 @s32 = add @s32 $04.4, 16
	.loc 1 55 0
	mov r10d, eax
	add r10d, 16
	mov ecx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L105 else L106
	jo .LL105
	jmp .LL106
.LL106:
	# $04.8 @s32 = $74.0
	.loc 1 55 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L99
	jmp .LL99
.LL105:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 90
	jmp .Lstop
.LL102:
	# $68.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 54 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat20]
	# if $68.0 then L103 else L104
	jp .LL104
	je .LL103
	jmp .LL104
.LL104:
	# $69.0 @s64 = cast @f64 $03.0
	.loc 1 54 0
	cvttsd2si r10, xmm8
	mov rcx, r10
	# $70.0 @bool = equ @s64 $02.0, $69.0
	cmp rdx, rcx
	sete cl
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L100
	jmp .LL100
.LL103:
	# $64.3 @bool = 0
	.loc 1 54 0
	mov cl, 0
	# $64.1 @bool = $64.3
	# goto L100
	jmp .LL100
.LL87:
	# $60.0 @s32 = add @s32 $04.3, 8
	.loc 1 53 0
	add eax, 8
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L95 else L96
	jo .LL95
	jmp .LL96
.LL96:
	# $04.9 @s32 = $60.0
	.loc 1 53 0
	# $04.4 @s32 = $04.9
	# goto L89
	jmp .LL89
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 90
	jmp .Lstop
.LL92:
	# $54.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 52 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat22]
	# if $54.0 then L93 else L94
	jp .LL94
	je .LL93
	jmp .LL94
.LL94:
	# $55.0 @s64 = cast @f64 $03.0
	.loc 1 52 0
	cvttsd2si r10, xmm8
	mov rcx, r10
	# $56.0 @bool = goe @s64 $02.0, $55.0
	cmp rdx, rcx
	setge cl
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L90
	jmp .LL90
.LL93:
	# $50.3 @bool = 0
	.loc 1 52 0
	mov cl, 0
	# $50.1 @bool = $50.3
	# goto L90
	jmp .LL90
.LL77:
	# $46.0 @s32 = add @s32 $04.2, 4
	.loc 1 51 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L85 else L86
	jo .LL85
	jmp .LL86
.LL86:
	# $04.10 @s32 = $46.0
	.loc 1 51 0
	# $04.3 @s32 = $04.10
	# goto L79
	jmp .LL79
.LL85:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 90
	jmp .Lstop
.LL82:
	# $40.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 50 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat24]
	# if $40.0 then L83 else L84
	jp .LL84
	je .LL83
	jmp .LL84
.LL84:
	# $41.0 @s64 = cast @f64 $03.0
	.loc 1 50 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $42.0 @bool = gth @s64 $02.0, $41.0
	cmp rdx, rax
	setg al
	# $36.2 @bool = $42.0
	# $36.1 @bool = $36.2
	# goto L80
	jmp .LL80
.LL83:
	# $36.3 @bool = 0
	.loc 1 50 0
	mov al, 0
	# $36.1 @bool = $36.3
	# goto L80
	jmp .LL80
.LL67:
	# $32.0 @s32 = add @s32 $04.1, 2
	.loc 1 49 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L75 else L76
	jo .LL75
	jmp .LL76
.LL76:
	# $04.11 @s32 = $32.0
	.loc 1 49 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L69
	jmp .LL69
.LL75:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 90
	jmp .Lstop
.LL72:
	# $26.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 48 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat26]
	# if $26.0 then L73 else L74
	jp .LL74
	je .LL73
	jmp .LL74
.LL74:
	# $27.0 @s64 = cast @f64 $03.0
	.loc 1 48 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $28.0 @bool = loe @s64 $02.0, $27.0
	cmp rdx, rax
	setle al
	# $22.2 @bool = $28.0
	# $22.1 @bool = $22.2
	# goto L70
	jmp .LL70
.LL73:
	# $22.3 @bool = 1
	.loc 1 48 0
	mov al, 1
	# $22.1 @bool = $22.3
	# goto L70
	jmp .LL70
.LL57:
	# $18.0 @s32 = add @s32 0, 1
	.loc 1 47 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L65 else L66
	jo .LL65
	jmp .LL66
.LL66:
	# $04.12 @s32 = $18.0
	.loc 1 47 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L59
	jmp .LL59
.LL65:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 90
	jmp .Lstop
.LL62:
	# $12.0 @bool = equ @f64 $03.0, 9223372036854775808
	.loc 1 46 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat28]
	# if $12.0 then L63 else L64
	jp .LL64
	je .LL63
	jmp .LL64
.LL64:
	# $13.0 @s64 = cast @f64 $03.0
	.loc 1 46 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $14.0 @bool = lth @s64 $02.0, $13.0
	cmp rdx, rax
	setl al
	# $08.2 @bool = $14.0
	# $08.1 @bool = $08.2
	# goto L60
	jmp .LL60
.LL63:
	# $08.3 @bool = 1
	.loc 1 46 0
	mov al, 1
	# $08.1 @bool = $08.3
	# goto L60
	jmp .LL60
.size "arkoi_mask_s64_f64", .-"arkoi_mask_s64_f64"

.global "arkoi_mask_f64_s64"
.type "arkoi_mask_f64_s64", @function
"arkoi_mask_f64_s64":
	# $02.0 @f64 = $a.0
	movsd xmm8, xmm0
	# $03.0 @s64 = $b.0
	mov rdx, rdi
	# $04.0 @s32 = 0
	.loc 1 61 0
	mov ecx, 0
	# $09.0 @f64 = cast @s64 $03.0
	.loc 1 62 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $10.0 @bool = equ @f64 $09.0, $02.0
	ucomisd xmm9, xmm8
	# if $10.0 then L124 else L123
	jp .LL123
	je .LL124
	jmp .LL123
.LL123:
	# $11.0 @bool = gth @f64 $09.0, $02.0
	.loc 1 62 0
	ucomisd xmm9, xmm8
	seta al
	# $08.1 @bool = $11.0
	# goto L122
	jmp .LL122
.LL122:
	# if $08.1 then L119 else L120
	.loc 1 62 0
	test al, al
	jne .LL119
	jmp .LL120
.LL120:
	# $04.1 @s32 = $04.0
	# goto L121
	jmp .LL121
.LL121:
	# $23.0 @f64 = cast @s64 $03.0
	.loc 1 64 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $24.0 @bool = equ @f64 $23.0, $02.0
	ucomisd xmm9, xmm8
	# if $24.0 then L134 else L133
	jp .LL133
	je .LL134
	jmp .LL133
.LL133:
	# $25.0 @bool = goe @f64 $23.0, $02.0
	.loc 1 64 0
	ucomisd xmm9, xmm8
	setae al
	# $22.1 @bool = $25.0
	# goto L132
	jmp .LL132
.LL132:
	# if $22.1 then L129 else L130
	.loc 1 64 0
	test al, al
	jne .LL129
	jmp .LL130
.LL130:
	# $04.2 @s32 = $04.1
	# goto L131
	jmp .LL131
.LL131:
	# $37.0 @f64 = cast @s64 $03.0
	.loc 1 66 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $38.0 @bool = equ @f64 $37.0, $02.0
	ucomisd xmm9, xmm8
	# if $38.0 then L144 else L143
	jp .LL143
	je .LL144
	jmp .LL143
.LL143:
	# $39.0 @bool = lth @f64 $37.0, $02.0
	.loc 1 66 0
	ucomisd xmm8, xmm9
	seta al
	# $36.1 @bool = $39.0
	# goto L142
	jmp .LL142
.LL142:
	# if $36.1 then L139 else L140
	.loc 1 66 0
	test al, al
	jne .LL139
	jmp .LL140
.LL140:
	# $04.3 @s32 = $04.2
	mov eax, ecx
	# goto L141
	jmp .LL141
.LL141:
	# $51.0 @f64 = cast @s64 $03.0
	.loc 1 68 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $52.0 @bool = equ @f64 $51.0, $02.0
	ucomisd xmm9, xmm8
	# if $52.0 then L154 else L153
	jp .LL153
	je .LL154
	jmp .LL153
.LL153:
	# $53.0 @bool = loe @f64 $51.0, $02.0
	.loc 1 68 0
	ucomisd xmm8, xmm9
	setae cl
	# $50.1 @bool = $53.0
	# goto L152
	jmp .LL152
.LL152:
	# if $50.1 then L149 else L150
	.loc 1 68 0
	test cl, cl
	jne .LL149
	jmp .LL150
.LL150:
	# $04.4 @s32 = $04.3
	# goto L151
	jmp .LL151
.LL151:
	# $65.0 @f64 = cast @s64 $03.0
	.loc 1 70 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $66.0 @bool = equ @f64 $65.0, $02.0
	ucomisd xmm9, xmm8
	# if $66.0 then L164 else L163
	jp .LL163
	je .LL164
	jmp .LL163
.LL163:
	# $67.0 @bool = equ @f64 $65.0, $02.0
	.loc 1 70 0
	ucomisd xmm9, xmm8
	sete cl
	setnp r10b
	and cl, r10b
	# $64.1 @bool = $67.0
	# goto L162
	jmp .LL162
.LL162:
	# if $64.1 then L159 else L160
	.loc 1 70 0
	test cl, cl
	jne .LL159
	jmp .LL160
.LL160:
	# $04.5 @s32 = $04.4
	mov ecx, eax
	# goto L161
	jmp .LL161
.LL161:
	# $79.0 @f64 = cast @s64 $03.0
	.loc 1 72 0
	cvtsi2sd xmm10, rdx
	movsd xmm9, xmm10
	# $80.0 @bool = equ @f64 $79.0, $02.0
	ucomisd xmm9, xmm8
	# if $80.0 then L174 else L173
	jp .LL173
	je .LL174
	jmp .LL173
.LL173:
	# $81.0 @bool = neq @f64 $79.0, $02.0
	.loc 1 72 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.1 @bool = $81.0
	# goto L172
	jmp .LL172
.LL172:
	# if $78.1 then L169 else L170
	.loc 1 72 0
	test al, al
	jne .LL169
	jmp .LL170
.LL170:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L171
	jmp .LL171
.LL171:
	# ret $04.6
	ret
.LL169:
	# $88.0 @s32 = add @s32 $04.5, 32
	.loc 1 73 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $89.0 @bool = status overflow $88.0
	# if $89.0 then L177 else L178
	jo .LL177
	jmp .LL178
.LL178:
	# $04.7 @s32 = $88.0
	.loc 1 73 0
	# $04.6 @s32 = $04.7
	# goto L171
	jmp .LL171
.LL177:
	# stop "The sum doesn't fit into @s32"
	.loc 1 73 0
	lea rsi, QWORD PTR [rip + .Ltext29]
	mov rdx, 90
	jmp .Lstop
.LL174:
	# $82.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 72 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat30]
	# if $82.0 then L175 else L176
	jp .LL176
	je .LL175
	jmp .LL176
.LL176:
	# $83.0 @s64 = cast @f64 $02.0
	.loc 1 72 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $84.0 @bool = neq @s64 $03.0, $83.0
	cmp rdx, rax
	setne al
	# $78.2 @bool = $84.0
	# $78.1 @bool = $78.2
	# goto L172
	jmp .LL172
.LL175:
	# $78.3 @bool = 1
	.loc 1 72 0
	mov al, 1
	# $78.1 @bool = $78.3
	# goto L172
	jmp .LL172
.LL159:
	# $74.0 @s32 = add @s32 $04.4, 16
	.loc 1 71 0
	mov r10d, eax
	add r10d, 16
	mov ecx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L167 else L168
	jo .LL167
	jmp .LL168
.LL168:
	# $04.8 @s32 = $74.0
	.loc 1 71 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L161
	jmp .LL161
.LL167:
	# stop "The sum doesn't fit into @s32"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext31]
	mov rdx, 90
	jmp .Lstop
.LL164:
	# $68.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 70 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat32]
	# if $68.0 then L165 else L166
	jp .LL166
	je .LL165
	jmp .LL166
.LL166:
	# $69.0 @s64 = cast @f64 $02.0
	.loc 1 70 0
	cvttsd2si r10, xmm8
	mov rcx, r10
	# $70.0 @bool = equ @s64 $03.0, $69.0
	cmp rdx, rcx
	sete cl
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L162
	jmp .LL162
.LL165:
	# $64.3 @bool = 0
	.loc 1 70 0
	mov cl, 0
	# $64.1 @bool = $64.3
	# goto L162
	jmp .LL162
.LL149:
	# $60.0 @s32 = add @s32 $04.3, 8
	.loc 1 69 0
	add eax, 8
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L157 else L158
	jo .LL157
	jmp .LL158
.LL158:
	# $04.9 @s32 = $60.0
	.loc 1 69 0
	# $04.4 @s32 = $04.9
	# goto L151
	jmp .LL151
.LL157:
	# stop "The sum doesn't fit into @s32"
	.loc 1 69 0
	lea rsi, QWORD PTR [rip + .Ltext33]
	mov rdx, 90
	jmp .Lstop
.LL154:
	# $54.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 68 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat34]
	# if $54.0 then L155 else L156
	jp .LL156
	je .LL155
	jmp .LL156
.LL156:
	# $55.0 @s64 = cast @f64 $02.0
	.loc 1 68 0
	cvttsd2si r10, xmm8
	mov rcx, r10
	# $56.0 @bool = loe @s64 $03.0, $55.0
	cmp rdx, rcx
	setle cl
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L152
	jmp .LL152
.LL155:
	# $50.3 @bool = 1
	.loc 1 68 0
	mov cl, 1
	# $50.1 @bool = $50.3
	# goto L152
	jmp .LL152
.LL139:
	# $46.0 @s32 = add @s32 $04.2, 4
	.loc 1 67 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L147 else L148
	jo .LL147
	jmp .LL148
.LL148:
	# $04.10 @s32 = $46.0
	.loc 1 67 0
	# $04.3 @s32 = $04.10
	# goto L141
	jmp .LL141
.LL147:
	# stop "The sum doesn't fit into @s32"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext35]
	mov rdx, 90
	jmp .Lstop
.LL144:
	# $40.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 66 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat36]
	# if $40.0 then L145 else L146
	jp .LL146
	je .LL145
	jmp .LL146
.LL146:
	# $41.0 @s64 = cast @f64 $02.0
	.loc 1 66 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $42.0 @bool = lth @s64 $03.0, $41.0
	cmp rdx, rax
	setl al
	# $36.2 @bool = $42.0
	# $36.1 @bool = $36.2
	# goto L142
	jmp .LL142
.LL145:
	# $36.3 @bool = 1
	.loc 1 66 0
	mov al, 1
	# $36.1 @bool = $36.3
	# goto L142
	jmp .LL142
.LL129:
	# $32.0 @s32 = add @s32 $04.1, 2
	.loc 1 65 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L137 else L138
	jo .LL137
	jmp .LL138
.LL138:
	# $04.11 @s32 = $32.0
	.loc 1 65 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L131
	jmp .LL131
.LL137:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext37]
	mov rdx, 90
	jmp .Lstop
.LL134:
	# $26.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 64 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat38]
	# if $26.0 then L135 else L136
	jp .LL136
	je .LL135
	jmp .LL136
.LL136:
	# $27.0 @s64 = cast @f64 $02.0
	.loc 1 64 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $28.0 @bool = goe @s64 $03.0, $27.0
	cmp rdx, rax
	setge al
	# $22.2 @bool = $28.0
	# $22.1 @bool = $22.2
	# goto L132
	jmp .LL132
.LL135:
	# $22.3 @bool = 0
	.loc 1 64 0
	mov al, 0
	# $22.1 @bool = $22.3
	# goto L132
	jmp .LL132
.LL119:
	# $18.0 @s32 = add @s32 0, 1
	.loc 1 63 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L127 else L128
	jo .LL127
	jmp .LL128
.LL128:
	# $04.12 @s32 = $18.0
	.loc 1 63 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L121
	jmp .LL121
.LL127:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext39]
	mov rdx, 90
	jmp .Lstop
.LL124:
	# $12.0 @bool = equ @f64 $02.0, 9223372036854775808
	.loc 1 62 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat40]
	# if $12.0 then L125 else L126
	jp .LL126
	je .LL125
	jmp .LL126
.LL126:
	# $13.0 @s64 = cast @f64 $02.0
	.loc 1 62 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $14.0 @bool = gth @s64 $03.0, $13.0
	cmp rdx, rax
	setg al
	# $08.2 @bool = $14.0
	# $08.1 @bool = $08.2
	# goto L122
	jmp .LL122
.LL125:
	# $08.3 @bool = 0
	.loc 1 62 0
	mov al, 0
	# $08.1 @bool = $08.3
	# goto L122
	jmp .LL122
.size "arkoi_mask_f64_s64", .-"arkoi_mask_f64_s64"

.global "arkoi_mask_u64_f64"
.type "arkoi_mask_u64_f64", @function
"arkoi_mask_u64_f64":
	# $02.0 @u64 = $a.0
	mov rdx, rdi
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm0
	# $04.0 @s32 = 0
	.loc 1 77 0
	mov ecx, 0
	# $09.0 @f64 = cast @u64 $02.0
	.loc 1 78 0
	mov r10, rdx
	test r10, r10
	js .L0
	cvtsi2sd xmm10, r10
	jmp .L1
.L0:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L1:
	movsd xmm9, xmm10
	# $10.0 @bool = equ @f64 $09.0, $03.0
	ucomisd xmm9, xmm8
	# if $10.0 then L186 else L185
	jp .LL185
	je .LL186
	jmp .LL185
.LL185:
	# $11.0 @bool = lth @f64 $09.0, $03.0
	.loc 1 78 0
	ucomisd xmm8, xmm9
	seta al
	# $08.1 @bool = $11.0
	# goto L184
	jmp .LL184
.LL184:
	# if $08.1 then L181 else L182
	.loc 1 78 0
	test al, al
	jne .LL181
	jmp .LL182
.LL182:
	# $04.1 @s32 = $04.0
	# goto L183
	jmp .LL183
.LL183:
	# $23.0 @f64 = cast @u64 $02.0
	.loc 1 80 0
	mov r10, rdx
	test r10, r10
	js .L2
	cvtsi2sd xmm10, r10
	jmp .L3
.L2:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L3:
	movsd xmm9, xmm10
	# $24.0 @bool = equ @f64 $23.0, $03.0
	ucomisd xmm9, xmm8
	# if $24.0 then L196 else L195
	jp .LL195
	je .LL196
	jmp .LL195
.LL195:
	# $25.0 @bool = loe @f64 $23.0, $03.0
	.loc 1 80 0
	ucomisd xmm8, xmm9
	setae al
	# $22.1 @bool = $25.0
	# goto L194
	jmp .LL194
.LL194:
	# if $22.1 then L191 else L192
	.loc 1 80 0
	test al, al
	jne .LL191
	jmp .LL192
.LL192:
	# $04.2 @s32 = $04.1
	# goto L193
	jmp .LL193
.LL193:
	# $37.0 @f64 = cast @u64 $02.0
	.loc 1 82 0
	mov r10, rdx
	test r10, r10
	js .L4
	cvtsi2sd xmm10, r10
	jmp .L5
.L4:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L5:
	movsd xmm9, xmm10
	# $38.0 @bool = equ @f64 $37.0, $03.0
	ucomisd xmm9, xmm8
	# if $38.0 then L206 else L205
	jp .LL205
	je .LL206
	jmp .LL205
.LL205:
	# $39.0 @bool = gth @f64 $37.0, $03.0
	.loc 1 82 0
	ucomisd xmm9, xmm8
	seta al
	# $36.1 @bool = $39.0
	# goto L204
	jmp .LL204
.LL204:
	# if $36.1 then L201 else L202
	.loc 1 82 0
	test al, al
	jne .LL201
	jmp .LL202
.LL202:
	# $04.3 @s32 = $04.2
	mov eax, ecx
	# goto L203
	jmp .LL203
.LL203:
	# $51.0 @f64 = cast @u64 $02.0
	.loc 1 84 0
	mov r10, rdx
	test r10, r10
	js .L6
	cvtsi2sd xmm10, r10
	jmp .L7
.L6:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L7:
	movsd xmm9, xmm10
	# $52.0 @bool = equ @f64 $51.0, $03.0
	ucomisd xmm9, xmm8
	# if $52.0 then L216 else L215
	jp .LL215
	je .LL216
	jmp .LL215
.LL215:
	# $53.0 @bool = goe @f64 $51.0, $03.0
	.loc 1 84 0
	ucomisd xmm9, xmm8
	setae cl
	# $50.1 @bool = $53.0
	# goto L214
	jmp .LL214
.LL214:
	# if $50.1 then L211 else L212
	.loc 1 84 0
	test cl, cl
	jne .LL211
	jmp .LL212
.LL212:
	# $04.4 @s32 = $04.3
	# goto L213
	jmp .LL213
.LL213:
	# $65.0 @f64 = cast @u64 $02.0
	.loc 1 86 0
	mov r10, rdx
	test r10, r10
	js .L8
	cvtsi2sd xmm10, r10
	jmp .L9
.L8:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L9:
	movsd xmm9, xmm10
	# $66.0 @bool = equ @f64 $65.0, $03.0
	ucomisd xmm9, xmm8
	# if $66.0 then L226 else L225
	jp .LL225
	je .LL226
	jmp .LL225
.LL225:
	# $67.0 @bool = equ @f64 $65.0, $03.0
	.loc 1 86 0
	ucomisd xmm9, xmm8
	sete cl
	setnp r10b
	and cl, r10b
	# $64.1 @bool = $67.0
	# goto L224
	jmp .LL224
.LL224:
	# if $64.1 then L221 else L222
	.loc 1 86 0
	test cl, cl
	jne .LL221
	jmp .LL222
.LL222:
	# $04.5 @s32 = $04.4
	mov ecx, eax
	# goto L223
	jmp .LL223
.LL223:
	# $79.0 @f64 = cast @u64 $02.0
	.loc 1 88 0
	mov r10, rdx
	test r10, r10
	js .L10
	cvtsi2sd xmm10, r10
	jmp .L11
.L10:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2sd xmm10, r11
	addsd xmm10, xmm10
.L11:
	movsd xmm9, xmm10
	# $80.0 @bool = equ @f64 $79.0, $03.0
	ucomisd xmm9, xmm8
	# if $80.0 then L236 else L235
	jp .LL235
	je .LL236
	jmp .LL235
.LL235:
	# $81.0 @bool = neq @f64 $79.0, $03.0
	.loc 1 88 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.1 @bool = $81.0
	# goto L234
	jmp .LL234
.LL234:
	# if $78.1 then L231 else L232
	.loc 1 88 0
	test al, al
	jne .LL231
	jmp .LL232
.LL232:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L233
	jmp .LL233
.LL233:
	# ret $04.6
	ret
.LL231:
	# $88.0 @s32 = add @s32 $04.5, 32
	.loc 1 89 0
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $89.0 @bool = status overflow $88.0
	# if $89.0 then L239 else L240
	jo .LL239
	jmp .LL240
.LL240:
	# $04.7 @s32 = $88.0
	.loc 1 89 0
	# $04.6 @s32 = $04.7
	# goto L233
	jmp .LL233
.LL239:
	# stop "The sum doesn't fit into @s32"
	.loc 1 89 0
	lea rsi, QWORD PTR [rip + .Ltext41]
	mov rdx, 90
	jmp .Lstop
.LL236:
	# $82.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 88 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat42]
	# if $82.0 then L237 else L238
	jp .LL238
	je .LL237
	jmp .LL238
.LL238:
	# $83.0 @u64 = cast @f64 $03.0
	.loc 1 88 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat43]
	jae .L12
	cvttsd2si r10, xmm10
	jmp .L13
.L12:
	subsd xmm10, QWORD PTR [rip + .Lfloat43]
	cvttsd2si r10, xmm10
	btc r10, 63
.L13:
	mov rax, r10
	# $84.0 @bool = neq @u64 $02.0, $83.0
	cmp rdx, rax
	setne al
	# $78.2 @bool = $84.0
	# $78.1 @bool = $78.2
	# goto L234
	jmp .LL234
.LL237:
	# $78.3 @bool = 1
	.loc 1 88 0
	mov al, 1
	# $78.1 @bool = $78.3
	# goto L234
	jmp .LL234
.LL221:
	# $74.0 @s32 = add @s32 $04.4, 16
	.loc 1 87 0
	mov r10d, eax
	add r10d, 16
	mov ecx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L229 else L230
	jo .LL229
	jmp .LL230
.LL230:
	# $04.8 @s32 = $74.0
	.loc 1 87 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L223
	jmp .LL223
.LL229:
	# stop "The sum doesn't fit into @s32"
	.loc 1 87 0
	lea rsi, QWORD PTR [rip + .Ltext44]
	mov rdx, 90
	jmp .Lstop
.LL226:
	# $68.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 86 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat45]
	# if $68.0 then L227 else L228
	jp .LL228
	je .LL227
	jmp .LL228
.LL228:
	# $69.0 @u64 = cast @f64 $03.0
	.loc 1 86 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat46]
	jae .L14
	cvttsd2si r10, xmm10
	jmp .L15
.L14:
	subsd xmm10, QWORD PTR [rip + .Lfloat46]
	cvttsd2si r10, xmm10
	btc r10, 63
.L15:
	mov rcx, r10
	# $70.0 @bool = equ @u64 $02.0, $69.0
	cmp rdx, rcx
	sete cl
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L224
	jmp .LL224
.LL227:
	# $64.3 @bool = 0
	.loc 1 86 0
	mov cl, 0
	# $64.1 @bool = $64.3
	# goto L224
	jmp .LL224
.LL211:
	# $60.0 @s32 = add @s32 $04.3, 8
	.loc 1 85 0
	add eax, 8
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L219 else L220
	jo .LL219
	jmp .LL220
.LL220:
	# $04.9 @s32 = $60.0
	.loc 1 85 0
	# $04.4 @s32 = $04.9
	# goto L213
	jmp .LL213
.LL219:
	# stop "The sum doesn't fit into @s32"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext47]
	mov rdx, 90
	jmp .Lstop
.LL216:
	# $54.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 84 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat48]
	# if $54.0 then L217 else L218
	jp .LL218
	je .LL217
	jmp .LL218
.LL218:
	# $55.0 @u64 = cast @f64 $03.0
	.loc 1 84 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat49]
	jae .L16
	cvttsd2si r10, xmm10
	jmp .L17
.L16:
	subsd xmm10, QWORD PTR [rip + .Lfloat49]
	cvttsd2si r10, xmm10
	btc r10, 63
.L17:
	mov rcx, r10
	# $56.0 @bool = goe @u64 $02.0, $55.0
	cmp rdx, rcx
	setae cl
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L214
	jmp .LL214
.LL217:
	# $50.3 @bool = 0
	.loc 1 84 0
	mov cl, 0
	# $50.1 @bool = $50.3
	# goto L214
	jmp .LL214
.LL201:
	# $46.0 @s32 = add @s32 $04.2, 4
	.loc 1 83 0
	mov r10d, ecx
	add r10d, 4
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L209 else L210
	jo .LL209
	jmp .LL210
.LL210:
	# $04.10 @s32 = $46.0
	.loc 1 83 0
	# $04.3 @s32 = $04.10
	# goto L203
	jmp .LL203
.LL209:
	# stop "The sum doesn't fit into @s32"
	.loc 1 83 0
	lea rsi, QWORD PTR [rip + .Ltext50]
	mov rdx, 90
	jmp .Lstop
.LL206:
	# $40.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 82 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat51]
	# if $40.0 then L207 else L208
	jp .LL208
	je .LL207
	jmp .LL208
.LL208:
	# $41.0 @u64 = cast @f64 $03.0
	.loc 1 82 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat52]
	jae .L18
	cvttsd2si r10, xmm10
	jmp .L19
.L18:
	subsd xmm10, QWORD PTR [rip + .Lfloat52]
	cvttsd2si r10, xmm10
	btc r10, 63
.L19:
	mov rax, r10
	# $42.0 @bool = gth @u64 $02.0, $41.0
	cmp rdx, rax
	seta al
	# $36.2 @bool = $42.0
	# $36.1 @bool = $36.2
	# goto L204
	jmp .LL204
.LL207:
	# $36.3 @bool = 0
	.loc 1 82 0
	mov al, 0
	# $36.1 @bool = $36.3
	# goto L204
	jmp .LL204
.LL191:
	# $32.0 @s32 = add @s32 $04.1, 2
	.loc 1 81 0
	mov r10d, ecx
	add r10d, 2
	mov eax, r10d
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L199 else L200
	jo .LL199
	jmp .LL200
.LL200:
	# $04.11 @s32 = $32.0
	.loc 1 81 0
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L193
	jmp .LL193
.LL199:
	# stop "The sum doesn't fit into @s32"
	.loc 1 81 0
	lea rsi, QWORD PTR [rip + .Ltext53]
	mov rdx, 90
	jmp .Lstop
.LL196:
	# $26.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 80 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat54]
	# if $26.0 then L197 else L198
	jp .LL198
	je .LL197
	jmp .LL198
.LL198:
	# $27.0 @u64 = cast @f64 $03.0
	.loc 1 80 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat55]
	jae .L20
	cvttsd2si r10, xmm10
	jmp .L21
.L20:
	subsd xmm10, QWORD PTR [rip + .Lfloat55]
	cvttsd2si r10, xmm10
	btc r10, 63
.L21:
	mov rax, r10
	# $28.0 @bool = loe @u64 $02.0, $27.0
	cmp rdx, rax
	setbe al
	# $22.2 @bool = $28.0
	# $22.1 @bool = $22.2
	# goto L194
	jmp .LL194
.LL197:
	# $22.3 @bool = 1
	.loc 1 80 0
	mov al, 1
	# $22.1 @bool = $22.3
	# goto L194
	jmp .LL194
.LL181:
	# $18.0 @s32 = add @s32 0, 1
	.loc 1 79 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L189 else L190
	jo .LL189
	jmp .LL190
.LL190:
	# $04.12 @s32 = $18.0
	.loc 1 79 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L183
	jmp .LL183
.LL189:
	# stop "The sum doesn't fit into @s32"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext56]
	mov rdx, 90
	jmp .Lstop
.LL186:
	# $12.0 @bool = equ @f64 $03.0, 18446744073709551616
	.loc 1 78 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat57]
	# if $12.0 then L187 else L188
	jp .LL188
	je .LL187
	jmp .LL188
.LL188:
	# $13.0 @u64 = cast @f64 $03.0
	.loc 1 78 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat58]
	jae .L22
	cvttsd2si r10, xmm10
	jmp .L23
.L22:
	subsd xmm10, QWORD PTR [rip + .Lfloat58]
	cvttsd2si r10, xmm10
	btc r10, 63
.L23:
	mov rax, r10
	# $14.0 @bool = lth @u64 $02.0, $13.0
	cmp rdx, rax
	setb al
	# $08.2 @bool = $14.0
	# $08.1 @bool = $08.2
	# goto L184
	jmp .LL184
.LL187:
	# $08.3 @bool = 1
	.loc 1 78 0
	mov al, 1
	# $08.1 @bool = $08.3
	# goto L184
	jmp .LL184
.size "arkoi_mask_u64_f64", .-"arkoi_mask_u64_f64"

.global "arkoi_mask_s64_f32"
.type "arkoi_mask_s64_f32", @function
"arkoi_mask_s64_f32":
	# $02.0 @s64 = $a.0
	mov rcx, rdi
	# $03.0 @f32 = $b.0
	movss xmm8, xmm0
	# $04.0 @s32 = 0
	.loc 1 93 0
	mov edx, 0
	# $08.0 @f64 = cast @f32 $03.0
	.loc 1 94 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm12, xmm10
	# $10.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm9, xmm10
	# $11.0 @bool = equ @f64 $10.0, $08.0
	ucomisd xmm9, xmm12
	# if $11.0 then L248 else L247
	jp .LL247
	je .LL248
	jmp .LL247
.LL247:
	# $12.0 @bool = lth @f64 $10.0, $08.0
	.loc 1 94 0
	ucomisd xmm12, xmm9
	seta al
	# $09.1 @bool = $12.0
	# goto L246
	jmp .LL246
.LL246:
	# if $09.1 then L243 else L244
	.loc 1 94 0
	test al, al
	jne .LL243
	jmp .LL244
.LL244:
	# $04.1 @s32 = $04.0
	mov eax, edx
	# goto L245
	jmp .LL245
.LL245:
	# $23.0 @f64 = cast @f32 $03.0
	.loc 1 96 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm9, xmm10
	# $25.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm12, xmm10
	# $26.0 @bool = equ @f64 $25.0, $23.0
	ucomisd xmm12, xmm9
	# if $26.0 then L258 else L257
	jp .LL257
	je .LL258
	jmp .LL257
.LL257:
	# $27.0 @bool = loe @f64 $25.0, $23.0
	.loc 1 96 0
	ucomisd xmm9, xmm12
	setae dl
	# $24.1 @bool = $27.0
	# goto L256
	jmp .LL256
.LL256:
	# if $24.1 then L253 else L254
	.loc 1 96 0
	test dl, dl
	jne .LL253
	jmp .LL254
.LL254:
	# $04.2 @s32 = $04.1
	mov edx, eax
	# goto L255
	jmp .LL255
.LL255:
	# $38.0 @f64 = cast @f32 $03.0
	.loc 1 98 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm12, xmm10
	# $40.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm9, xmm10
	# $41.0 @bool = equ @f64 $40.0, $38.0
	ucomisd xmm9, xmm12
	# if $41.0 then L268 else L267
	jp .LL267
	je .LL268
	jmp .LL267
.LL267:
	# $42.0 @bool = gth @f64 $40.0, $38.0
	.loc 1 98 0
	ucomisd xmm9, xmm12
	seta al
	# $39.1 @bool = $42.0
	# goto L266
	jmp .LL266
.LL266:
	# if $39.1 then L263 else L264
	.loc 1 98 0
	test al, al
	jne .LL263
	jmp .LL264
.LL264:
	# $04.3 @s32 = $04.2
	# goto L265
	jmp .LL265
.LL265:
	# $53.0 @f64 = cast @f32 $03.0
	.loc 1 100 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm9, xmm10
	# $55.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm12, xmm10
	# $56.0 @bool = equ @f64 $55.0, $53.0
	ucomisd xmm12, xmm9
	# if $56.0 then L278 else L277
	jp .LL277
	je .LL278
	jmp .LL277
.LL277:
	# $57.0 @bool = goe @f64 $55.0, $53.0
	.loc 1 100 0
	ucomisd xmm12, xmm9
	setae al
	# $54.1 @bool = $57.0
	# goto L276
	jmp .LL276
.LL276:
	# if $54.1 then L273 else L274
	.loc 1 100 0
	test al, al
	jne .LL273
	jmp .LL274
.LL274:
	# $04.4 @s32 = $04.3
	mov eax, edx
	# goto L275
	jmp .LL275
.LL275:
	# $68.0 @f64 = cast @f32 $03.0
	.loc 1 102 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm9, xmm10
	# $70.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm12, xmm10
	# $71.0 @bool = equ @f64 $70.0, $68.0
	ucomisd xmm12, xmm9
	# if $71.0 then L288 else L287
	jp .LL287
	je .LL288
	jmp .LL287
.LL287:
	# $72.0 @bool = equ @f64 $70.0, $68.0
	.loc 1 102 0
	ucomisd xmm12, xmm9
	sete dl
	setnp r10b
	and dl, r10b
	# $69.1 @bool = $72.0
	# goto L286
	jmp .LL286
.LL286:
	# if $69.1 then L283 else L284
	.loc 1 102 0
	test dl, dl
	jne .LL283
	jmp .LL284
.LL284:
	# $04.5 @s32 = $04.4
	mov edx, eax
	# goto L285
	jmp .LL285
.LL285:
	# $83.0 @f64 = cast @f32 $03.0
	.loc 1 104 0
	movss xmm10, xmm8
	cvtss2sd xmm10, xmm10
	movsd xmm9, xmm10
	# $85.0 @f64 = cast @s64 $02.0
	cvtsi2sd xmm10, rcx
	movsd xmm8, xmm10
	# $86.0 @bool = equ @f64 $85.0, $83.0
	ucomisd xmm8, xmm9
	# if $86.0 then L298 else L297
	jp .LL297
	je .LL298
	jmp .LL297
.LL297:
	# $87.0 @bool = neq @f64 $85.0, $83.0
	.loc 1 104 0
	ucomisd xmm8, xmm9
	setne al
	setp r10b
	or al, r10b
	# $84.1 @bool = $87.0
	# goto L296
	jmp .LL296
.LL296:
	# if $84.1 then L293 else L294
	.loc 1 104 0
	test al, al
	jne .LL293
	jmp .LL294
.LL294:
	# $04.6 @s32 = $04.5
	mov eax, edx
	# goto L295
	jmp .LL295
.LL295:
	# ret $04.6
	ret
.LL293:
	# $94.0 @s32 = add @s32 $04.5, 32
	.loc 1 105 0
	mov r10d, edx
	add r10d, 32
	mov eax, r10d
	# $95.0 @bool = status overflow $94.0
	# if $95.0 then L301 else L302
	jo .LL301
	jmp .LL302
.LL302:
	# $04.7 @s32 = $94.0
	.loc 1 105 0
	# $04.6 @s32 = $04.7
	# goto L295
	jmp .LL295
.LL301:
	# stop "The sum doesn't fit into @s32"
	.loc 1 105 0
	lea rsi, QWORD PTR [rip + .Ltext59]
	mov rdx, 91
	jmp .Lstop
.LL298:
	# $88.0 @bool = equ @f64 $83.0, 9223372036854775808
	.loc 1 104 0
	ucomisd xmm9, QWORD PTR [rip + .Lfloat60]
	# if $88.0 then L299 else L300
	jp .LL300
	je .LL299
	jmp .LL300
.LL300:
	# $89.0 @s64 = cast @f64 $83.0
	.loc 1 104 0
	cvttsd2si r10, xmm9
	mov rax, r10
	# $90.0 @bool = neq @s64 $02.0, $89.0
	cmp rcx, rax
	setne al
	# $84.2 @bool = $90.0
	# $84.1 @bool = $84.2
	# goto L296
	jmp .LL296
.LL299:
	# $84.3 @bool = 1
	.loc 1 104 0
	mov al, 1
	# $84.1 @bool = $84.3
	# goto L296
	jmp .LL296
.LL283:
	# $79.0 @s32 = add @s32 $04.4, 16
	.loc 1 103 0
	add eax, 16
	# $80.0 @bool = status overflow $79.0
	# if $80.0 then L291 else L292
	jo .LL291
	jmp .LL292
.LL292:
	# $04.8 @s32 = $79.0
	.loc 1 103 0
	# $04.5 @s32 = $04.8
	mov edx, eax
	# goto L285
	jmp .LL285
.LL291:
	# stop "The sum doesn't fit into @s32"
	.loc 1 103 0
	lea rsi, QWORD PTR [rip + .Ltext61]
	mov rdx, 91
	jmp .Lstop
.LL288:
	# $73.0 @bool = equ @f64 $68.0, 9223372036854775808
	.loc 1 102 0
	ucomisd xmm9, QWORD PTR [rip + .Lfloat62]
	# if $73.0 then L289 else L290
	jp .LL290
	je .LL289
	jmp .LL290
.LL290:
	# $74.0 @s64 = cast @f64 $68.0
	.loc 1 102 0
	cvttsd2si r10, xmm9
	mov rdx, r10
	# $75.0 @bool = equ @s64 $02.0, $74.0
	cmp rcx, rdx
	sete dl
	# $69.2 @bool = $75.0
	# $69.1 @bool = $69.2
	# goto L286
	jmp .LL286
.LL289:
	# $69.3 @bool = 0
	.loc 1 102 0
	mov dl, 0
	# $69.1 @bool = $69.3
	# goto L286
	jmp .LL286
.LL273:
	# $64.0 @s32 = add @s32 $04.3, 8
	.loc 1 101 0
	add edx, 8
	# $65.0 @bool = status overflow $64.0
	# if $65.0 then L281 else L282
	jo .LL281
	jmp .LL282
.LL282:
	# $04.9 @s32 = $64.0
	.loc 1 101 0
	mov eax, edx
	# $04.4 @s32 = $04.9
	# goto L275
	jmp .LL275
.LL281:
	# stop "The sum doesn't fit into @s32"
	.loc 1 101 0
	lea rsi, QWORD PTR [rip + .Ltext63]
	mov rdx, 91
	jmp .Lstop
.LL278:
	# $58.0 @bool = equ @f64 $53.0, 9223372036854775808
	.loc 1 100 0
	ucomisd xmm9, QWORD PTR [rip + .Lfloat64]
	# if $58.0 then L279 else L280
	jp .LL280
	je .LL279
	jmp .LL280
.LL280:
	# $59.0 @s64 = cast @f64 $53.0
	.loc 1 100 0
	cvttsd2si r10, xmm9
	mov rax, r10
	# $60.0 @bool = goe @s64 $02.0, $59.0
	cmp rcx, rax
	setge al
	# $54.2 @bool = $60.0
	# $54.1 @bool = $54.2
	# goto L276
	jmp .LL276
.LL279:
	# $54.3 @bool = 0
	.loc 1 100 0
	mov al, 0
	# $54.1 @bool = $54.3
	# goto L276
	jmp .LL276
.LL263:
	# $49.0 @s32 = add @s32 $04.2, 4
	.loc 1 99 0
	mov r10d, edx
	add r10d, 4
	mov eax, r10d
	# $50.0 @bool = status overflow $49.0
	# if $50.0 then L271 else L272
	jo .LL271
	jmp .LL272
.LL272:
	# $04.10 @s32 = $49.0
	.loc 1 99 0
	# $04.3 @s32 = $04.10
	mov edx, eax
	# goto L265
	jmp .LL265
.LL271:
	# stop "The sum doesn't fit into @s32"
	.loc 1 99 0
	lea rsi, QWORD PTR [rip + .Ltext65]
	mov rdx, 90
	jmp .Lstop
.LL268:
	# $43.0 @bool = equ @f64 $38.0, 9223372036854775808
	.loc 1 98 0
	ucomisd xmm12, QWORD PTR [rip + .Lfloat66]
	# if $43.0 then L269 else L270
	jp .LL270
	je .LL269
	jmp .LL270
.LL270:
	# $44.0 @s64 = cast @f64 $38.0
	.loc 1 98 0
	cvttsd2si r10, xmm12
	mov rax, r10
	# $45.0 @bool = gth @s64 $02.0, $44.0
	cmp rcx, rax
	setg al
	# $39.2 @bool = $45.0
	# $39.1 @bool = $39.2
	# goto L266
	jmp .LL266
.LL269:
	# $39.3 @bool = 0
	.loc 1 98 0
	mov al, 0
	# $39.1 @bool = $39.3
	# goto L266
	jmp .LL266
.LL253:
	# $34.0 @s32 = add @s32 $04.1, 2
	.loc 1 97 0
	mov r10d, eax
	add r10d, 2
	mov edx, r10d
	# $35.0 @bool = status overflow $34.0
	# if $35.0 then L261 else L262
	jo .LL261
	jmp .LL262
.LL262:
	# $04.11 @s32 = $34.0
	.loc 1 97 0
	mov eax, edx
	# $04.2 @s32 = $04.11
	mov edx, eax
	# goto L255
	jmp .LL255
.LL261:
	# stop "The sum doesn't fit into @s32"
	.loc 1 97 0
	lea rsi, QWORD PTR [rip + .Ltext67]
	mov rdx, 90
	jmp .Lstop
.LL258:
	# $28.0 @bool = equ @f64 $23.0, 9223372036854775808
	.loc 1 96 0
	ucomisd xmm9, QWORD PTR [rip + .Lfloat68]
	# if $28.0 then L259 else L260
	jp .LL260
	je .LL259
	jmp .LL260
.LL260:
	# $29.0 @s64 = cast @f64 $23.0
	.loc 1 96 0
	cvttsd2si r10, xmm9
	mov rdx, r10
	# $30.0 @bool = loe @s64 $02.0, $29.0
	cmp rcx, rdx
	setle dl
	# $24.2 @bool = $30.0
	# $24.1 @bool = $24.2
	# goto L256
	jmp .LL256
.LL259:
	# $24.3 @bool = 1
	.loc 1 96 0
	mov dl, 1
	# $24.1 @bool = $24.3
	# goto L256
	jmp .LL256
.LL243:
	# $19.0 @s32 = add @s32 0, 1
	.loc 1 95 0
	mov r10d, 0
	add r10d, 1
	mov edx, r10d
	# $20.0 @bool = status overflow $19.0
	# if $20.0 then L251 else L252
	jo .LL251
	jmp .LL252
.LL252:
	# $04.12 @s32 = $19.0
	.loc 1 95 0
	mov eax, edx
	# $04.1 @s32 = $04.12
	# goto L245
	jmp .LL245
.LL251:
	# stop "The sum doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext69]
	mov rdx, 90
	jmp .Lstop
.LL248:
	# $13.0 @bool = equ @f64 $08.0, 9223372036854775808
	.loc 1 94 0
	ucomisd xmm12, QWORD PTR [rip + .Lfloat70]
	# if $13.0 then L249 else L250
	jp .LL250
	je .LL249
	jmp .LL250
.LL250:
	# $14.0 @s64 = cast @f64 $08.0
	.loc 1 94 0
	cvttsd2si r10, xmm12
	mov rax, r10
	# $15.0 @bool = lth @s64 $02.0, $14.0
	cmp rcx, rax
	setl al
	# $09.2 @bool = $15.0
	# $09.1 @bool = $09.2
	# goto L246
	jmp .LL246
.LL249:
	# $09.3 @bool = 1
	.loc 1 94 0
	mov al, 1
	# $09.1 @bool = $09.3
	# goto L246
	jmp .LL246
.size "arkoi_mask_s64_f32", .-"arkoi_mask_s64_f32"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	9007199254740992
	.Lfloat1: .double	9007199254740992
	.Lfloat2: .double	-9007199254740992
	.Lfloat3: .double	9223372036854775808
	.Lfloat4: .double	-9223372036854775808
	.Lfloat5: .double	1.5
	.Lfloat6: .double	1.5
	.Lfloat7: .double	0
	.Lfloat8: .double	9007199254740992
	.Lfloat9: .double	9223372036854775808
	.Lfloat10: .double	0
	.Lfloat11: .double	18446744073709551616
	.Lfloat12: .double	18446744073709549568
	.Lfloat13: .double	9007199254740992
	.Lfloat14: .double	-0.5
	.Lfloat15: .float	16777216
	.Lfloat16: .float	9.223372e+18
	.Lfloat18: .double	9223372036854775808
	.Lfloat20: .double	9223372036854775808
	.Lfloat22: .double	9223372036854775808
	.Lfloat24: .double	9223372036854775808
	.Lfloat26: .double	9223372036854775808
	.Lfloat28: .double	9223372036854775808
	.Lfloat30: .double	9223372036854775808
	.Lfloat32: .double	9223372036854775808
	.Lfloat34: .double	9223372036854775808
	.Lfloat36: .double	9223372036854775808
	.Lfloat38: .double	9223372036854775808
	.Lfloat40: .double	9223372036854775808
	.Lfloat42: .double	18446744073709551616
	.Lfloat43: .double	9223372036854775808
	.Lfloat45: .double	18446744073709551616
	.Lfloat46: .double	9223372036854775808
	.Lfloat48: .double	18446744073709551616
	.Lfloat49: .double	9223372036854775808
	.Lfloat51: .double	18446744073709551616
	.Lfloat52: .double	9223372036854775808
	.Lfloat54: .double	18446744073709551616
	.Lfloat55: .double	9223372036854775808
	.Lfloat57: .double	18446744073709551616
	.Lfloat58: .double	9223372036854775808
	.Lfloat60: .double	9223372036854775808
	.Lfloat62: .double	9223372036854775808
	.Lfloat64: .double	9223372036854775808
	.Lfloat66: .double	9223372036854775808
	.Lfloat68: .double	9223372036854775808
	.Lfloat70: .double	9223372036854775808
.section .rodata
	.Ltext17: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:57:16: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:55:16: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:53:16: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:51:16: The sum doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:49:16: The sum doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:47:16: The sum doesn't fit into @s32\012"
	.Ltext29: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:73:16: The sum doesn't fit into @s32\012"
	.Ltext31: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:71:16: The sum doesn't fit into @s32\012"
	.Ltext33: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:69:16: The sum doesn't fit into @s32\012"
	.Ltext35: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:67:16: The sum doesn't fit into @s32\012"
	.Ltext37: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:65:16: The sum doesn't fit into @s32\012"
	.Ltext39: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:63:16: The sum doesn't fit into @s32\012"
	.Ltext41: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:89:16: The sum doesn't fit into @s32\012"
	.Ltext44: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:87:16: The sum doesn't fit into @s32\012"
	.Ltext47: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:85:16: The sum doesn't fit into @s32\012"
	.Ltext50: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:83:16: The sum doesn't fit into @s32\012"
	.Ltext53: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:81:16: The sum doesn't fit into @s32\012"
	.Ltext56: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:79:16: The sum doesn't fit into @s32\012"
	.Ltext59: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:105:16: The sum doesn't fit into @s32\012"
	.Ltext61: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:103:16: The sum doesn't fit into @s32\012"
	.Ltext63: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:101:16: The sum doesn't fit into @s32\012"
	.Ltext65: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:99:16: The sum doesn't fit into @s32\012"
	.Ltext67: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:97:16: The sum doesn't fit into @s32\012"
	.Ltext69: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:95:16: The sum doesn't fit into @s32\012"
