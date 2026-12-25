.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/nan_comparisons.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 32, 0
	# arg @f64 1
	# arg @f64 2
	# $06.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 2 0
	movsd xmm0, QWORD PTR [rip + .Lfloat0]
	movsd xmm1, QWORD PTR [rip + .Lfloat1]
	call "arkoi_branches_f64"
	# $08.0 @bool = neq @s32 $06.0, 35
	.loc 1 2 0
	cmp eax, 35
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# arg @f64 2
	# arg @f64 2
	# $14.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 4 0
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	movsd xmm1, QWORD PTR [rip + .Lfloat3]
	call "arkoi_branches_f64"
	# $16.0 @bool = neq @s32 $14.0, 26
	.loc 1 4 0
	cmp eax, 26
	setne al
	# if $16.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @f64 2
	# arg @f64 1
	# $22.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 6 0
	movsd xmm0, QWORD PTR [rip + .Lfloat4]
	movsd xmm1, QWORD PTR [rip + .Lfloat5]
	call "arkoi_branches_f64"
	# $24.0 @bool = neq @s32 $22.0, 44
	.loc 1 6 0
	cmp eax, 44
	setne al
	# if $24.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# arg @f64 0
	# arg @f64 -0
	# $30.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 8 0
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	movsd xmm1, QWORD PTR [rip + .Lfloat7]
	call "arkoi_branches_f64"
	# $32.0 @bool = neq @s32 $30.0, 26
	.loc 1 8 0
	cmp eax, 26
	setne al
	# if $32.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# arg @f64 0
	# $36.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 10 0
	movsd xmm0, QWORD PTR [rip + .Lfloat8]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $36.0
	# arg @f64 1
	# $40.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 10 0
	movsd xmm0, xmm8
	movsd xmm1, QWORD PTR [rip + .Lfloat9]
	call "arkoi_branches_f64"
	# $42.0 @bool = neq @s32 $40.0, 32
	.loc 1 10 0
	cmp eax, 32
	setne al
	# if $42.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @f64 0
	# $47.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 12 0
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 1
	# arg @f64 $47.0
	# $50.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 12 0
	movsd xmm0, QWORD PTR [rip + .Lfloat11]
	movsd xmm1, xmm8
	call "arkoi_branches_f64"
	# $52.0 @bool = neq @s32 $50.0, 32
	.loc 1 12 0
	cmp eax, 32
	setne al
	# if $52.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# arg @f64 0
	# $56.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rip + .Lfloat12]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 8], xmm0
	# arg @f64 0
	# $59.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rip + .Lfloat13]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $56.0
	# arg @f64 $59.0
	# $62.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rbp - 8]
	movsd xmm1, xmm8
	call "arkoi_branches_f64"
	# $64.0 @bool = neq @s32 $62.0, 32
	.loc 1 14 0
	cmp eax, 32
	setne al
	# if $64.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# arg @f64 1
	# arg @f64 2
	# $70.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 16 0
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	movsd xmm1, QWORD PTR [rip + .Lfloat15]
	call "arkoi_values_f64"
	# $72.0 @bool = neq @s32 $70.0, 35
	.loc 1 16 0
	cmp eax, 35
	setne al
	# if $72.0 then L23 else L24
	test al, al
	jnz .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# arg @f64 2
	# arg @f64 2
	# $78.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 18 0
	movsd xmm0, QWORD PTR [rip + .Lfloat16]
	movsd xmm1, QWORD PTR [rip + .Lfloat17]
	call "arkoi_values_f64"
	# $80.0 @bool = neq @s32 $78.0, 26
	.loc 1 18 0
	cmp eax, 26
	setne al
	# if $80.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# arg @f64 2
	# arg @f64 1
	# $86.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 20 0
	movsd xmm0, QWORD PTR [rip + .Lfloat18]
	movsd xmm1, QWORD PTR [rip + .Lfloat19]
	call "arkoi_values_f64"
	# $88.0 @bool = neq @s32 $86.0, 44
	.loc 1 20 0
	cmp eax, 44
	setne al
	# if $88.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# arg @f64 0
	# arg @f64 -0
	# $94.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 22 0
	movsd xmm0, QWORD PTR [rip + .Lfloat20]
	movsd xmm1, QWORD PTR [rip + .Lfloat21]
	call "arkoi_values_f64"
	# $96.0 @bool = neq @s32 $94.0, 26
	.loc 1 22 0
	cmp eax, 26
	setne al
	# if $96.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# arg @f64 0
	# $100.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 24 0
	movsd xmm0, QWORD PTR [rip + .Lfloat22]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $100.0
	# arg @f64 1
	# $104.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 24 0
	movsd xmm0, xmm8
	movsd xmm1, QWORD PTR [rip + .Lfloat23]
	call "arkoi_values_f64"
	# $106.0 @bool = neq @s32 $104.0, 32
	.loc 1 24 0
	cmp eax, 32
	setne al
	# if $106.0 then L35 else L36
	test al, al
	jnz .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# arg @f64 0
	# $111.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 26 0
	movsd xmm0, QWORD PTR [rip + .Lfloat24]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 1
	# arg @f64 $111.0
	# $114.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 26 0
	movsd xmm0, QWORD PTR [rip + .Lfloat25]
	movsd xmm1, xmm8
	call "arkoi_values_f64"
	# $116.0 @bool = neq @s32 $114.0, 32
	.loc 1 26 0
	cmp eax, 32
	setne al
	# if $116.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# arg @f64 0
	# $120.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 28 0
	movsd xmm0, QWORD PTR [rip + .Lfloat26]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 16], xmm0
	# arg @f64 0
	# $123.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 28 0
	movsd xmm0, QWORD PTR [rip + .Lfloat27]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $120.0
	# arg @f64 $123.0
	# $126.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 28 0
	movsd xmm0, QWORD PTR [rbp - 16]
	movsd xmm1, xmm8
	call "arkoi_values_f64"
	# $128.0 @bool = neq @s32 $126.0, 32
	.loc 1 28 0
	cmp eax, 32
	setne al
	# if $128.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# arg @f32 1
	# arg @f32 2
	# $134.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 30 0
	movss xmm0, DWORD PTR [rip + .Lfloat28]
	movss xmm1, DWORD PTR [rip + .Lfloat29]
	call "arkoi_branches_f32"
	# $136.0 @bool = neq @s32 $134.0, 35
	.loc 1 30 0
	cmp eax, 35
	setne al
	# if $136.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# arg @f32 2
	# arg @f32 2
	# $142.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 32 0
	movss xmm0, DWORD PTR [rip + .Lfloat30]
	movss xmm1, DWORD PTR [rip + .Lfloat31]
	call "arkoi_branches_f32"
	# $144.0 @bool = neq @s32 $142.0, 26
	.loc 1 32 0
	cmp eax, 26
	setne al
	# if $144.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# arg @f32 2
	# arg @f32 1
	# $150.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 34 0
	movss xmm0, DWORD PTR [rip + .Lfloat32]
	movss xmm1, DWORD PTR [rip + .Lfloat33]
	call "arkoi_branches_f32"
	# $152.0 @bool = neq @s32 $150.0, 44
	.loc 1 34 0
	cmp eax, 44
	setne al
	# if $152.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# arg @f32 0
	# arg @f32 -0
	# $158.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 36 0
	movss xmm0, DWORD PTR [rip + .Lfloat34]
	movss xmm1, DWORD PTR [rip + .Lfloat35]
	call "arkoi_branches_f32"
	# $160.0 @bool = neq @s32 $158.0, 26
	.loc 1 36 0
	cmp eax, 26
	setne al
	# if $160.0 then L53 else L54
	test al, al
	jnz .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# arg @f32 0
	# $164.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 38 0
	movss xmm0, DWORD PTR [rip + .Lfloat36]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $164.0
	# arg @f32 1
	# $168.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 38 0
	movss xmm0, xmm8
	movss xmm1, DWORD PTR [rip + .Lfloat37]
	call "arkoi_branches_f32"
	# $170.0 @bool = neq @s32 $168.0, 32
	.loc 1 38 0
	cmp eax, 32
	setne al
	# if $170.0 then L56 else L57
	test al, al
	jnz .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# arg @f32 0
	# $175.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 40 0
	movss xmm0, DWORD PTR [rip + .Lfloat38]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 1
	# arg @f32 $175.0
	# $178.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 40 0
	movss xmm0, DWORD PTR [rip + .Lfloat39]
	movss xmm1, xmm8
	call "arkoi_branches_f32"
	# $180.0 @bool = neq @s32 $178.0, 32
	.loc 1 40 0
	cmp eax, 32
	setne al
	# if $180.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# goto L61
	jmp .LL61
.LL61:
	# arg @f32 0
	# $184.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 42 0
	movss xmm0, DWORD PTR [rip + .Lfloat40]
	call "arkoi_nan_f32"
	movss DWORD PTR [rbp - 20], xmm0
	# arg @f32 0
	# $187.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 42 0
	movss xmm0, DWORD PTR [rip + .Lfloat41]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $184.0
	# arg @f32 $187.0
	# $190.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 42 0
	movss xmm0, DWORD PTR [rbp - 20]
	movss xmm1, xmm8
	call "arkoi_branches_f32"
	# $192.0 @bool = neq @s32 $190.0, 32
	.loc 1 42 0
	cmp eax, 32
	setne al
	# if $192.0 then L62 else L63
	test al, al
	jnz .LL62
	jmp .LL63
.LL63:
	# goto L64
	jmp .LL64
.LL64:
	# arg @f32 1
	# arg @f32 2
	# $198.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 44 0
	movss xmm0, DWORD PTR [rip + .Lfloat42]
	movss xmm1, DWORD PTR [rip + .Lfloat43]
	call "arkoi_values_f32"
	# $200.0 @bool = neq @s32 $198.0, 35
	.loc 1 44 0
	cmp eax, 35
	setne al
	# if $200.0 then L65 else L66
	test al, al
	jnz .LL65
	jmp .LL66
.LL66:
	# goto L67
	jmp .LL67
.LL67:
	# arg @f32 2
	# arg @f32 2
	# $206.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 46 0
	movss xmm0, DWORD PTR [rip + .Lfloat44]
	movss xmm1, DWORD PTR [rip + .Lfloat45]
	call "arkoi_values_f32"
	# $208.0 @bool = neq @s32 $206.0, 26
	.loc 1 46 0
	cmp eax, 26
	setne al
	# if $208.0 then L68 else L69
	test al, al
	jnz .LL68
	jmp .LL69
.LL69:
	# goto L70
	jmp .LL70
.LL70:
	# arg @f32 2
	# arg @f32 1
	# $214.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 48 0
	movss xmm0, DWORD PTR [rip + .Lfloat46]
	movss xmm1, DWORD PTR [rip + .Lfloat47]
	call "arkoi_values_f32"
	# $216.0 @bool = neq @s32 $214.0, 44
	.loc 1 48 0
	cmp eax, 44
	setne al
	# if $216.0 then L71 else L72
	test al, al
	jnz .LL71
	jmp .LL72
.LL72:
	# goto L73
	jmp .LL73
.LL73:
	# arg @f32 0
	# arg @f32 -0
	# $222.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 50 0
	movss xmm0, DWORD PTR [rip + .Lfloat48]
	movss xmm1, DWORD PTR [rip + .Lfloat49]
	call "arkoi_values_f32"
	# $224.0 @bool = neq @s32 $222.0, 26
	.loc 1 50 0
	cmp eax, 26
	setne al
	# if $224.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# goto L76
	jmp .LL76
.LL76:
	# arg @f32 0
	# $228.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 52 0
	movss xmm0, DWORD PTR [rip + .Lfloat50]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $228.0
	# arg @f32 1
	# $232.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 52 0
	movss xmm0, xmm8
	movss xmm1, DWORD PTR [rip + .Lfloat51]
	call "arkoi_values_f32"
	# $234.0 @bool = neq @s32 $232.0, 32
	.loc 1 52 0
	cmp eax, 32
	setne al
	# if $234.0 then L77 else L78
	test al, al
	jnz .LL77
	jmp .LL78
.LL78:
	# goto L79
	jmp .LL79
.LL79:
	# arg @f32 0
	# $239.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 54 0
	movss xmm0, DWORD PTR [rip + .Lfloat52]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 1
	# arg @f32 $239.0
	# $242.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 54 0
	movss xmm0, DWORD PTR [rip + .Lfloat53]
	movss xmm1, xmm8
	call "arkoi_values_f32"
	# $244.0 @bool = neq @s32 $242.0, 32
	.loc 1 54 0
	cmp eax, 32
	setne al
	# if $244.0 then L80 else L81
	test al, al
	jnz .LL80
	jmp .LL81
.LL81:
	# goto L82
	jmp .LL82
.LL82:
	# arg @f32 0
	# $248.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 56 0
	movss xmm0, DWORD PTR [rip + .Lfloat54]
	call "arkoi_nan_f32"
	movss DWORD PTR [rbp - 24], xmm0
	# arg @f32 0
	# $251.0 @f32 = call[arkoi] nan_f32, 1
	.loc 1 56 0
	movss xmm0, DWORD PTR [rip + .Lfloat55]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $248.0
	# arg @f32 $251.0
	# $254.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 56 0
	movss xmm0, DWORD PTR [rbp - 24]
	movss xmm1, xmm8
	call "arkoi_values_f32"
	# $256.0 @bool = neq @s32 $254.0, 32
	.loc 1 56 0
	cmp eax, 32
	setne al
	# if $256.0 then L83 else L84
	test al, al
	jnz .LL83
	jmp .LL84
.LL84:
	# goto L85
	jmp .LL85
.LL85:
	# arg @f64 0
	# $260.0 @f64 = call[arkoi] nan_f64, 1
	.loc 1 58 0
	movsd xmm0, QWORD PTR [rip + .Lfloat56]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $260.0
	# $262.0 @s32 = call[arkoi] loop_with_nan, 1
	.loc 1 58 0
	movsd xmm0, xmm8
	call "arkoi_loop_with_nan"
	# $264.0 @bool = neq @s32 $262.0, 0
	.loc 1 58 0
	cmp eax, 0
	setne al
	# if $264.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $01.0 @s32 = 0
	.loc 1 60 0
	mov eax, 0
	# $01.29 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.29
	leave
	ret
.LL86:
	# $01.1 @s32 = 29
	.loc 1 59 0
	mov eax, 29
	# $01.29 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL83:
	# $01.2 @s32 = 28
	.loc 1 57 0
	mov eax, 28
	# $01.29 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL80:
	# $01.3 @s32 = 27
	.loc 1 55 0
	mov eax, 27
	# $01.29 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL77:
	# $01.4 @s32 = 26
	.loc 1 53 0
	mov eax, 26
	# $01.29 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL74:
	# $01.5 @s32 = 25
	.loc 1 51 0
	mov eax, 25
	# $01.29 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL71:
	# $01.6 @s32 = 24
	.loc 1 49 0
	mov eax, 24
	# $01.29 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL68:
	# $01.7 @s32 = 23
	.loc 1 47 0
	mov eax, 23
	# $01.29 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL65:
	# $01.8 @s32 = 22
	.loc 1 45 0
	mov eax, 22
	# $01.29 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL62:
	# $01.9 @s32 = 21
	.loc 1 43 0
	mov eax, 21
	# $01.29 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL59:
	# $01.10 @s32 = 20
	.loc 1 41 0
	mov eax, 20
	# $01.29 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL56:
	# $01.11 @s32 = 19
	.loc 1 39 0
	mov eax, 19
	# $01.29 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL53:
	# $01.12 @s32 = 18
	.loc 1 37 0
	mov eax, 18
	# $01.29 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL50:
	# $01.13 @s32 = 17
	.loc 1 35 0
	mov eax, 17
	# $01.29 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL47:
	# $01.14 @s32 = 16
	.loc 1 33 0
	mov eax, 16
	# $01.29 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL44:
	# $01.15 @s32 = 15
	.loc 1 31 0
	mov eax, 15
	# $01.29 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL41:
	# $01.16 @s32 = 14
	.loc 1 29 0
	mov eax, 14
	# $01.29 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL38:
	# $01.17 @s32 = 13
	.loc 1 27 0
	mov eax, 13
	# $01.29 @s32 = $01.17
	# goto L1
	jmp .LL1
.LL35:
	# $01.18 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.29 @s32 = $01.18
	# goto L1
	jmp .LL1
.LL32:
	# $01.19 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.29 @s32 = $01.19
	# goto L1
	jmp .LL1
.LL29:
	# $01.20 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.29 @s32 = $01.20
	# goto L1
	jmp .LL1
.LL26:
	# $01.21 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.29 @s32 = $01.21
	# goto L1
	jmp .LL1
.LL23:
	# $01.22 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.29 @s32 = $01.22
	# goto L1
	jmp .LL1
.LL20:
	# $01.23 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.29 @s32 = $01.23
	# goto L1
	jmp .LL1
.LL17:
	# $01.24 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.29 @s32 = $01.24
	# goto L1
	jmp .LL1
.LL14:
	# $01.25 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.29 @s32 = $01.25
	# goto L1
	jmp .LL1
.LL11:
	# $01.26 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.29 @s32 = $01.26
	# goto L1
	jmp .LL1
.LL8:
	# $01.27 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.29 @s32 = $01.27
	# goto L1
	jmp .LL1
.LL5:
	# $01.28 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.29 @s32 = $01.28
	# goto L1
	jmp .LL1
.LL2:
	# $01.30 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.29 @s32 = $01.30
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_nan_f64"
.type "arkoi_nan_f64", @function
"arkoi_nan_f64":
	# $02.0 @f64 = $zero.0
	movsd xmm8, xmm0
	# $05.0 @f64 = div @f64 $02.0, $02.0
	.loc 1 63 0
	divsd xmm8, xmm8
	# ret $05.0
	movsd xmm0, xmm8
	ret
.size "arkoi_nan_f64", .-"arkoi_nan_f64"

.global "arkoi_branches_f64"
.type "arkoi_branches_f64", @function
"arkoi_branches_f64":
	# $02.0 @f64 = $a.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm1
	# $04.0 @s32 = 0
	.loc 1 66 0
	mov ecx, 0
	# $08.0 @bool = lth @f64 $02.0, $03.0
	.loc 1 67 0
	ucomisd xmm9, xmm8
	seta al
	# if $08.0 then L93 else L94
	test al, al
	jnz .LL93
	jmp .LL94
.LL94:
	# $04.1 @s32 = $04.0
	# goto L95
	jmp .LL95
.LL95:
	# $15.0 @bool = loe @f64 $02.0, $03.0
	.loc 1 69 0
	ucomisd xmm9, xmm8
	setae al
	# if $15.0 then L98 else L99
	test al, al
	jnz .LL98
	jmp .LL99
.LL99:
	# $04.2 @s32 = $04.1
	# goto L100
	jmp .LL100
.LL100:
	# $22.0 @bool = gth @f64 $02.0, $03.0
	.loc 1 71 0
	ucomisd xmm8, xmm9
	seta al
	# if $22.0 then L103 else L104
	test al, al
	jnz .LL103
	jmp .LL104
.LL104:
	# $04.3 @s32 = $04.2
	mov eax, ecx
	# goto L105
	jmp .LL105
.LL105:
	# $29.0 @bool = goe @f64 $02.0, $03.0
	.loc 1 73 0
	ucomisd xmm8, xmm9
	setae cl
	# if $29.0 then L108 else L109
	test cl, cl
	jnz .LL108
	jmp .LL109
.LL109:
	# $04.4 @s32 = $04.3
	mov ecx, eax
	# goto L110
	jmp .LL110
.LL110:
	# $36.0 @bool = equ @f64 $02.0, $03.0
	.loc 1 75 0
	ucomisd xmm8, xmm9
	sete al
	setnp r10b
	and al, r10b
	# if $36.0 then L113 else L114
	test al, al
	jnz .LL113
	jmp .LL114
.LL114:
	# $04.5 @s32 = $04.4
	# goto L115
	jmp .LL115
.LL115:
	# $43.0 @bool = neq @f64 $02.0, $03.0
	.loc 1 77 0
	ucomisd xmm8, xmm9
	setne al
	setp r10b
	or al, r10b
	# if $43.0 then L118 else L119
	test al, al
	jnz .LL118
	jmp .LL119
.LL119:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L120
	jmp .LL120
.LL120:
	# ret $04.6
	ret
.LL118:
	# $46.0 @s32 = add @s32 $04.5, 32
	.loc 1 78 0
	add ecx, 32
	# $47.0 @bool = status overflow $46.0
	seto al
	# if $47.0 then L121 else L122
	test al, al
	jnz .LL121
	jmp .LL122
.LL122:
	# $04.7 @s32 = $46.0
	.loc 1 78 0
	mov eax, ecx
	# $04.6 @s32 = $04.7
	# goto L120
	jmp .LL120
.LL121:
	# stop "The sum doesn't fit into @s32"
	.loc 1 78 0
	lea rsi, QWORD PTR [rip + .Ltext57]
	mov rdx, 85
	jmp .Lstop
.LL113:
	# $39.0 @s32 = add @s32 $04.4, 16
	.loc 1 76 0
	add ecx, 16
	# $40.0 @bool = status overflow $39.0
	seto al
	# if $40.0 then L116 else L117
	test al, al
	jnz .LL116
	jmp .LL117
.LL117:
	# $04.8 @s32 = $39.0
	.loc 1 76 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L115
	jmp .LL115
.LL116:
	# stop "The sum doesn't fit into @s32"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext58]
	mov rdx, 85
	jmp .Lstop
.LL108:
	# $32.0 @s32 = add @s32 $04.3, 8
	.loc 1 74 0
	add eax, 8
	# $33.0 @bool = status overflow $32.0
	seto cl
	# if $33.0 then L111 else L112
	test cl, cl
	jnz .LL111
	jmp .LL112
.LL112:
	# $04.9 @s32 = $32.0
	.loc 1 74 0
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L110
	jmp .LL110
.LL111:
	# stop "The sum doesn't fit into @s32"
	.loc 1 74 0
	lea rsi, QWORD PTR [rip + .Ltext59]
	mov rdx, 85
	jmp .Lstop
.LL103:
	# $25.0 @s32 = add @s32 $04.2, 4
	.loc 1 72 0
	add ecx, 4
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L106 else L107
	test al, al
	jnz .LL106
	jmp .LL107
.LL107:
	# $04.10 @s32 = $25.0
	.loc 1 72 0
	mov eax, ecx
	# $04.3 @s32 = $04.10
	# goto L105
	jmp .LL105
.LL106:
	# stop "The sum doesn't fit into @s32"
	.loc 1 72 0
	lea rsi, QWORD PTR [rip + .Ltext60]
	mov rdx, 85
	jmp .Lstop
.LL98:
	# $18.0 @s32 = add @s32 $04.1, 2
	.loc 1 70 0
	add ecx, 2
	# $19.0 @bool = status overflow $18.0
	seto al
	# if $19.0 then L101 else L102
	test al, al
	jnz .LL101
	jmp .LL102
.LL102:
	# $04.11 @s32 = $18.0
	.loc 1 70 0
	mov eax, ecx
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L100
	jmp .LL100
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext61]
	mov rdx, 85
	jmp .Lstop
.LL93:
	# $11.0 @s32 = add @s32 0, 1
	.loc 1 68 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L96 else L97
	test al, al
	jnz .LL96
	jmp .LL97
.LL97:
	# $04.12 @s32 = $11.0
	.loc 1 68 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L95
	jmp .LL95
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext62]
	mov rdx, 85
	jmp .Lstop
.size "arkoi_branches_f64", .-"arkoi_branches_f64"

.global "arkoi_values_f64"
.type "arkoi_values_f64", @function
"arkoi_values_f64":
	enter 8, 0
	push rbx
	push r12
	push r13
	push r14
	push r15
	# $02.0 @f64 = $a.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm1
	# $07.0 @bool = lth @f64 $02.0, $03.0
	.loc 1 82 0
	ucomisd xmm9, xmm8
	seta sil
	# $11.0 @bool = loe @f64 $02.0, $03.0
	.loc 1 83 0
	ucomisd xmm9, xmm8
	setae dl
	# $15.0 @bool = gth @f64 $02.0, $03.0
	.loc 1 84 0
	ucomisd xmm8, xmm9
	seta cl
	# $19.0 @bool = goe @f64 $02.0, $03.0
	.loc 1 85 0
	ucomisd xmm8, xmm9
	setae al
	# $23.0 @bool = equ @f64 $02.0, $03.0
	.loc 1 86 0
	ucomisd xmm8, xmm9
	sete r8b
	setnp r10b
	and r8b, r10b
	# $27.0 @bool = neq @f64 $02.0, $03.0
	.loc 1 87 0
	ucomisd xmm8, xmm9
	setne r9b
	setp r10b
	or r9b, r10b
	# $31.0 @bool = lth @f64 $02.0, $03.0
	.loc 1 88 0
	ucomisd xmm9, xmm8
	seta bl
	# $35.0 @bool = loe @f64 $02.0, $03.0
	.loc 1 89 0
	ucomisd xmm9, xmm8
	setae r13b
	# $39.0 @bool = gth @f64 $02.0, $03.0
	.loc 1 90 0
	ucomisd xmm8, xmm9
	seta r14b
	# $43.0 @bool = goe @f64 $02.0, $03.0
	.loc 1 91 0
	ucomisd xmm8, xmm9
	setae r15b
	# $47.0 @bool = equ @f64 $02.0, $03.0
	.loc 1 92 0
	ucomisd xmm8, xmm9
	sete BYTE PTR [rbp - 1]
	setnp r10b
	and BYTE PTR [rbp - 1], r10b
	# $51.0 @bool = neq @f64 $02.0, $03.0
	.loc 1 93 0
	ucomisd xmm8, xmm9
	setne BYTE PTR [rbp - 2]
	setp r10b
	or BYTE PTR [rbp - 2], r10b
	# arg @bool $07.0
	# arg @bool $11.0
	# arg @bool $15.0
	# arg @bool $19.0
	# arg @bool $23.0
	# arg @bool $27.0
	# $65.0 @s32 = call[arkoi] combine, 6
	.loc 1 94 0
	mov dil, sil
	mov sil, dl
	mov dl, cl
	mov cl, al
	call "arkoi_combine"
	mov r12d, eax
	# arg @bool $31.0
	# arg @bool $35.0
	# arg @bool $39.0
	# arg @bool $43.0
	# arg @bool $47.0
	# arg @bool $51.0
	# $79.0 @s32 = call[arkoi] combine, 6
	.loc 1 95 0
	mov dil, bl
	mov sil, r13b
	mov dl, r14b
	mov cl, r15b
	mov r8b, BYTE PTR [rbp - 1]
	mov r9b, BYTE PTR [rbp - 2]
	call "arkoi_combine"
	# $82.0 @bool = neq @s32 $65.0, $79.0
	.loc 1 96 0
	cmp r12d, eax
	setne al
	# if $82.0 then L125 else L126
	test al, al
	jnz .LL125
	jmp .LL126
.LL126:
	# $01.1 @s32 = $65.0
	mov eax, r12d
	# goto L124
	.loc 1 98 0
	jmp .LL124
.LL124:
	# ret $01.1
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL125:
	# $01.2 @s32 = 0
	.loc 1 97 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L124
	jmp .LL124
.size "arkoi_values_f64", .-"arkoi_values_f64"

.global "arkoi_nan_f32"
.type "arkoi_nan_f32", @function
"arkoi_nan_f32":
	# $02.0 @f32 = $zero.0
	movss xmm8, xmm0
	# $05.0 @f32 = div @f32 $02.0, $02.0
	.loc 1 101 0
	divss xmm8, xmm8
	# ret $05.0
	movss xmm0, xmm8
	ret
.size "arkoi_nan_f32", .-"arkoi_nan_f32"

.global "arkoi_branches_f32"
.type "arkoi_branches_f32", @function
"arkoi_branches_f32":
	# $02.0 @f32 = $a.0
	movss xmm8, xmm0
	# $03.0 @f32 = $b.0
	movss xmm9, xmm1
	# $04.0 @s32 = 0
	.loc 1 104 0
	mov ecx, 0
	# $08.0 @bool = lth @f32 $02.0, $03.0
	.loc 1 105 0
	ucomiss xmm9, xmm8
	seta al
	# if $08.0 then L132 else L133
	test al, al
	jnz .LL132
	jmp .LL133
.LL133:
	# $04.1 @s32 = $04.0
	# goto L134
	jmp .LL134
.LL134:
	# $15.0 @bool = loe @f32 $02.0, $03.0
	.loc 1 107 0
	ucomiss xmm9, xmm8
	setae al
	# if $15.0 then L137 else L138
	test al, al
	jnz .LL137
	jmp .LL138
.LL138:
	# $04.2 @s32 = $04.1
	# goto L139
	jmp .LL139
.LL139:
	# $22.0 @bool = gth @f32 $02.0, $03.0
	.loc 1 109 0
	ucomiss xmm8, xmm9
	seta al
	# if $22.0 then L142 else L143
	test al, al
	jnz .LL142
	jmp .LL143
.LL143:
	# $04.3 @s32 = $04.2
	mov eax, ecx
	# goto L144
	jmp .LL144
.LL144:
	# $29.0 @bool = goe @f32 $02.0, $03.0
	.loc 1 111 0
	ucomiss xmm8, xmm9
	setae cl
	# if $29.0 then L147 else L148
	test cl, cl
	jnz .LL147
	jmp .LL148
.LL148:
	# $04.4 @s32 = $04.3
	mov ecx, eax
	# goto L149
	jmp .LL149
.LL149:
	# $36.0 @bool = equ @f32 $02.0, $03.0
	.loc 1 113 0
	ucomiss xmm8, xmm9
	sete al
	setnp r10b
	and al, r10b
	# if $36.0 then L152 else L153
	test al, al
	jnz .LL152
	jmp .LL153
.LL153:
	# $04.5 @s32 = $04.4
	# goto L154
	jmp .LL154
.LL154:
	# $43.0 @bool = neq @f32 $02.0, $03.0
	.loc 1 115 0
	ucomiss xmm8, xmm9
	setne al
	setp r10b
	or al, r10b
	# if $43.0 then L157 else L158
	test al, al
	jnz .LL157
	jmp .LL158
.LL158:
	# $04.6 @s32 = $04.5
	mov eax, ecx
	# goto L159
	jmp .LL159
.LL159:
	# ret $04.6
	ret
.LL157:
	# $46.0 @s32 = add @s32 $04.5, 32
	.loc 1 116 0
	add ecx, 32
	# $47.0 @bool = status overflow $46.0
	seto al
	# if $47.0 then L160 else L161
	test al, al
	jnz .LL160
	jmp .LL161
.LL161:
	# $04.7 @s32 = $46.0
	.loc 1 116 0
	mov eax, ecx
	# $04.6 @s32 = $04.7
	# goto L159
	jmp .LL159
.LL160:
	# stop "The sum doesn't fit into @s32"
	.loc 1 116 0
	lea rsi, QWORD PTR [rip + .Ltext63]
	mov rdx, 86
	jmp .Lstop
.LL152:
	# $39.0 @s32 = add @s32 $04.4, 16
	.loc 1 114 0
	add ecx, 16
	# $40.0 @bool = status overflow $39.0
	seto al
	# if $40.0 then L155 else L156
	test al, al
	jnz .LL155
	jmp .LL156
.LL156:
	# $04.8 @s32 = $39.0
	.loc 1 114 0
	mov eax, ecx
	# $04.5 @s32 = $04.8
	mov ecx, eax
	# goto L154
	jmp .LL154
.LL155:
	# stop "The sum doesn't fit into @s32"
	.loc 1 114 0
	lea rsi, QWORD PTR [rip + .Ltext64]
	mov rdx, 86
	jmp .Lstop
.LL147:
	# $32.0 @s32 = add @s32 $04.3, 8
	.loc 1 112 0
	add eax, 8
	# $33.0 @bool = status overflow $32.0
	seto cl
	# if $33.0 then L150 else L151
	test cl, cl
	jnz .LL150
	jmp .LL151
.LL151:
	# $04.9 @s32 = $32.0
	.loc 1 112 0
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L149
	jmp .LL149
.LL150:
	# stop "The sum doesn't fit into @s32"
	.loc 1 112 0
	lea rsi, QWORD PTR [rip + .Ltext65]
	mov rdx, 86
	jmp .Lstop
.LL142:
	# $25.0 @s32 = add @s32 $04.2, 4
	.loc 1 110 0
	add ecx, 4
	# $26.0 @bool = status overflow $25.0
	seto al
	# if $26.0 then L145 else L146
	test al, al
	jnz .LL145
	jmp .LL146
.LL146:
	# $04.10 @s32 = $25.0
	.loc 1 110 0
	mov eax, ecx
	# $04.3 @s32 = $04.10
	# goto L144
	jmp .LL144
.LL145:
	# stop "The sum doesn't fit into @s32"
	.loc 1 110 0
	lea rsi, QWORD PTR [rip + .Ltext66]
	mov rdx, 86
	jmp .Lstop
.LL137:
	# $18.0 @s32 = add @s32 $04.1, 2
	.loc 1 108 0
	add ecx, 2
	# $19.0 @bool = status overflow $18.0
	seto al
	# if $19.0 then L140 else L141
	test al, al
	jnz .LL140
	jmp .LL141
.LL141:
	# $04.11 @s32 = $18.0
	.loc 1 108 0
	mov eax, ecx
	# $04.2 @s32 = $04.11
	mov ecx, eax
	# goto L139
	jmp .LL139
.LL140:
	# stop "The sum doesn't fit into @s32"
	.loc 1 108 0
	lea rsi, QWORD PTR [rip + .Ltext67]
	mov rdx, 86
	jmp .Lstop
.LL132:
	# $11.0 @s32 = add @s32 0, 1
	.loc 1 106 0
	mov r10d, 0
	add r10d, 1
	mov ecx, r10d
	# $12.0 @bool = status overflow $11.0
	seto al
	# if $12.0 then L135 else L136
	test al, al
	jnz .LL135
	jmp .LL136
.LL136:
	# $04.12 @s32 = $11.0
	.loc 1 106 0
	mov eax, ecx
	# $04.1 @s32 = $04.12
	mov ecx, eax
	# goto L134
	jmp .LL134
.LL135:
	# stop "The sum doesn't fit into @s32"
	.loc 1 106 0
	lea rsi, QWORD PTR [rip + .Ltext68]
	mov rdx, 86
	jmp .Lstop
.size "arkoi_branches_f32", .-"arkoi_branches_f32"

.global "arkoi_values_f32"
.type "arkoi_values_f32", @function
"arkoi_values_f32":
	enter 8, 0
	push rbx
	push r12
	push r13
	push r14
	push r15
	# $02.0 @f32 = $a.0
	movss xmm8, xmm0
	# $03.0 @f32 = $b.0
	movss xmm9, xmm1
	# $07.0 @bool = lth @f32 $02.0, $03.0
	.loc 1 120 0
	ucomiss xmm9, xmm8
	seta sil
	# $11.0 @bool = loe @f32 $02.0, $03.0
	.loc 1 121 0
	ucomiss xmm9, xmm8
	setae dl
	# $15.0 @bool = gth @f32 $02.0, $03.0
	.loc 1 122 0
	ucomiss xmm8, xmm9
	seta cl
	# $19.0 @bool = goe @f32 $02.0, $03.0
	.loc 1 123 0
	ucomiss xmm8, xmm9
	setae al
	# $23.0 @bool = equ @f32 $02.0, $03.0
	.loc 1 124 0
	ucomiss xmm8, xmm9
	sete r8b
	setnp r10b
	and r8b, r10b
	# $27.0 @bool = neq @f32 $02.0, $03.0
	.loc 1 125 0
	ucomiss xmm8, xmm9
	setne r9b
	setp r10b
	or r9b, r10b
	# $31.0 @bool = lth @f32 $02.0, $03.0
	.loc 1 126 0
	ucomiss xmm9, xmm8
	seta bl
	# $35.0 @bool = loe @f32 $02.0, $03.0
	.loc 1 127 0
	ucomiss xmm9, xmm8
	setae r13b
	# $39.0 @bool = gth @f32 $02.0, $03.0
	.loc 1 128 0
	ucomiss xmm8, xmm9
	seta r14b
	# $43.0 @bool = goe @f32 $02.0, $03.0
	.loc 1 129 0
	ucomiss xmm8, xmm9
	setae r15b
	# $47.0 @bool = equ @f32 $02.0, $03.0
	.loc 1 130 0
	ucomiss xmm8, xmm9
	sete BYTE PTR [rbp - 1]
	setnp r10b
	and BYTE PTR [rbp - 1], r10b
	# $51.0 @bool = neq @f32 $02.0, $03.0
	.loc 1 131 0
	ucomiss xmm8, xmm9
	setne BYTE PTR [rbp - 2]
	setp r10b
	or BYTE PTR [rbp - 2], r10b
	# arg @bool $07.0
	# arg @bool $11.0
	# arg @bool $15.0
	# arg @bool $19.0
	# arg @bool $23.0
	# arg @bool $27.0
	# $65.0 @s32 = call[arkoi] combine, 6
	.loc 1 132 0
	mov dil, sil
	mov sil, dl
	mov dl, cl
	mov cl, al
	call "arkoi_combine"
	mov r12d, eax
	# arg @bool $31.0
	# arg @bool $35.0
	# arg @bool $39.0
	# arg @bool $43.0
	# arg @bool $47.0
	# arg @bool $51.0
	# $79.0 @s32 = call[arkoi] combine, 6
	.loc 1 133 0
	mov dil, bl
	mov sil, r13b
	mov dl, r14b
	mov cl, r15b
	mov r8b, BYTE PTR [rbp - 1]
	mov r9b, BYTE PTR [rbp - 2]
	call "arkoi_combine"
	# $82.0 @bool = neq @s32 $65.0, $79.0
	.loc 1 134 0
	cmp r12d, eax
	setne al
	# if $82.0 then L164 else L165
	test al, al
	jnz .LL164
	jmp .LL165
.LL165:
	# $01.1 @s32 = $65.0
	mov eax, r12d
	# goto L163
	.loc 1 136 0
	jmp .LL163
.LL163:
	# ret $01.1
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL164:
	# $01.2 @s32 = 0
	.loc 1 135 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L163
	jmp .LL163
.size "arkoi_values_f32", .-"arkoi_values_f32"

.global "arkoi_combine"
.type "arkoi_combine", @function
"arkoi_combine":
	# $02.0 @bool = $less.0
	mov al, dil
	# $03.0 @bool = $less_equal.0
	# $04.0 @bool = $greater.0
	# $05.0 @bool = $greater_equal.0
	mov dil, cl
	# $06.0 @bool = $equal.0
	mov cl, r8b
	# $07.0 @bool = $not_equal.0
	mov r8b, r9b
	# $08.0 @s32 = 0
	.loc 1 139 0
	mov r9d, 0
	# if $02.0 then L169 else L170
	.loc 1 140 0
	test al, al
	jnz .LL169
	jmp .LL170
.LL170:
	# $08.1 @s32 = $08.0
	mov eax, r9d
	# goto L171
	jmp .LL171
.LL171:
	# if $03.0 then L174 else L175
	.loc 1 142 0
	test sil, sil
	jnz .LL174
	jmp .LL175
.LL175:
	# $08.2 @s32 = $08.1
	# goto L176
	jmp .LL176
.LL176:
	# if $04.0 then L179 else L180
	.loc 1 144 0
	test dl, dl
	jnz .LL179
	jmp .LL180
.LL180:
	# $08.3 @s32 = $08.2
	# goto L181
	jmp .LL181
.LL181:
	# if $05.0 then L184 else L185
	.loc 1 146 0
	test dil, dil
	jnz .LL184
	jmp .LL185
.LL185:
	# $08.4 @s32 = $08.3
	# goto L186
	jmp .LL186
.LL186:
	# if $06.0 then L189 else L190
	.loc 1 148 0
	test cl, cl
	jnz .LL189
	jmp .LL190
.LL190:
	# $08.5 @s32 = $08.4
	# goto L191
	jmp .LL191
.LL191:
	# if $07.0 then L194 else L195
	.loc 1 150 0
	test r8b, r8b
	jnz .LL194
	jmp .LL195
.LL195:
	# $08.6 @s32 = $08.5
	# goto L196
	jmp .LL196
.LL196:
	# ret $08.6
	ret
.LL194:
	# $38.0 @s32 = add @s32 $08.5, 32
	.loc 1 151 0
	mov r10d, eax
	add r10d, 32
	mov ecx, r10d
	# $39.0 @bool = status overflow $38.0
	seto al
	# if $39.0 then L197 else L198
	test al, al
	jnz .LL197
	jmp .LL198
.LL198:
	# $08.7 @s32 = $38.0
	.loc 1 151 0
	mov eax, ecx
	# $08.6 @s32 = $08.7
	# goto L196
	jmp .LL196
.LL197:
	# stop "The sum doesn't fit into @s32"
	.loc 1 151 0
	lea rsi, QWORD PTR [rip + .Ltext69]
	mov rdx, 86
	jmp .Lstop
.LL189:
	# $33.0 @s32 = add @s32 $08.4, 16
	.loc 1 149 0
	add eax, 16
	# $34.0 @bool = status overflow $33.0
	seto cl
	# if $34.0 then L192 else L193
	test cl, cl
	jnz .LL192
	jmp .LL193
.LL193:
	# $08.8 @s32 = $33.0
	.loc 1 149 0
	# $08.5 @s32 = $08.8
	# goto L191
	jmp .LL191
.LL192:
	# stop "The sum doesn't fit into @s32"
	.loc 1 149 0
	lea rsi, QWORD PTR [rip + .Ltext70]
	mov rdx, 86
	jmp .Lstop
.LL184:
	# $28.0 @s32 = add @s32 $08.3, 8
	.loc 1 147 0
	mov r10d, eax
	add r10d, 8
	mov edx, r10d
	# $29.0 @bool = status overflow $28.0
	seto al
	# if $29.0 then L187 else L188
	test al, al
	jnz .LL187
	jmp .LL188
.LL188:
	# $08.9 @s32 = $28.0
	.loc 1 147 0
	mov eax, edx
	# $08.4 @s32 = $08.9
	# goto L186
	jmp .LL186
.LL187:
	# stop "The sum doesn't fit into @s32"
	.loc 1 147 0
	lea rsi, QWORD PTR [rip + .Ltext71]
	mov rdx, 86
	jmp .Lstop
.LL179:
	# $23.0 @s32 = add @s32 $08.2, 4
	.loc 1 145 0
	mov r10d, eax
	add r10d, 4
	mov edx, r10d
	# $24.0 @bool = status overflow $23.0
	seto al
	# if $24.0 then L182 else L183
	test al, al
	jnz .LL182
	jmp .LL183
.LL183:
	# $08.10 @s32 = $23.0
	.loc 1 145 0
	mov eax, edx
	# $08.3 @s32 = $08.10
	# goto L181
	jmp .LL181
.LL182:
	# stop "The sum doesn't fit into @s32"
	.loc 1 145 0
	lea rsi, QWORD PTR [rip + .Ltext72]
	mov rdx, 86
	jmp .Lstop
.LL174:
	# $18.0 @s32 = add @s32 $08.1, 2
	.loc 1 143 0
	mov r10d, eax
	add r10d, 2
	mov esi, r10d
	# $19.0 @bool = status overflow $18.0
	seto al
	# if $19.0 then L177 else L178
	test al, al
	jnz .LL177
	jmp .LL178
.LL178:
	# $08.11 @s32 = $18.0
	.loc 1 143 0
	mov eax, esi
	# $08.2 @s32 = $08.11
	# goto L176
	jmp .LL176
.LL177:
	# stop "The sum doesn't fit into @s32"
	.loc 1 143 0
	lea rsi, QWORD PTR [rip + .Ltext73]
	mov rdx, 86
	jmp .Lstop
.LL169:
	# $13.0 @s32 = add @s32 0, 1
	.loc 1 141 0
	mov r10d, 0
	add r10d, 1
	mov eax, r10d
	# $14.0 @bool = status overflow $13.0
	seto r9b
	# if $14.0 then L172 else L173
	test r9b, r9b
	jnz .LL172
	jmp .LL173
.LL173:
	# $08.12 @s32 = $13.0
	.loc 1 141 0
	# $08.1 @s32 = $08.12
	# goto L171
	jmp .LL171
.LL172:
	# stop "The sum doesn't fit into @s32"
	.loc 1 141 0
	lea rsi, QWORD PTR [rip + .Ltext74]
	mov rdx, 86
	jmp .Lstop
.size "arkoi_combine", .-"arkoi_combine"

.global "arkoi_loop_with_nan"
.type "arkoi_loop_with_nan", @function
"arkoi_loop_with_nan":
	# $02.0 @f64 = $value.0
	movsd xmm8, xmm0
	# $03.0 @s32 = 0
	.loc 1 155 0
	mov eax, 0
	# $03.1 @s32 = $03.0
	mov ecx, eax
	# $02.1 @f64 = $02.0
	# goto L201
	jmp .LL201
.LL201:
	# $07.0 @bool = lth @f64 $02.1, 10
	.loc 1 156 0
	movsd xmm10, QWORD PTR [rip + .Lfloat75]
	ucomisd xmm10, xmm8
	seta al
	# if $07.0 then L202 else L203
	test al, al
	jnz .LL202
	jmp .LL203
.LL203:
	# $01.0 @s32 = $03.1
	.loc 1 161 0
	mov eax, ecx
	# $01.1 @s32 = $01.0
	# goto L200
	jmp .LL200
.LL200:
	# ret $01.1
	ret
.LL202:
	# $10.0 @s32 = add @s32 $03.1, 1
	.loc 1 157 0
	add ecx, 1
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L204 else L205
	test al, al
	jnz .LL204
	jmp .LL205
.LL205:
	# $03.2 @s32 = $10.0
	.loc 1 157 0
	mov edx, ecx
	# $14.0 @f64 = add @f64 $02.1, 1
	.loc 1 158 0
	addsd xmm8, QWORD PTR [rip + .Lfloat76]
	# $02.2 @f64 = $14.0
	# $17.0 @bool = equ @s32 $10.0, 3
	.loc 1 159 0
	cmp ecx, 3
	sete al
	# if $17.0 then L206 else L207
	test al, al
	jnz .LL206
	jmp .LL207
.LL207:
	# $03.1 @s32 = $03.2
	mov ecx, edx
	# $02.1 @f64 = $02.2
	# goto L201
	jmp .LL201
.LL206:
	# $01.2 @s32 = $10.0
	.loc 1 160 0
	mov eax, ecx
	# $01.1 @s32 = $01.2
	# goto L200
	jmp .LL200
.LL204:
	# stop "The sum doesn't fit into @s32"
	.loc 1 157 0
	lea rsi, QWORD PTR [rip + .Ltext77]
	mov rdx, 86
	jmp .Lstop
.size "arkoi_loop_with_nan", .-"arkoi_loop_with_nan"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	1
	.Lfloat1: .double	2
	.Lfloat2: .double	2
	.Lfloat3: .double	2
	.Lfloat4: .double	2
	.Lfloat5: .double	1
	.Lfloat6: .double	0
	.Lfloat7: .double	-0
	.Lfloat8: .double	0
	.Lfloat9: .double	1
	.Lfloat10: .double	0
	.Lfloat11: .double	1
	.Lfloat12: .double	0
	.Lfloat13: .double	0
	.Lfloat14: .double	1
	.Lfloat15: .double	2
	.Lfloat16: .double	2
	.Lfloat17: .double	2
	.Lfloat18: .double	2
	.Lfloat19: .double	1
	.Lfloat20: .double	0
	.Lfloat21: .double	-0
	.Lfloat22: .double	0
	.Lfloat23: .double	1
	.Lfloat24: .double	0
	.Lfloat25: .double	1
	.Lfloat26: .double	0
	.Lfloat27: .double	0
	.Lfloat28: .float	1
	.Lfloat29: .float	2
	.Lfloat30: .float	2
	.Lfloat31: .float	2
	.Lfloat32: .float	2
	.Lfloat33: .float	1
	.Lfloat34: .float	0
	.Lfloat35: .float	-0
	.Lfloat36: .float	0
	.Lfloat37: .float	1
	.Lfloat38: .float	0
	.Lfloat39: .float	1
	.Lfloat40: .float	0
	.Lfloat41: .float	0
	.Lfloat42: .float	1
	.Lfloat43: .float	2
	.Lfloat44: .float	2
	.Lfloat45: .float	2
	.Lfloat46: .float	2
	.Lfloat47: .float	1
	.Lfloat48: .float	0
	.Lfloat49: .float	-0
	.Lfloat50: .float	0
	.Lfloat51: .float	1
	.Lfloat52: .float	0
	.Lfloat53: .float	1
	.Lfloat54: .float	0
	.Lfloat55: .float	0
	.Lfloat56: .double	0
	.Lfloat75: .double	10
	.Lfloat76: .double	1
.section .rodata
	.Ltext57: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:78:16: The sum doesn't fit into @s32\012"
	.Ltext58: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:76:16: The sum doesn't fit into @s32\012"
	.Ltext59: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:74:16: The sum doesn't fit into @s32\012"
	.Ltext60: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:72:16: The sum doesn't fit into @s32\012"
	.Ltext61: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:70:16: The sum doesn't fit into @s32\012"
	.Ltext62: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:68:16: The sum doesn't fit into @s32\012"
	.Ltext63: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:116:16: The sum doesn't fit into @s32\012"
	.Ltext64: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:114:16: The sum doesn't fit into @s32\012"
	.Ltext65: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:112:16: The sum doesn't fit into @s32\012"
	.Ltext66: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:110:16: The sum doesn't fit into @s32\012"
	.Ltext67: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:108:16: The sum doesn't fit into @s32\012"
	.Ltext68: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:106:16: The sum doesn't fit into @s32\012"
	.Ltext69: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:151:16: The sum doesn't fit into @s32\012"
	.Ltext70: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:149:16: The sum doesn't fit into @s32\012"
	.Ltext71: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:147:16: The sum doesn't fit into @s32\012"
	.Ltext72: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:145:16: The sum doesn't fit into @s32\012"
	.Ltext73: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:143:16: The sum doesn't fit into @s32\012"
	.Ltext74: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:141:16: The sum doesn't fit into @s32\012"
	.Ltext77: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:157:17: The sum doesn't fit into @s32\012"
