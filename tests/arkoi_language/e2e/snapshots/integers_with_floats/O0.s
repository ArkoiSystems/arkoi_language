.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/integers_with_floats.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s64 = 9007199254740993
	.loc 1 5 0
	mov rax, 9007199254740993
	# $03.0 @f64 = 9007199254740992
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# arg @s64 9007199254740993
	# arg @f64 9007199254740992
	# $06.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, 9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat1]
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $07.0 @s32 = 44
	.loc 1 5 0
	mov eax, 44
	# $08.0 @bool = neq @s32 $06.0, 44
	cmp ecx, 44
	# if $08.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @s64 = 9007199254740992
	.loc 1 7 0
	mov rax, 9007199254740992
	# $11.0 @f64 = 9007199254740992
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# arg @s64 9007199254740992
	# arg @f64 9007199254740992
	# $14.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, 9007199254740992
	movsd xmm0, QWORD PTR [rip + .Lfloat3]
	call "arkoi_mask_s64_f64"
	# $15.0 @s32 = 26
	.loc 1 7 0
	mov ecx, 26
	# $16.0 @bool = neq @s32 $14.0, 26
	cmp eax, 26
	# if $16.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $18.0 @s64 = -9007199254740993
	.loc 1 9 0
	mov rax, -9007199254740993
	# $19.0 @f64 = -9007199254740992
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# arg @s64 -9007199254740993
	# arg @f64 -9007199254740992
	# $22.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, -9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat5]
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $23.0 @s32 = 35
	.loc 1 9 0
	mov eax, 35
	# $24.0 @bool = neq @s32 $22.0, 35
	cmp ecx, 35
	# if $24.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $26.0 @s64 = 9223372036854775807
	.loc 1 11 0
	mov rax, 9223372036854775807
	# $27.0 @f64 = 9223372036854775808
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# arg @s64 9223372036854775807
	# arg @f64 9223372036854775808
	# $30.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, 9223372036854775807
	movsd xmm0, QWORD PTR [rip + .Lfloat7]
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $31.0 @s32 = 35
	.loc 1 11 0
	mov eax, 35
	# $32.0 @bool = neq @s32 $30.0, 35
	cmp ecx, 35
	# if $32.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $34.0 @s64 = -9223372036854775808
	.loc 1 13 0
	mov rax, -9223372036854775808
	# $35.0 @f64 = -9223372036854775808
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# arg @s64 -9223372036854775808
	# arg @f64 -9223372036854775808
	# $38.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, -9223372036854775808
	movsd xmm0, QWORD PTR [rip + .Lfloat9]
	call "arkoi_mask_s64_f64"
	# $39.0 @s32 = 26
	.loc 1 13 0
	mov ecx, 26
	# $40.0 @bool = neq @s32 $38.0, 26
	cmp eax, 26
	# if $40.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $42.0 @s64 = 1
	.loc 1 15 0
	mov rax, 1
	# $43.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat10]
	# arg @s64 1
	# arg @f64 1.5
	# $46.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $47.0 @s32 = 35
	.loc 1 15 0
	mov eax, 35
	# $48.0 @bool = neq @s32 $46.0, 35
	cmp ecx, 35
	# if $48.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $50.0 @s64 = 2
	.loc 1 17 0
	mov rax, 2
	# $51.0 @f64 = 1.5
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# arg @s64 2
	# arg @f64 1.5
	# $54.0 @s32 = call[arkoi] mask_s64_f64, 2
	mov rdi, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $55.0 @s32 = 44
	.loc 1 17 0
	mov eax, 44
	# $56.0 @bool = neq @s32 $54.0, 44
	cmp ecx, 44
	# if $56.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $58.0 @s64 = 0
	.loc 1 19 0
	mov rax, 0
	# $59.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat14]
	# arg @f64 0
	# $61.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat15]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @s64 0
	# arg @f64 $61.0
	# $64.0 @s32 = call[arkoi] mask_s64_f64, 2
	.loc 1 19 0
	mov rdi, 0
	movsd xmm0, xmm8
	call "arkoi_mask_s64_f64"
	mov ecx, eax
	# $65.0 @s32 = 32
	.loc 1 19 0
	mov eax, 32
	# $66.0 @bool = neq @s32 $64.0, 32
	cmp ecx, 32
	# if $66.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $68.0 @f64 = 9007199254740992
	.loc 1 21 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# $69.0 @s64 = 9007199254740993
	mov rax, 9007199254740993
	# arg @f64 9007199254740992
	# arg @s64 9007199254740993
	# $72.0 @s32 = call[arkoi] mask_f64_s64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat17]
	mov rdi, 9007199254740993
	call "arkoi_mask_f64_s64"
	# $73.0 @s32 = 35
	.loc 1 21 0
	mov ecx, 35
	# $74.0 @bool = neq @s32 $72.0, 35
	cmp eax, 35
	# if $74.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $76.0 @f64 = 9223372036854775808
	.loc 1 23 0
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# $77.0 @s64 = 9223372036854775807
	mov rax, 9223372036854775807
	# arg @f64 9223372036854775808
	# arg @s64 9223372036854775807
	# $80.0 @s32 = call[arkoi] mask_f64_s64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat19]
	mov rdi, 9223372036854775807
	call "arkoi_mask_f64_s64"
	mov ecx, eax
	# $81.0 @s32 = 44
	.loc 1 23 0
	mov eax, 44
	# $82.0 @bool = neq @s32 $80.0, 44
	cmp ecx, 44
	# if $82.0 then L29 else L30
	jne .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $84.0 @f64 = 0
	.loc 1 25 0
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# arg @f64 0
	# $86.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat21]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# $87.0 @s64 = 0
	.loc 1 25 0
	mov rax, 0
	# arg @f64 $86.0
	# arg @s64 0
	# $90.0 @s32 = call[arkoi] mask_f64_s64, 2
	movsd xmm0, xmm8
	mov rdi, 0
	call "arkoi_mask_f64_s64"
	mov ecx, eax
	# $91.0 @s32 = 32
	.loc 1 25 0
	mov eax, 32
	# $92.0 @bool = neq @s32 $90.0, 32
	cmp ecx, 32
	# if $92.0 then L32 else L33
	jne .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $94.0 @u64 = 18446744073709551615
	.loc 1 27 0
	mov rax, 18446744073709551615
	# $95.0 @f64 = 18446744073709551616
	movsd xmm8, QWORD PTR [rip + .Lfloat22]
	# arg @u64 18446744073709551615
	# arg @f64 18446744073709551616
	# $98.0 @s32 = call[arkoi] mask_u64_f64, 2
	mov rdi, 18446744073709551615
	movsd xmm0, QWORD PTR [rip + .Lfloat23]
	call "arkoi_mask_u64_f64"
	# $99.0 @s32 = 35
	.loc 1 27 0
	mov ecx, 35
	# $100.0 @bool = neq @s32 $98.0, 35
	cmp eax, 35
	# if $100.0 then L35 else L36
	jne .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $102.0 @u64 = 18446744073709549568
	.loc 1 29 0
	mov rax, 18446744073709549568
	# $103.0 @f64 = 18446744073709549568
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# arg @u64 18446744073709549568
	# arg @f64 18446744073709549568
	# $106.0 @s32 = call[arkoi] mask_u64_f64, 2
	mov rdi, 18446744073709549568
	movsd xmm0, QWORD PTR [rip + .Lfloat25]
	call "arkoi_mask_u64_f64"
	# $107.0 @s32 = 26
	.loc 1 29 0
	mov ecx, 26
	# $108.0 @bool = neq @s32 $106.0, 26
	cmp eax, 26
	# if $108.0 then L38 else L39
	jne .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $110.0 @u64 = 9007199254740993
	.loc 1 31 0
	mov rax, 9007199254740993
	# $111.0 @f64 = 9007199254740992
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# arg @u64 9007199254740993
	# arg @f64 9007199254740992
	# $114.0 @s32 = call[arkoi] mask_u64_f64, 2
	mov rdi, 9007199254740993
	movsd xmm0, QWORD PTR [rip + .Lfloat27]
	call "arkoi_mask_u64_f64"
	mov ecx, eax
	# $115.0 @s32 = 44
	.loc 1 31 0
	mov eax, 44
	# $116.0 @bool = neq @s32 $114.0, 44
	cmp ecx, 44
	# if $116.0 then L41 else L42
	jne .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $118.0 @u64 = 0
	.loc 1 33 0
	mov rax, 0
	# $119.0 @f64 = -0.5
	movsd xmm8, QWORD PTR [rip + .Lfloat28]
	# arg @u64 0
	# arg @f64 -0.5
	# $122.0 @s32 = call[arkoi] mask_u64_f64, 2
	mov rdi, 0
	movsd xmm0, QWORD PTR [rip + .Lfloat29]
	call "arkoi_mask_u64_f64"
	# $123.0 @s32 = 44
	.loc 1 33 0
	mov ecx, 44
	# $124.0 @bool = neq @s32 $122.0, 44
	cmp eax, 44
	# if $124.0 then L44 else L45
	jne .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $126.0 @s64 = 16777217
	.loc 1 35 0
	mov rax, 16777217
	# $127.0 @f32 = 16777216
	movss xmm8, DWORD PTR [rip + .Lfloat30]
	# arg @s64 16777217
	# arg @f32 16777216
	# $130.0 @s32 = call[arkoi] mask_s64_f32, 2
	mov rdi, 16777217
	movss xmm0, DWORD PTR [rip + .Lfloat31]
	call "arkoi_mask_s64_f32"
	# $131.0 @s32 = 44
	.loc 1 35 0
	mov ecx, 44
	# $132.0 @bool = neq @s32 $130.0, 44
	cmp eax, 44
	# if $132.0 then L47 else L48
	jne .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $134.0 @s64 = 9223372036854775807
	.loc 1 37 0
	mov rax, 9223372036854775807
	# $135.0 @f32 = 9.223372e+18
	movss xmm8, DWORD PTR [rip + .Lfloat32]
	# arg @s64 9223372036854775807
	# arg @f32 9.223372e+18
	# $138.0 @s32 = call[arkoi] mask_s64_f32, 2
	mov rdi, 9223372036854775807
	movss xmm0, DWORD PTR [rip + .Lfloat33]
	call "arkoi_mask_s64_f32"
	# $139.0 @s32 = 35
	.loc 1 37 0
	mov ecx, 35
	# $140.0 @bool = neq @s32 $138.0, 35
	cmp eax, 35
	# if $140.0 then L50 else L51
	jne .LL50
	jmp .LL51
.LL51:
	# $142.0 @s32 = 0
	.loc 1 39 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.17 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $143.0 @s32 = $01.17
	# ret $143.0
	leave
	ret
.LL50:
	# $141.0 @s32 = 17
	.loc 1 38 0
	mov eax, 17
	# $01.1 @s32 = 17
	mov eax, 17
	# $01.17 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL47:
	# $133.0 @s32 = 16
	.loc 1 36 0
	mov eax, 16
	# $01.2 @s32 = 16
	mov eax, 16
	# $01.17 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL44:
	# $125.0 @s32 = 15
	.loc 1 34 0
	mov eax, 15
	# $01.3 @s32 = 15
	mov eax, 15
	# $01.17 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL41:
	# $117.0 @s32 = 14
	.loc 1 32 0
	mov eax, 14
	# $01.4 @s32 = 14
	mov eax, 14
	# $01.17 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL38:
	# $109.0 @s32 = 13
	.loc 1 30 0
	mov eax, 13
	# $01.5 @s32 = 13
	mov eax, 13
	# $01.17 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL35:
	# $101.0 @s32 = 12
	.loc 1 28 0
	mov eax, 12
	# $01.6 @s32 = 12
	mov eax, 12
	# $01.17 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL32:
	# $93.0 @s32 = 11
	.loc 1 26 0
	mov eax, 11
	# $01.7 @s32 = 11
	mov eax, 11
	# $01.17 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL29:
	# $83.0 @s32 = 10
	.loc 1 24 0
	mov eax, 10
	# $01.8 @s32 = 10
	mov eax, 10
	# $01.17 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL26:
	# $75.0 @s32 = 9
	.loc 1 22 0
	mov eax, 9
	# $01.9 @s32 = 9
	mov eax, 9
	# $01.17 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL23:
	# $67.0 @s32 = 8
	.loc 1 20 0
	mov eax, 8
	# $01.10 @s32 = 8
	mov eax, 8
	# $01.17 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL20:
	# $57.0 @s32 = 7
	.loc 1 18 0
	mov eax, 7
	# $01.11 @s32 = 7
	mov eax, 7
	# $01.17 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL17:
	# $49.0 @s32 = 6
	.loc 1 16 0
	mov eax, 6
	# $01.12 @s32 = 6
	mov eax, 6
	# $01.17 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL14:
	# $41.0 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $01.13 @s32 = 5
	mov eax, 5
	# $01.17 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL11:
	# $33.0 @s32 = 4
	.loc 1 12 0
	mov eax, 4
	# $01.14 @s32 = 4
	mov eax, 4
	# $01.17 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL8:
	# $25.0 @s32 = 3
	.loc 1 10 0
	mov eax, 3
	# $01.15 @s32 = 3
	mov eax, 3
	# $01.17 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL5:
	# $17.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.16 @s32 = 2
	mov eax, 2
	# $01.17 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.18 @s32 = 1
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
	# $03.0 @f64 = $02.0
	.loc 1 42 0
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

.global "arkoi_mask_s64_f64"
.type "arkoi_mask_s64_f64", @function
"arkoi_mask_s64_f64":
	# $02.0 @s64 = $a.0
	mov rcx, rdi
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm0
	# $05.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov edx, 0
	# $06.0 @s64 = $02.0
	.loc 1 46 0
	mov rsi, rcx
	# $07.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $09.0 @f64 = cast @s64 $06.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $10.0 @bool = equ @f64 $09.0, $07.0
	ucomisd xmm12, xmm8
	# if $10.0 then L62 else L61
	jp .LL61
	je .LL62
	jmp .LL61
.LL61:
	# $11.0 @bool = lth @f64 $09.0, $07.0
	.loc 1 46 0
	ucomisd xmm8, xmm12
	seta al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L60
	jmp .LL60
.LL60:
	# $15.0 @bool = $08.1
	.loc 1 46 0
	# if $15.0 then L57 else L58
	test al, al
	jne .LL57
	jmp .LL58
.LL58:
	# $04.1 @s32 = $04.0
	# goto L59
	jmp .LL59
.LL59:
	# $20.0 @s64 = $02.0
	.loc 1 48 0
	mov rsi, rcx
	# $21.0 @f64 = $03.0
	movsd xmm12, xmm9
	# $23.0 @f64 = cast @s64 $20.0
	cvtsi2sd xmm10, rsi
	movsd xmm8, xmm10
	# $24.0 @bool = equ @f64 $23.0, $21.0
	ucomisd xmm8, xmm12
	# if $24.0 then L72 else L71
	jp .LL71
	je .LL72
	jmp .LL71
.LL71:
	# $25.0 @bool = loe @f64 $23.0, $21.0
	.loc 1 48 0
	ucomisd xmm12, xmm8
	setae al
	# $22.0 @bool = $25.0
	# $22.1 @bool = $22.0
	# goto L70
	jmp .LL70
.LL70:
	# $29.0 @bool = $22.1
	.loc 1 48 0
	# if $29.0 then L67 else L68
	test al, al
	jne .LL67
	jmp .LL68
.LL68:
	# $04.2 @s32 = $04.1
	# goto L69
	jmp .LL69
.LL69:
	# $34.0 @s64 = $02.0
	.loc 1 50 0
	mov rsi, rcx
	# $35.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $37.0 @f64 = cast @s64 $34.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $38.0 @bool = equ @f64 $37.0, $35.0
	ucomisd xmm12, xmm8
	# if $38.0 then L82 else L81
	jp .LL81
	je .LL82
	jmp .LL81
.LL81:
	# $39.0 @bool = gth @f64 $37.0, $35.0
	.loc 1 50 0
	ucomisd xmm12, xmm8
	seta al
	# $36.0 @bool = $39.0
	# $36.1 @bool = $36.0
	# goto L80
	jmp .LL80
.LL80:
	# $43.0 @bool = $36.1
	.loc 1 50 0
	# if $43.0 then L77 else L78
	test al, al
	jne .LL77
	jmp .LL78
.LL78:
	# $04.3 @s32 = $04.2
	# goto L79
	jmp .LL79
.LL79:
	# $48.0 @s64 = $02.0
	.loc 1 52 0
	mov rsi, rcx
	# $49.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $51.0 @f64 = cast @s64 $48.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $52.0 @bool = equ @f64 $51.0, $49.0
	ucomisd xmm12, xmm8
	# if $52.0 then L92 else L91
	jp .LL91
	je .LL92
	jmp .LL91
.LL91:
	# $53.0 @bool = goe @f64 $51.0, $49.0
	.loc 1 52 0
	ucomisd xmm12, xmm8
	setae al
	# $50.0 @bool = $53.0
	# $50.1 @bool = $50.0
	# goto L90
	jmp .LL90
.LL90:
	# $57.0 @bool = $50.1
	.loc 1 52 0
	# if $57.0 then L87 else L88
	test al, al
	jne .LL87
	jmp .LL88
.LL88:
	# $04.4 @s32 = $04.3
	# goto L89
	jmp .LL89
.LL89:
	# $62.0 @s64 = $02.0
	.loc 1 54 0
	mov rsi, rcx
	# $63.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $65.0 @f64 = cast @s64 $62.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $66.0 @bool = equ @f64 $65.0, $63.0
	ucomisd xmm12, xmm8
	# if $66.0 then L102 else L101
	jp .LL101
	je .LL102
	jmp .LL101
.LL101:
	# $67.0 @bool = equ @f64 $65.0, $63.0
	.loc 1 54 0
	ucomisd xmm12, xmm8
	sete al
	setnp r10b
	and al, r10b
	# $64.0 @bool = $67.0
	# $64.1 @bool = $64.0
	# goto L100
	jmp .LL100
.LL100:
	# $71.0 @bool = $64.1
	.loc 1 54 0
	# if $71.0 then L97 else L98
	test al, al
	jne .LL97
	jmp .LL98
.LL98:
	# $04.5 @s32 = $04.4
	# goto L99
	jmp .LL99
.LL99:
	# $76.0 @s64 = $02.0
	.loc 1 56 0
	# $77.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $79.0 @f64 = cast @s64 $76.0
	cvtsi2sd xmm10, rcx
	movsd xmm9, xmm10
	# $80.0 @bool = equ @f64 $79.0, $77.0
	ucomisd xmm9, xmm8
	# if $80.0 then L112 else L111
	jp .LL111
	je .LL112
	jmp .LL111
.LL111:
	# $81.0 @bool = neq @f64 $79.0, $77.0
	.loc 1 56 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.0 @bool = $81.0
	# $78.1 @bool = $78.0
	# goto L110
	jmp .LL110
.LL110:
	# $85.0 @bool = $78.1
	.loc 1 56 0
	# if $85.0 then L107 else L108
	test al, al
	jne .LL107
	jmp .LL108
.LL108:
	# $04.6 @s32 = $04.5
	mov eax, edx
	# goto L109
	jmp .LL109
.LL109:
	# $90.0 @s32 = $04.6
	.loc 1 58 0
	# $01.0 @s32 = $90.0
	# $91.0 @s32 = $01.0
	# ret $91.0
	ret
.LL107:
	# $86.0 @s32 = $04.5
	.loc 1 57 0
	mov ecx, edx
	# $87.0 @s32 = 32
	mov eax, 32
	# $88.0 @s32 = add @s32 $86.0, 32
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
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 90
	jmp .Lstop
.LL112:
	# $82.0 @bool = equ @f64 $77.0, 9223372036854775808
	.loc 1 56 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat35]
	# if $82.0 then L113 else L114
	jp .LL114
	je .LL113
	jmp .LL114
.LL114:
	# $83.0 @s64 = cast @f64 $77.0
	.loc 1 56 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $84.0 @bool = neq @s64 $76.0, $83.0
	cmp rcx, rax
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
	# $72.0 @s32 = $04.4
	.loc 1 55 0
	mov eax, edx
	# $73.0 @s32 = 16
	mov edx, 16
	# $74.0 @s32 = add @s32 $72.0, 16
	mov r10d, eax
	add r10d, 16
	mov edx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L105 else L106
	jo .LL105
	jmp .LL106
.LL106:
	# $04.8 @s32 = $74.0
	.loc 1 55 0
	mov eax, edx
	# $04.5 @s32 = $04.8
	mov edx, eax
	# goto L99
	jmp .LL99
.LL105:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext36]
	mov rdx, 90
	jmp .Lstop
.LL102:
	# $68.0 @bool = equ @f64 $63.0, 9223372036854775808
	.loc 1 54 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat37]
	# if $68.0 then L103 else L104
	jp .LL104
	je .LL103
	jmp .LL104
.LL104:
	# $69.0 @s64 = cast @f64 $63.0
	.loc 1 54 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $70.0 @bool = equ @s64 $62.0, $69.0
	cmp rsi, rax
	sete al
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L100
	jmp .LL100
.LL103:
	# $64.3 @bool = 0
	.loc 1 54 0
	mov al, 0
	# $64.1 @bool = $64.3
	# goto L100
	jmp .LL100
.LL87:
	# $58.0 @s32 = $04.3
	.loc 1 53 0
	mov eax, edx
	# $59.0 @s32 = 8
	mov edx, 8
	# $60.0 @s32 = add @s32 $58.0, 8
	mov r10d, eax
	add r10d, 8
	mov edx, r10d
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L95 else L96
	jo .LL95
	jmp .LL96
.LL96:
	# $04.9 @s32 = $60.0
	.loc 1 53 0
	mov eax, edx
	# $04.4 @s32 = $04.9
	mov edx, eax
	# goto L89
	jmp .LL89
.LL95:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext38]
	mov rdx, 90
	jmp .Lstop
.LL92:
	# $54.0 @bool = equ @f64 $49.0, 9223372036854775808
	.loc 1 52 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat39]
	# if $54.0 then L93 else L94
	jp .LL94
	je .LL93
	jmp .LL94
.LL94:
	# $55.0 @s64 = cast @f64 $49.0
	.loc 1 52 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $56.0 @bool = goe @s64 $48.0, $55.0
	cmp rsi, rax
	setge al
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L90
	jmp .LL90
.LL93:
	# $50.3 @bool = 0
	.loc 1 52 0
	mov al, 0
	# $50.1 @bool = $50.3
	# goto L90
	jmp .LL90
.LL77:
	# $44.0 @s32 = $04.2
	.loc 1 51 0
	# $45.0 @s32 = 4
	mov eax, 4
	# $46.0 @s32 = add @s32 $44.0, 4
	mov r10d, edx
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
	mov edx, eax
	# goto L79
	jmp .LL79
.LL85:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext40]
	mov rdx, 90
	jmp .Lstop
.LL82:
	# $40.0 @bool = equ @f64 $35.0, 9223372036854775808
	.loc 1 50 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat41]
	# if $40.0 then L83 else L84
	jp .LL84
	je .LL83
	jmp .LL84
.LL84:
	# $41.0 @s64 = cast @f64 $35.0
	.loc 1 50 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $42.0 @bool = gth @s64 $34.0, $41.0
	cmp rsi, rax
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
	# $30.0 @s32 = $04.1
	.loc 1 49 0
	# $31.0 @s32 = 2
	mov eax, 2
	# $32.0 @s32 = add @s32 $30.0, 2
	add edx, 2
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L75 else L76
	jo .LL75
	jmp .LL76
.LL76:
	# $04.11 @s32 = $32.0
	.loc 1 49 0
	mov eax, edx
	# $04.2 @s32 = $04.11
	mov edx, eax
	# goto L69
	jmp .LL69
.LL75:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext42]
	mov rdx, 90
	jmp .Lstop
.LL72:
	# $26.0 @bool = equ @f64 $21.0, 9223372036854775808
	.loc 1 48 0
	ucomisd xmm12, QWORD PTR [rip + .Lfloat43]
	# if $26.0 then L73 else L74
	jp .LL74
	je .LL73
	jmp .LL74
.LL74:
	# $27.0 @s64 = cast @f64 $21.0
	.loc 1 48 0
	cvttsd2si r10, xmm12
	mov rax, r10
	# $28.0 @bool = loe @s64 $20.0, $27.0
	cmp rsi, rax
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
	# $16.0 @s32 = 0
	.loc 1 47 0
	mov eax, 0
	# $17.0 @s32 = 1
	mov eax, 1
	# $18.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov edx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L65 else L66
	jo .LL65
	jmp .LL66
.LL66:
	# $04.12 @s32 = $18.0
	.loc 1 47 0
	mov eax, edx
	# $04.1 @s32 = $04.12
	mov edx, eax
	# goto L59
	jmp .LL59
.LL65:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext44]
	mov rdx, 90
	jmp .Lstop
.LL62:
	# $12.0 @bool = equ @f64 $07.0, 9223372036854775808
	.loc 1 46 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat45]
	# if $12.0 then L63 else L64
	jp .LL64
	je .LL63
	jmp .LL64
.LL64:
	# $13.0 @s64 = cast @f64 $07.0
	.loc 1 46 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $14.0 @bool = lth @s64 $06.0, $13.0
	cmp rsi, rax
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
	movsd xmm9, xmm0
	# $03.0 @s64 = $b.0
	mov rcx, rdi
	# $05.0 @s32 = 0
	.loc 1 61 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov edx, 0
	# $06.0 @f64 = $02.0
	.loc 1 62 0
	movsd xmm8, xmm9
	# $07.0 @s64 = $03.0
	mov rsi, rcx
	# $09.0 @f64 = cast @s64 $07.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $10.0 @bool = equ @f64 $09.0, $06.0
	ucomisd xmm12, xmm8
	# if $10.0 then L124 else L123
	jp .LL123
	je .LL124
	jmp .LL123
.LL123:
	# $11.0 @bool = gth @f64 $09.0, $06.0
	.loc 1 62 0
	ucomisd xmm12, xmm8
	seta al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L122
	jmp .LL122
.LL122:
	# $15.0 @bool = $08.1
	.loc 1 62 0
	# if $15.0 then L119 else L120
	test al, al
	jne .LL119
	jmp .LL120
.LL120:
	# $04.1 @s32 = $04.0
	# goto L121
	jmp .LL121
.LL121:
	# $20.0 @f64 = $02.0
	.loc 1 64 0
	movsd xmm12, xmm9
	# $21.0 @s64 = $03.0
	mov rsi, rcx
	# $23.0 @f64 = cast @s64 $21.0
	cvtsi2sd xmm10, rsi
	movsd xmm8, xmm10
	# $24.0 @bool = equ @f64 $23.0, $20.0
	ucomisd xmm8, xmm12
	# if $24.0 then L134 else L133
	jp .LL133
	je .LL134
	jmp .LL133
.LL133:
	# $25.0 @bool = goe @f64 $23.0, $20.0
	.loc 1 64 0
	ucomisd xmm8, xmm12
	setae al
	# $22.0 @bool = $25.0
	# $22.1 @bool = $22.0
	# goto L132
	jmp .LL132
.LL132:
	# $29.0 @bool = $22.1
	.loc 1 64 0
	# if $29.0 then L129 else L130
	test al, al
	jne .LL129
	jmp .LL130
.LL130:
	# $04.2 @s32 = $04.1
	# goto L131
	jmp .LL131
.LL131:
	# $34.0 @f64 = $02.0
	.loc 1 66 0
	movsd xmm8, xmm9
	# $35.0 @s64 = $03.0
	mov rsi, rcx
	# $37.0 @f64 = cast @s64 $35.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $38.0 @bool = equ @f64 $37.0, $34.0
	ucomisd xmm12, xmm8
	# if $38.0 then L144 else L143
	jp .LL143
	je .LL144
	jmp .LL143
.LL143:
	# $39.0 @bool = lth @f64 $37.0, $34.0
	.loc 1 66 0
	ucomisd xmm8, xmm12
	seta al
	# $36.0 @bool = $39.0
	# $36.1 @bool = $36.0
	# goto L142
	jmp .LL142
.LL142:
	# $43.0 @bool = $36.1
	.loc 1 66 0
	# if $43.0 then L139 else L140
	test al, al
	jne .LL139
	jmp .LL140
.LL140:
	# $04.3 @s32 = $04.2
	# goto L141
	jmp .LL141
.LL141:
	# $48.0 @f64 = $02.0
	.loc 1 68 0
	movsd xmm8, xmm9
	# $49.0 @s64 = $03.0
	mov rsi, rcx
	# $51.0 @f64 = cast @s64 $49.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $52.0 @bool = equ @f64 $51.0, $48.0
	ucomisd xmm12, xmm8
	# if $52.0 then L154 else L153
	jp .LL153
	je .LL154
	jmp .LL153
.LL153:
	# $53.0 @bool = loe @f64 $51.0, $48.0
	.loc 1 68 0
	ucomisd xmm8, xmm12
	setae al
	# $50.0 @bool = $53.0
	# $50.1 @bool = $50.0
	# goto L152
	jmp .LL152
.LL152:
	# $57.0 @bool = $50.1
	.loc 1 68 0
	# if $57.0 then L149 else L150
	test al, al
	jne .LL149
	jmp .LL150
.LL150:
	# $04.4 @s32 = $04.3
	# goto L151
	jmp .LL151
.LL151:
	# $62.0 @f64 = $02.0
	.loc 1 70 0
	movsd xmm8, xmm9
	# $63.0 @s64 = $03.0
	mov rsi, rcx
	# $65.0 @f64 = cast @s64 $63.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $66.0 @bool = equ @f64 $65.0, $62.0
	ucomisd xmm12, xmm8
	# if $66.0 then L164 else L163
	jp .LL163
	je .LL164
	jmp .LL163
.LL163:
	# $67.0 @bool = equ @f64 $65.0, $62.0
	.loc 1 70 0
	ucomisd xmm12, xmm8
	sete al
	setnp r10b
	and al, r10b
	# $64.0 @bool = $67.0
	# $64.1 @bool = $64.0
	# goto L162
	jmp .LL162
.LL162:
	# $71.0 @bool = $64.1
	.loc 1 70 0
	# if $71.0 then L159 else L160
	test al, al
	jne .LL159
	jmp .LL160
.LL160:
	# $04.5 @s32 = $04.4
	# goto L161
	jmp .LL161
.LL161:
	# $76.0 @f64 = $02.0
	.loc 1 72 0
	movsd xmm8, xmm9
	# $77.0 @s64 = $03.0
	# $79.0 @f64 = cast @s64 $77.0
	cvtsi2sd xmm10, rcx
	movsd xmm9, xmm10
	# $80.0 @bool = equ @f64 $79.0, $76.0
	ucomisd xmm9, xmm8
	# if $80.0 then L174 else L173
	jp .LL173
	je .LL174
	jmp .LL173
.LL173:
	# $81.0 @bool = neq @f64 $79.0, $76.0
	.loc 1 72 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.0 @bool = $81.0
	# $78.1 @bool = $78.0
	# goto L172
	jmp .LL172
.LL172:
	# $85.0 @bool = $78.1
	.loc 1 72 0
	# if $85.0 then L169 else L170
	test al, al
	jne .LL169
	jmp .LL170
.LL170:
	# $04.6 @s32 = $04.5
	mov eax, edx
	# goto L171
	jmp .LL171
.LL171:
	# $90.0 @s32 = $04.6
	.loc 1 74 0
	# $01.0 @s32 = $90.0
	# $91.0 @s32 = $01.0
	# ret $91.0
	ret
.LL169:
	# $86.0 @s32 = $04.5
	.loc 1 73 0
	mov ecx, edx
	# $87.0 @s32 = 32
	mov eax, 32
	# $88.0 @s32 = add @s32 $86.0, 32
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
	lea rsi, QWORD PTR [rip + .Ltext46]
	mov rdx, 90
	jmp .Lstop
.LL174:
	# $82.0 @bool = equ @f64 $76.0, 9223372036854775808
	.loc 1 72 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat47]
	# if $82.0 then L175 else L176
	jp .LL176
	je .LL175
	jmp .LL176
.LL176:
	# $83.0 @s64 = cast @f64 $76.0
	.loc 1 72 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $84.0 @bool = neq @s64 $77.0, $83.0
	cmp rcx, rax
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
	# $72.0 @s32 = $04.4
	.loc 1 71 0
	mov eax, edx
	# $73.0 @s32 = 16
	mov edx, 16
	# $74.0 @s32 = add @s32 $72.0, 16
	mov r10d, eax
	add r10d, 16
	mov edx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L167 else L168
	jo .LL167
	jmp .LL168
.LL168:
	# $04.8 @s32 = $74.0
	.loc 1 71 0
	mov eax, edx
	# $04.5 @s32 = $04.8
	mov edx, eax
	# goto L161
	jmp .LL161
.LL167:
	# stop "The sum doesn't fit into @s32"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext48]
	mov rdx, 90
	jmp .Lstop
.LL164:
	# $68.0 @bool = equ @f64 $62.0, 9223372036854775808
	.loc 1 70 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat49]
	# if $68.0 then L165 else L166
	jp .LL166
	je .LL165
	jmp .LL166
.LL166:
	# $69.0 @s64 = cast @f64 $62.0
	.loc 1 70 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $70.0 @bool = equ @s64 $63.0, $69.0
	cmp rsi, rax
	sete al
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L162
	jmp .LL162
.LL165:
	# $64.3 @bool = 0
	.loc 1 70 0
	mov al, 0
	# $64.1 @bool = $64.3
	# goto L162
	jmp .LL162
.LL149:
	# $58.0 @s32 = $04.3
	.loc 1 69 0
	mov eax, edx
	# $59.0 @s32 = 8
	mov edx, 8
	# $60.0 @s32 = add @s32 $58.0, 8
	mov r10d, eax
	add r10d, 8
	mov edx, r10d
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L157 else L158
	jo .LL157
	jmp .LL158
.LL158:
	# $04.9 @s32 = $60.0
	.loc 1 69 0
	mov eax, edx
	# $04.4 @s32 = $04.9
	mov edx, eax
	# goto L151
	jmp .LL151
.LL157:
	# stop "The sum doesn't fit into @s32"
	.loc 1 69 0
	lea rsi, QWORD PTR [rip + .Ltext50]
	mov rdx, 90
	jmp .Lstop
.LL154:
	# $54.0 @bool = equ @f64 $48.0, 9223372036854775808
	.loc 1 68 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat51]
	# if $54.0 then L155 else L156
	jp .LL156
	je .LL155
	jmp .LL156
.LL156:
	# $55.0 @s64 = cast @f64 $48.0
	.loc 1 68 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $56.0 @bool = loe @s64 $49.0, $55.0
	cmp rsi, rax
	setle al
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L152
	jmp .LL152
.LL155:
	# $50.3 @bool = 1
	.loc 1 68 0
	mov al, 1
	# $50.1 @bool = $50.3
	# goto L152
	jmp .LL152
.LL139:
	# $44.0 @s32 = $04.2
	.loc 1 67 0
	# $45.0 @s32 = 4
	mov eax, 4
	# $46.0 @s32 = add @s32 $44.0, 4
	mov r10d, edx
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
	mov edx, eax
	# goto L141
	jmp .LL141
.LL147:
	# stop "The sum doesn't fit into @s32"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext52]
	mov rdx, 90
	jmp .Lstop
.LL144:
	# $40.0 @bool = equ @f64 $34.0, 9223372036854775808
	.loc 1 66 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat53]
	# if $40.0 then L145 else L146
	jp .LL146
	je .LL145
	jmp .LL146
.LL146:
	# $41.0 @s64 = cast @f64 $34.0
	.loc 1 66 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $42.0 @bool = lth @s64 $35.0, $41.0
	cmp rsi, rax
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
	# $30.0 @s32 = $04.1
	.loc 1 65 0
	# $31.0 @s32 = 2
	mov eax, 2
	# $32.0 @s32 = add @s32 $30.0, 2
	add edx, 2
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L137 else L138
	jo .LL137
	jmp .LL138
.LL138:
	# $04.11 @s32 = $32.0
	.loc 1 65 0
	mov eax, edx
	# $04.2 @s32 = $04.11
	mov edx, eax
	# goto L131
	jmp .LL131
.LL137:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext54]
	mov rdx, 90
	jmp .Lstop
.LL134:
	# $26.0 @bool = equ @f64 $20.0, 9223372036854775808
	.loc 1 64 0
	ucomisd xmm12, QWORD PTR [rip + .Lfloat55]
	# if $26.0 then L135 else L136
	jp .LL136
	je .LL135
	jmp .LL136
.LL136:
	# $27.0 @s64 = cast @f64 $20.0
	.loc 1 64 0
	cvttsd2si r10, xmm12
	mov rax, r10
	# $28.0 @bool = goe @s64 $21.0, $27.0
	cmp rsi, rax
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
	# $16.0 @s32 = 0
	.loc 1 63 0
	mov eax, 0
	# $17.0 @s32 = 1
	mov eax, 1
	# $18.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov edx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L127 else L128
	jo .LL127
	jmp .LL128
.LL128:
	# $04.12 @s32 = $18.0
	.loc 1 63 0
	mov eax, edx
	# $04.1 @s32 = $04.12
	mov edx, eax
	# goto L121
	jmp .LL121
.LL127:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext56]
	mov rdx, 90
	jmp .Lstop
.LL124:
	# $12.0 @bool = equ @f64 $06.0, 9223372036854775808
	.loc 1 62 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat57]
	# if $12.0 then L125 else L126
	jp .LL126
	je .LL125
	jmp .LL126
.LL126:
	# $13.0 @s64 = cast @f64 $06.0
	.loc 1 62 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $14.0 @bool = gth @s64 $07.0, $13.0
	cmp rsi, rax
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
	mov rcx, rdi
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm0
	# $05.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov edx, 0
	# $06.0 @u64 = $02.0
	.loc 1 78 0
	mov rsi, rcx
	# $07.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $09.0 @f64 = cast @u64 $06.0
	mov r10, rsi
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
	movsd xmm12, xmm10
	# $10.0 @bool = equ @f64 $09.0, $07.0
	ucomisd xmm12, xmm8
	# if $10.0 then L186 else L185
	jp .LL185
	je .LL186
	jmp .LL185
.LL185:
	# $11.0 @bool = lth @f64 $09.0, $07.0
	.loc 1 78 0
	ucomisd xmm8, xmm12
	seta al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L184
	jmp .LL184
.LL184:
	# $15.0 @bool = $08.1
	.loc 1 78 0
	# if $15.0 then L181 else L182
	test al, al
	jne .LL181
	jmp .LL182
.LL182:
	# $04.1 @s32 = $04.0
	# goto L183
	jmp .LL183
.LL183:
	# $20.0 @u64 = $02.0
	.loc 1 80 0
	mov rsi, rcx
	# $21.0 @f64 = $03.0
	movsd xmm12, xmm9
	# $23.0 @f64 = cast @u64 $20.0
	mov r10, rsi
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
	movsd xmm8, xmm10
	# $24.0 @bool = equ @f64 $23.0, $21.0
	ucomisd xmm8, xmm12
	# if $24.0 then L196 else L195
	jp .LL195
	je .LL196
	jmp .LL195
.LL195:
	# $25.0 @bool = loe @f64 $23.0, $21.0
	.loc 1 80 0
	ucomisd xmm12, xmm8
	setae al
	# $22.0 @bool = $25.0
	# $22.1 @bool = $22.0
	# goto L194
	jmp .LL194
.LL194:
	# $29.0 @bool = $22.1
	.loc 1 80 0
	# if $29.0 then L191 else L192
	test al, al
	jne .LL191
	jmp .LL192
.LL192:
	# $04.2 @s32 = $04.1
	# goto L193
	jmp .LL193
.LL193:
	# $34.0 @u64 = $02.0
	.loc 1 82 0
	mov rsi, rcx
	# $35.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $37.0 @f64 = cast @u64 $34.0
	mov r10, rsi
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
	movsd xmm12, xmm10
	# $38.0 @bool = equ @f64 $37.0, $35.0
	ucomisd xmm12, xmm8
	# if $38.0 then L206 else L205
	jp .LL205
	je .LL206
	jmp .LL205
.LL205:
	# $39.0 @bool = gth @f64 $37.0, $35.0
	.loc 1 82 0
	ucomisd xmm12, xmm8
	seta al
	# $36.0 @bool = $39.0
	# $36.1 @bool = $36.0
	# goto L204
	jmp .LL204
.LL204:
	# $43.0 @bool = $36.1
	.loc 1 82 0
	# if $43.0 then L201 else L202
	test al, al
	jne .LL201
	jmp .LL202
.LL202:
	# $04.3 @s32 = $04.2
	# goto L203
	jmp .LL203
.LL203:
	# $48.0 @u64 = $02.0
	.loc 1 84 0
	mov rsi, rcx
	# $49.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $51.0 @f64 = cast @u64 $48.0
	mov r10, rsi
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
	movsd xmm12, xmm10
	# $52.0 @bool = equ @f64 $51.0, $49.0
	ucomisd xmm12, xmm8
	# if $52.0 then L216 else L215
	jp .LL215
	je .LL216
	jmp .LL215
.LL215:
	# $53.0 @bool = goe @f64 $51.0, $49.0
	.loc 1 84 0
	ucomisd xmm12, xmm8
	setae al
	# $50.0 @bool = $53.0
	# $50.1 @bool = $50.0
	# goto L214
	jmp .LL214
.LL214:
	# $57.0 @bool = $50.1
	.loc 1 84 0
	# if $57.0 then L211 else L212
	test al, al
	jne .LL211
	jmp .LL212
.LL212:
	# $04.4 @s32 = $04.3
	# goto L213
	jmp .LL213
.LL213:
	# $62.0 @u64 = $02.0
	.loc 1 86 0
	mov rsi, rcx
	# $63.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $65.0 @f64 = cast @u64 $62.0
	mov r10, rsi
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
	movsd xmm12, xmm10
	# $66.0 @bool = equ @f64 $65.0, $63.0
	ucomisd xmm12, xmm8
	# if $66.0 then L226 else L225
	jp .LL225
	je .LL226
	jmp .LL225
.LL225:
	# $67.0 @bool = equ @f64 $65.0, $63.0
	.loc 1 86 0
	ucomisd xmm12, xmm8
	sete al
	setnp r10b
	and al, r10b
	# $64.0 @bool = $67.0
	# $64.1 @bool = $64.0
	# goto L224
	jmp .LL224
.LL224:
	# $71.0 @bool = $64.1
	.loc 1 86 0
	# if $71.0 then L221 else L222
	test al, al
	jne .LL221
	jmp .LL222
.LL222:
	# $04.5 @s32 = $04.4
	# goto L223
	jmp .LL223
.LL223:
	# $76.0 @u64 = $02.0
	.loc 1 88 0
	# $77.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $79.0 @f64 = cast @u64 $76.0
	mov r10, rcx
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
	# $80.0 @bool = equ @f64 $79.0, $77.0
	ucomisd xmm9, xmm8
	# if $80.0 then L236 else L235
	jp .LL235
	je .LL236
	jmp .LL235
.LL235:
	# $81.0 @bool = neq @f64 $79.0, $77.0
	.loc 1 88 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $78.0 @bool = $81.0
	# $78.1 @bool = $78.0
	# goto L234
	jmp .LL234
.LL234:
	# $85.0 @bool = $78.1
	.loc 1 88 0
	# if $85.0 then L231 else L232
	test al, al
	jne .LL231
	jmp .LL232
.LL232:
	# $04.6 @s32 = $04.5
	mov eax, edx
	# goto L233
	jmp .LL233
.LL233:
	# $90.0 @s32 = $04.6
	.loc 1 90 0
	# $01.0 @s32 = $90.0
	# $91.0 @s32 = $01.0
	# ret $91.0
	ret
.LL231:
	# $86.0 @s32 = $04.5
	.loc 1 89 0
	mov ecx, edx
	# $87.0 @s32 = 32
	mov eax, 32
	# $88.0 @s32 = add @s32 $86.0, 32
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
	lea rsi, QWORD PTR [rip + .Ltext58]
	mov rdx, 90
	jmp .Lstop
.LL236:
	# $82.0 @bool = equ @f64 $77.0, 18446744073709551616
	.loc 1 88 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat59]
	# if $82.0 then L237 else L238
	jp .LL238
	je .LL237
	jmp .LL238
.LL238:
	# $83.0 @u64 = cast @f64 $77.0
	.loc 1 88 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat60]
	jae .L12
	cvttsd2si r10, xmm10
	jmp .L13
.L12:
	subsd xmm10, QWORD PTR [rip + .Lfloat60]
	cvttsd2si r10, xmm10
	btc r10, 63
.L13:
	mov rax, r10
	# $84.0 @bool = neq @u64 $76.0, $83.0
	cmp rcx, rax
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
	# $72.0 @s32 = $04.4
	.loc 1 87 0
	mov eax, edx
	# $73.0 @s32 = 16
	mov edx, 16
	# $74.0 @s32 = add @s32 $72.0, 16
	mov r10d, eax
	add r10d, 16
	mov edx, r10d
	# $75.0 @bool = status overflow $74.0
	# if $75.0 then L229 else L230
	jo .LL229
	jmp .LL230
.LL230:
	# $04.8 @s32 = $74.0
	.loc 1 87 0
	mov eax, edx
	# $04.5 @s32 = $04.8
	mov edx, eax
	# goto L223
	jmp .LL223
.LL229:
	# stop "The sum doesn't fit into @s32"
	.loc 1 87 0
	lea rsi, QWORD PTR [rip + .Ltext61]
	mov rdx, 90
	jmp .Lstop
.LL226:
	# $68.0 @bool = equ @f64 $63.0, 18446744073709551616
	.loc 1 86 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat62]
	# if $68.0 then L227 else L228
	jp .LL228
	je .LL227
	jmp .LL228
.LL228:
	# $69.0 @u64 = cast @f64 $63.0
	.loc 1 86 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat63]
	jae .L14
	cvttsd2si r10, xmm10
	jmp .L15
.L14:
	subsd xmm10, QWORD PTR [rip + .Lfloat63]
	cvttsd2si r10, xmm10
	btc r10, 63
.L15:
	mov rax, r10
	# $70.0 @bool = equ @u64 $62.0, $69.0
	cmp rsi, rax
	sete al
	# $64.2 @bool = $70.0
	# $64.1 @bool = $64.2
	# goto L224
	jmp .LL224
.LL227:
	# $64.3 @bool = 0
	.loc 1 86 0
	mov al, 0
	# $64.1 @bool = $64.3
	# goto L224
	jmp .LL224
.LL211:
	# $58.0 @s32 = $04.3
	.loc 1 85 0
	mov eax, edx
	# $59.0 @s32 = 8
	mov edx, 8
	# $60.0 @s32 = add @s32 $58.0, 8
	mov r10d, eax
	add r10d, 8
	mov edx, r10d
	# $61.0 @bool = status overflow $60.0
	# if $61.0 then L219 else L220
	jo .LL219
	jmp .LL220
.LL220:
	# $04.9 @s32 = $60.0
	.loc 1 85 0
	mov eax, edx
	# $04.4 @s32 = $04.9
	mov edx, eax
	# goto L213
	jmp .LL213
.LL219:
	# stop "The sum doesn't fit into @s32"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext64]
	mov rdx, 90
	jmp .Lstop
.LL216:
	# $54.0 @bool = equ @f64 $49.0, 18446744073709551616
	.loc 1 84 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat65]
	# if $54.0 then L217 else L218
	jp .LL218
	je .LL217
	jmp .LL218
.LL218:
	# $55.0 @u64 = cast @f64 $49.0
	.loc 1 84 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat66]
	jae .L16
	cvttsd2si r10, xmm10
	jmp .L17
.L16:
	subsd xmm10, QWORD PTR [rip + .Lfloat66]
	cvttsd2si r10, xmm10
	btc r10, 63
.L17:
	mov rax, r10
	# $56.0 @bool = goe @u64 $48.0, $55.0
	cmp rsi, rax
	setae al
	# $50.2 @bool = $56.0
	# $50.1 @bool = $50.2
	# goto L214
	jmp .LL214
.LL217:
	# $50.3 @bool = 0
	.loc 1 84 0
	mov al, 0
	# $50.1 @bool = $50.3
	# goto L214
	jmp .LL214
.LL201:
	# $44.0 @s32 = $04.2
	.loc 1 83 0
	# $45.0 @s32 = 4
	mov eax, 4
	# $46.0 @s32 = add @s32 $44.0, 4
	mov r10d, edx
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
	mov edx, eax
	# goto L203
	jmp .LL203
.LL209:
	# stop "The sum doesn't fit into @s32"
	.loc 1 83 0
	lea rsi, QWORD PTR [rip + .Ltext67]
	mov rdx, 90
	jmp .Lstop
.LL206:
	# $40.0 @bool = equ @f64 $35.0, 18446744073709551616
	.loc 1 82 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat68]
	# if $40.0 then L207 else L208
	jp .LL208
	je .LL207
	jmp .LL208
.LL208:
	# $41.0 @u64 = cast @f64 $35.0
	.loc 1 82 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat69]
	jae .L18
	cvttsd2si r10, xmm10
	jmp .L19
.L18:
	subsd xmm10, QWORD PTR [rip + .Lfloat69]
	cvttsd2si r10, xmm10
	btc r10, 63
.L19:
	mov rax, r10
	# $42.0 @bool = gth @u64 $34.0, $41.0
	cmp rsi, rax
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
	# $30.0 @s32 = $04.1
	.loc 1 81 0
	# $31.0 @s32 = 2
	mov eax, 2
	# $32.0 @s32 = add @s32 $30.0, 2
	add edx, 2
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L199 else L200
	jo .LL199
	jmp .LL200
.LL200:
	# $04.11 @s32 = $32.0
	.loc 1 81 0
	mov eax, edx
	# $04.2 @s32 = $04.11
	mov edx, eax
	# goto L193
	jmp .LL193
.LL199:
	# stop "The sum doesn't fit into @s32"
	.loc 1 81 0
	lea rsi, QWORD PTR [rip + .Ltext70]
	mov rdx, 90
	jmp .Lstop
.LL196:
	# $26.0 @bool = equ @f64 $21.0, 18446744073709551616
	.loc 1 80 0
	ucomisd xmm12, QWORD PTR [rip + .Lfloat71]
	# if $26.0 then L197 else L198
	jp .LL198
	je .LL197
	jmp .LL198
.LL198:
	# $27.0 @u64 = cast @f64 $21.0
	.loc 1 80 0
	movsd xmm10, xmm12
	ucomisd xmm10, QWORD PTR [rip + .Lfloat72]
	jae .L20
	cvttsd2si r10, xmm10
	jmp .L21
.L20:
	subsd xmm10, QWORD PTR [rip + .Lfloat72]
	cvttsd2si r10, xmm10
	btc r10, 63
.L21:
	mov rax, r10
	# $28.0 @bool = loe @u64 $20.0, $27.0
	cmp rsi, rax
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
	# $16.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $17.0 @s32 = 1
	mov eax, 1
	# $18.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov edx, r10d
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L189 else L190
	jo .LL189
	jmp .LL190
.LL190:
	# $04.12 @s32 = $18.0
	.loc 1 79 0
	mov eax, edx
	# $04.1 @s32 = $04.12
	mov edx, eax
	# goto L183
	jmp .LL183
.LL189:
	# stop "The sum doesn't fit into @s32"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext73]
	mov rdx, 90
	jmp .Lstop
.LL186:
	# $12.0 @bool = equ @f64 $07.0, 18446744073709551616
	.loc 1 78 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat74]
	# if $12.0 then L187 else L188
	jp .LL188
	je .LL187
	jmp .LL188
.LL188:
	# $13.0 @u64 = cast @f64 $07.0
	.loc 1 78 0
	movsd xmm10, xmm8
	ucomisd xmm10, QWORD PTR [rip + .Lfloat75]
	jae .L22
	cvttsd2si r10, xmm10
	jmp .L23
.L22:
	subsd xmm10, QWORD PTR [rip + .Lfloat75]
	cvttsd2si r10, xmm10
	btc r10, 63
.L23:
	mov rax, r10
	# $14.0 @bool = lth @u64 $06.0, $13.0
	cmp rsi, rax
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
	movss xmm9, xmm0
	# $05.0 @s32 = 0
	.loc 1 93 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov esi, 0
	# $06.0 @s64 = $02.0
	.loc 1 94 0
	mov rdx, rcx
	# $07.0 @f32 = $03.0
	movss xmm8, xmm9
	# $08.0 @f64 = cast @f32 $07.0
	cvtss2sd xmm8, xmm8
	# $10.0 @f64 = cast @s64 $06.0
	cvtsi2sd xmm10, rdx
	movsd xmm12, xmm10
	# $11.0 @bool = equ @f64 $10.0, $08.0
	ucomisd xmm12, xmm8
	# if $11.0 then L248 else L247
	jp .LL247
	je .LL248
	jmp .LL247
.LL247:
	# $12.0 @bool = lth @f64 $10.0, $08.0
	.loc 1 94 0
	ucomisd xmm8, xmm12
	seta al
	# $09.0 @bool = $12.0
	# $09.1 @bool = $09.0
	# goto L246
	jmp .LL246
.LL246:
	# $16.0 @bool = $09.1
	.loc 1 94 0
	# if $16.0 then L243 else L244
	test al, al
	jne .LL243
	jmp .LL244
.LL244:
	# $04.1 @s32 = $04.0
	mov edx, esi
	# goto L245
	jmp .LL245
.LL245:
	# $21.0 @s64 = $02.0
	.loc 1 96 0
	mov rsi, rcx
	# $22.0 @f32 = $03.0
	movss xmm8, xmm9
	# $23.0 @f64 = cast @f32 $22.0
	cvtss2sd xmm8, xmm8
	# $25.0 @f64 = cast @s64 $21.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $26.0 @bool = equ @f64 $25.0, $23.0
	ucomisd xmm12, xmm8
	# if $26.0 then L258 else L257
	jp .LL257
	je .LL258
	jmp .LL257
.LL257:
	# $27.0 @bool = loe @f64 $25.0, $23.0
	.loc 1 96 0
	ucomisd xmm8, xmm12
	setae al
	# $24.0 @bool = $27.0
	# $24.1 @bool = $24.0
	# goto L256
	jmp .LL256
.LL256:
	# $31.0 @bool = $24.1
	.loc 1 96 0
	# if $31.0 then L253 else L254
	test al, al
	jne .LL253
	jmp .LL254
.LL254:
	# $04.2 @s32 = $04.1
	# goto L255
	jmp .LL255
.LL255:
	# $36.0 @s64 = $02.0
	.loc 1 98 0
	mov rsi, rcx
	# $37.0 @f32 = $03.0
	movss xmm8, xmm9
	# $38.0 @f64 = cast @f32 $37.0
	cvtss2sd xmm8, xmm8
	# $40.0 @f64 = cast @s64 $36.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $41.0 @bool = equ @f64 $40.0, $38.0
	ucomisd xmm12, xmm8
	# if $41.0 then L268 else L267
	jp .LL267
	je .LL268
	jmp .LL267
.LL267:
	# $42.0 @bool = gth @f64 $40.0, $38.0
	.loc 1 98 0
	ucomisd xmm12, xmm8
	seta al
	# $39.0 @bool = $42.0
	# $39.1 @bool = $39.0
	# goto L266
	jmp .LL266
.LL266:
	# $46.0 @bool = $39.1
	.loc 1 98 0
	# if $46.0 then L263 else L264
	test al, al
	jne .LL263
	jmp .LL264
.LL264:
	# $04.3 @s32 = $04.2
	# goto L265
	jmp .LL265
.LL265:
	# $51.0 @s64 = $02.0
	.loc 1 100 0
	mov rsi, rcx
	# $52.0 @f32 = $03.0
	movss xmm8, xmm9
	# $53.0 @f64 = cast @f32 $52.0
	cvtss2sd xmm8, xmm8
	# $55.0 @f64 = cast @s64 $51.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $56.0 @bool = equ @f64 $55.0, $53.0
	ucomisd xmm12, xmm8
	# if $56.0 then L278 else L277
	jp .LL277
	je .LL278
	jmp .LL277
.LL277:
	# $57.0 @bool = goe @f64 $55.0, $53.0
	.loc 1 100 0
	ucomisd xmm12, xmm8
	setae al
	# $54.0 @bool = $57.0
	# $54.1 @bool = $54.0
	# goto L276
	jmp .LL276
.LL276:
	# $61.0 @bool = $54.1
	.loc 1 100 0
	# if $61.0 then L273 else L274
	test al, al
	jne .LL273
	jmp .LL274
.LL274:
	# $04.4 @s32 = $04.3
	# goto L275
	jmp .LL275
.LL275:
	# $66.0 @s64 = $02.0
	.loc 1 102 0
	mov rsi, rcx
	# $67.0 @f32 = $03.0
	movss xmm8, xmm9
	# $68.0 @f64 = cast @f32 $67.0
	cvtss2sd xmm8, xmm8
	# $70.0 @f64 = cast @s64 $66.0
	cvtsi2sd xmm10, rsi
	movsd xmm12, xmm10
	# $71.0 @bool = equ @f64 $70.0, $68.0
	ucomisd xmm12, xmm8
	# if $71.0 then L288 else L287
	jp .LL287
	je .LL288
	jmp .LL287
.LL287:
	# $72.0 @bool = equ @f64 $70.0, $68.0
	.loc 1 102 0
	ucomisd xmm12, xmm8
	sete al
	setnp r10b
	and al, r10b
	# $69.0 @bool = $72.0
	# $69.1 @bool = $69.0
	# goto L286
	jmp .LL286
.LL286:
	# $76.0 @bool = $69.1
	.loc 1 102 0
	# if $76.0 then L283 else L284
	test al, al
	jne .LL283
	jmp .LL284
.LL284:
	# $04.5 @s32 = $04.4
	# goto L285
	jmp .LL285
.LL285:
	# $81.0 @s64 = $02.0
	.loc 1 104 0
	mov rax, rcx
	# $82.0 @f32 = $03.0
	movss xmm8, xmm9
	# $83.0 @f64 = cast @f32 $82.0
	cvtss2sd xmm8, xmm8
	# $85.0 @f64 = cast @s64 $81.0
	cvtsi2sd xmm10, rax
	movsd xmm9, xmm10
	# $86.0 @bool = equ @f64 $85.0, $83.0
	ucomisd xmm9, xmm8
	# if $86.0 then L298 else L297
	jp .LL297
	je .LL298
	jmp .LL297
.LL297:
	# $87.0 @bool = neq @f64 $85.0, $83.0
	.loc 1 104 0
	ucomisd xmm9, xmm8
	setne al
	setp r10b
	or al, r10b
	# $84.0 @bool = $87.0
	# $84.1 @bool = $84.0
	# goto L296
	jmp .LL296
.LL296:
	# $91.0 @bool = $84.1
	.loc 1 104 0
	# if $91.0 then L293 else L294
	test al, al
	jne .LL293
	jmp .LL294
.LL294:
	# $04.6 @s32 = $04.5
	mov eax, edx
	# goto L295
	jmp .LL295
.LL295:
	# $96.0 @s32 = $04.6
	.loc 1 106 0
	# $01.0 @s32 = $96.0
	# $97.0 @s32 = $01.0
	# ret $97.0
	ret
.LL293:
	# $92.0 @s32 = $04.5
	.loc 1 105 0
	mov ecx, edx
	# $93.0 @s32 = 32
	mov eax, 32
	# $94.0 @s32 = add @s32 $92.0, 32
	add ecx, 32
	# $95.0 @bool = status overflow $94.0
	# if $95.0 then L301 else L302
	jo .LL301
	jmp .LL302
.LL302:
	# $04.7 @s32 = $94.0
	.loc 1 105 0
	mov eax, ecx
	# $04.6 @s32 = $04.7
	# goto L295
	jmp .LL295
.LL301:
	# stop "The sum doesn't fit into @s32"
	.loc 1 105 0
	lea rsi, QWORD PTR [rip + .Ltext76]
	mov rdx, 91
	jmp .Lstop
.LL298:
	# $88.0 @bool = equ @f64 $83.0, 9223372036854775808
	.loc 1 104 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat77]
	# if $88.0 then L299 else L300
	jp .LL300
	je .LL299
	jmp .LL300
.LL300:
	# $89.0 @s64 = cast @f64 $83.0
	.loc 1 104 0
	cvttsd2si r10, xmm8
	mov rcx, r10
	# $90.0 @bool = neq @s64 $81.0, $89.0
	cmp rax, rcx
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
	# $77.0 @s32 = $04.4
	.loc 1 103 0
	# $78.0 @s32 = 16
	mov eax, 16
	# $79.0 @s32 = add @s32 $77.0, 16
	add edx, 16
	# $80.0 @bool = status overflow $79.0
	# if $80.0 then L291 else L292
	jo .LL291
	jmp .LL292
.LL292:
	# $04.8 @s32 = $79.0
	.loc 1 103 0
	mov eax, edx
	# $04.5 @s32 = $04.8
	mov edx, eax
	# goto L285
	jmp .LL285
.LL291:
	# stop "The sum doesn't fit into @s32"
	.loc 1 103 0
	lea rsi, QWORD PTR [rip + .Ltext78]
	mov rdx, 91
	jmp .Lstop
.LL288:
	# $73.0 @bool = equ @f64 $68.0, 9223372036854775808
	.loc 1 102 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat79]
	# if $73.0 then L289 else L290
	jp .LL290
	je .LL289
	jmp .LL290
.LL290:
	# $74.0 @s64 = cast @f64 $68.0
	.loc 1 102 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $75.0 @bool = equ @s64 $66.0, $74.0
	cmp rsi, rax
	sete al
	# $69.2 @bool = $75.0
	# $69.1 @bool = $69.2
	# goto L286
	jmp .LL286
.LL289:
	# $69.3 @bool = 0
	.loc 1 102 0
	mov al, 0
	# $69.1 @bool = $69.3
	# goto L286
	jmp .LL286
.LL273:
	# $62.0 @s32 = $04.3
	.loc 1 101 0
	# $63.0 @s32 = 8
	mov eax, 8
	# $64.0 @s32 = add @s32 $62.0, 8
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
	mov edx, eax
	# goto L275
	jmp .LL275
.LL281:
	# stop "The sum doesn't fit into @s32"
	.loc 1 101 0
	lea rsi, QWORD PTR [rip + .Ltext80]
	mov rdx, 91
	jmp .Lstop
.LL278:
	# $58.0 @bool = equ @f64 $53.0, 9223372036854775808
	.loc 1 100 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat81]
	# if $58.0 then L279 else L280
	jp .LL280
	je .LL279
	jmp .LL280
.LL280:
	# $59.0 @s64 = cast @f64 $53.0
	.loc 1 100 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $60.0 @bool = goe @s64 $51.0, $59.0
	cmp rsi, rax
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
	# $47.0 @s32 = $04.2
	.loc 1 99 0
	# $48.0 @s32 = 4
	mov eax, 4
	# $49.0 @s32 = add @s32 $47.0, 4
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
	lea rsi, QWORD PTR [rip + .Ltext82]
	mov rdx, 90
	jmp .Lstop
.LL268:
	# $43.0 @bool = equ @f64 $38.0, 9223372036854775808
	.loc 1 98 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat83]
	# if $43.0 then L269 else L270
	jp .LL270
	je .LL269
	jmp .LL270
.LL270:
	# $44.0 @s64 = cast @f64 $38.0
	.loc 1 98 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $45.0 @bool = gth @s64 $36.0, $44.0
	cmp rsi, rax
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
	# $32.0 @s32 = $04.1
	.loc 1 97 0
	# $33.0 @s32 = 2
	mov eax, 2
	# $34.0 @s32 = add @s32 $32.0, 2
	add edx, 2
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
	lea rsi, QWORD PTR [rip + .Ltext84]
	mov rdx, 90
	jmp .Lstop
.LL258:
	# $28.0 @bool = equ @f64 $23.0, 9223372036854775808
	.loc 1 96 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat85]
	# if $28.0 then L259 else L260
	jp .LL260
	je .LL259
	jmp .LL260
.LL260:
	# $29.0 @s64 = cast @f64 $23.0
	.loc 1 96 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $30.0 @bool = loe @s64 $21.0, $29.0
	cmp rsi, rax
	setle al
	# $24.2 @bool = $30.0
	# $24.1 @bool = $24.2
	# goto L256
	jmp .LL256
.LL259:
	# $24.3 @bool = 1
	.loc 1 96 0
	mov al, 1
	# $24.1 @bool = $24.3
	# goto L256
	jmp .LL256
.LL243:
	# $17.0 @s32 = 0
	.loc 1 95 0
	mov eax, 0
	# $18.0 @s32 = 1
	mov eax, 1
	# $19.0 @s32 = add @s32 0, 1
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
	mov edx, eax
	# goto L245
	jmp .LL245
.LL251:
	# stop "The sum doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext86]
	mov rdx, 90
	jmp .Lstop
.LL248:
	# $13.0 @bool = equ @f64 $08.0, 9223372036854775808
	.loc 1 94 0
	ucomisd xmm8, QWORD PTR [rip + .Lfloat87]
	# if $13.0 then L249 else L250
	jp .LL250
	je .LL249
	jmp .LL250
.LL250:
	# $14.0 @s64 = cast @f64 $08.0
	.loc 1 94 0
	cvttsd2si r10, xmm8
	mov rax, r10
	# $15.0 @bool = lth @s64 $06.0, $14.0
	cmp rdx, rax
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
	.Lfloat2: .double	9007199254740992
	.Lfloat3: .double	9007199254740992
	.Lfloat4: .double	-9007199254740992
	.Lfloat5: .double	-9007199254740992
	.Lfloat6: .double	9223372036854775808
	.Lfloat7: .double	9223372036854775808
	.Lfloat8: .double	-9223372036854775808
	.Lfloat9: .double	-9223372036854775808
	.Lfloat10: .double	1.5
	.Lfloat11: .double	1.5
	.Lfloat12: .double	1.5
	.Lfloat13: .double	1.5
	.Lfloat14: .double	0
	.Lfloat15: .double	0
	.Lfloat16: .double	9007199254740992
	.Lfloat17: .double	9007199254740992
	.Lfloat18: .double	9223372036854775808
	.Lfloat19: .double	9223372036854775808
	.Lfloat20: .double	0
	.Lfloat21: .double	0
	.Lfloat22: .double	18446744073709551616
	.Lfloat23: .double	18446744073709551616
	.Lfloat24: .double	18446744073709549568
	.Lfloat25: .double	18446744073709549568
	.Lfloat26: .double	9007199254740992
	.Lfloat27: .double	9007199254740992
	.Lfloat28: .double	-0.5
	.Lfloat29: .double	-0.5
	.Lfloat30: .float	16777216
	.Lfloat31: .float	16777216
	.Lfloat32: .float	9.223372e+18
	.Lfloat33: .float	9.223372e+18
	.Lfloat35: .double	9223372036854775808
	.Lfloat37: .double	9223372036854775808
	.Lfloat39: .double	9223372036854775808
	.Lfloat41: .double	9223372036854775808
	.Lfloat43: .double	9223372036854775808
	.Lfloat45: .double	9223372036854775808
	.Lfloat47: .double	9223372036854775808
	.Lfloat49: .double	9223372036854775808
	.Lfloat51: .double	9223372036854775808
	.Lfloat53: .double	9223372036854775808
	.Lfloat55: .double	9223372036854775808
	.Lfloat57: .double	9223372036854775808
	.Lfloat59: .double	18446744073709551616
	.Lfloat60: .double	9223372036854775808
	.Lfloat62: .double	18446744073709551616
	.Lfloat63: .double	9223372036854775808
	.Lfloat65: .double	18446744073709551616
	.Lfloat66: .double	9223372036854775808
	.Lfloat68: .double	18446744073709551616
	.Lfloat69: .double	9223372036854775808
	.Lfloat71: .double	18446744073709551616
	.Lfloat72: .double	9223372036854775808
	.Lfloat74: .double	18446744073709551616
	.Lfloat75: .double	9223372036854775808
	.Lfloat77: .double	9223372036854775808
	.Lfloat79: .double	9223372036854775808
	.Lfloat81: .double	9223372036854775808
	.Lfloat83: .double	9223372036854775808
	.Lfloat85: .double	9223372036854775808
	.Lfloat87: .double	9223372036854775808
.section .rodata
	.Ltext34: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:57:16: The sum doesn't fit into @s32\012"
	.Ltext36: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:55:16: The sum doesn't fit into @s32\012"
	.Ltext38: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:53:16: The sum doesn't fit into @s32\012"
	.Ltext40: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:51:16: The sum doesn't fit into @s32\012"
	.Ltext42: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:49:16: The sum doesn't fit into @s32\012"
	.Ltext44: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:47:16: The sum doesn't fit into @s32\012"
	.Ltext46: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:73:16: The sum doesn't fit into @s32\012"
	.Ltext48: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:71:16: The sum doesn't fit into @s32\012"
	.Ltext50: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:69:16: The sum doesn't fit into @s32\012"
	.Ltext52: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:67:16: The sum doesn't fit into @s32\012"
	.Ltext54: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:65:16: The sum doesn't fit into @s32\012"
	.Ltext56: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:63:16: The sum doesn't fit into @s32\012"
	.Ltext58: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:89:16: The sum doesn't fit into @s32\012"
	.Ltext61: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:87:16: The sum doesn't fit into @s32\012"
	.Ltext64: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:85:16: The sum doesn't fit into @s32\012"
	.Ltext67: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:83:16: The sum doesn't fit into @s32\012"
	.Ltext70: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:81:16: The sum doesn't fit into @s32\012"
	.Ltext73: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:79:16: The sum doesn't fit into @s32\012"
	.Ltext76: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:105:16: The sum doesn't fit into @s32\012"
	.Ltext78: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:103:16: The sum doesn't fit into @s32\012"
	.Ltext80: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:101:16: The sum doesn't fit into @s32\012"
	.Ltext82: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:99:16: The sum doesn't fit into @s32\012"
	.Ltext84: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:97:16: The sum doesn't fit into @s32\012"
	.Ltext86: .string	"arkoi_language/e2e/programs/integers_with_floats.ark:95:16: The sum doesn't fit into @s32\012"
