.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/nan_comparisons.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 32, 0
	# $02.0 @f64 = 1
	.loc 1 2 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $03.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# arg @f64 1
	# arg @f64 2
	# $06.0 @s32 = call[arkoi] branches_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat2]
	movsd xmm1, QWORD PTR [rip + .Lfloat3]
	call "arkoi_branches_f64"
	mov ecx, eax
	# $07.0 @s32 = 35
	.loc 1 2 0
	mov eax, 35
	# $08.0 @bool = neq @s32 $06.0, 35
	cmp ecx, 35
	setne al
	# if $08.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @f64 = 2
	.loc 1 4 0
	movsd xmm8, QWORD PTR [rip + .Lfloat4]
	# $11.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat5]
	# arg @f64 2
	# arg @f64 2
	# $14.0 @s32 = call[arkoi] branches_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat6]
	movsd xmm1, QWORD PTR [rip + .Lfloat7]
	call "arkoi_branches_f64"
	# $15.0 @s32 = 26
	.loc 1 4 0
	mov ecx, 26
	# $16.0 @bool = neq @s32 $14.0, 26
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
	# $18.0 @f64 = 2
	.loc 1 6 0
	movsd xmm8, QWORD PTR [rip + .Lfloat8]
	# $19.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat9]
	# arg @f64 2
	# arg @f64 1
	# $22.0 @s32 = call[arkoi] branches_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat10]
	movsd xmm1, QWORD PTR [rip + .Lfloat11]
	call "arkoi_branches_f64"
	mov ecx, eax
	# $23.0 @s32 = 44
	.loc 1 6 0
	mov eax, 44
	# $24.0 @bool = neq @s32 $22.0, 44
	cmp ecx, 44
	setne al
	# if $24.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $26.0 @f64 = 0
	.loc 1 8 0
	movsd xmm8, QWORD PTR [rip + .Lfloat12]
	# $27.0 @f64 = -0
	movsd xmm8, QWORD PTR [rip + .Lfloat13]
	# arg @f64 0
	# arg @f64 -0
	# $30.0 @s32 = call[arkoi] branches_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat14]
	movsd xmm1, QWORD PTR [rip + .Lfloat15]
	call "arkoi_branches_f64"
	mov ecx, eax
	# $31.0 @s32 = 26
	.loc 1 8 0
	mov eax, 26
	# $32.0 @bool = neq @s32 $30.0, 26
	cmp ecx, 26
	setne al
	# if $32.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $34.0 @f64 = 0
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat16]
	# arg @f64 0
	# $36.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat17]
	call "arkoi_nan_f64"
	movsd xmm9, xmm0
	# $37.0 @f64 = 1
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat18]
	# arg @f64 $36.0
	# arg @f64 1
	# $40.0 @s32 = call[arkoi] branches_f64, 2
	movsd xmm0, xmm9
	movsd xmm1, QWORD PTR [rip + .Lfloat19]
	call "arkoi_branches_f64"
	# $41.0 @s32 = 32
	.loc 1 10 0
	mov ecx, 32
	# $42.0 @bool = neq @s32 $40.0, 32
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
	# $44.0 @f64 = 1
	.loc 1 12 0
	movsd xmm8, QWORD PTR [rip + .Lfloat20]
	# $45.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat21]
	# arg @f64 0
	# $47.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat22]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 1
	# arg @f64 $47.0
	# $50.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 12 0
	movsd xmm0, QWORD PTR [rip + .Lfloat23]
	movsd xmm1, xmm8
	call "arkoi_branches_f64"
	# $51.0 @s32 = 32
	.loc 1 12 0
	mov ecx, 32
	# $52.0 @bool = neq @s32 $50.0, 32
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
	# $54.0 @f64 = 0
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat24]
	# arg @f64 0
	# $56.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat25]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 8], xmm0
	# $57.0 @f64 = 0
	.loc 1 14 0
	movsd xmm8, QWORD PTR [rip + .Lfloat26]
	# arg @f64 0
	# $59.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat27]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $56.0
	# arg @f64 $59.0
	# $62.0 @s32 = call[arkoi] branches_f64, 2
	.loc 1 14 0
	movsd xmm0, QWORD PTR [rbp - 8]
	movsd xmm1, xmm8
	call "arkoi_branches_f64"
	# $63.0 @s32 = 32
	.loc 1 14 0
	mov ecx, 32
	# $64.0 @bool = neq @s32 $62.0, 32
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
	# $66.0 @f64 = 1
	.loc 1 16 0
	movsd xmm8, QWORD PTR [rip + .Lfloat28]
	# $67.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat29]
	# arg @f64 1
	# arg @f64 2
	# $70.0 @s32 = call[arkoi] values_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat30]
	movsd xmm1, QWORD PTR [rip + .Lfloat31]
	call "arkoi_values_f64"
	# $71.0 @s32 = 35
	.loc 1 16 0
	mov ecx, 35
	# $72.0 @bool = neq @s32 $70.0, 35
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
	# $74.0 @f64 = 2
	.loc 1 18 0
	movsd xmm8, QWORD PTR [rip + .Lfloat32]
	# $75.0 @f64 = 2
	movsd xmm8, QWORD PTR [rip + .Lfloat33]
	# arg @f64 2
	# arg @f64 2
	# $78.0 @s32 = call[arkoi] values_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat34]
	movsd xmm1, QWORD PTR [rip + .Lfloat35]
	call "arkoi_values_f64"
	mov ecx, eax
	# $79.0 @s32 = 26
	.loc 1 18 0
	mov eax, 26
	# $80.0 @bool = neq @s32 $78.0, 26
	cmp ecx, 26
	setne al
	# if $80.0 then L26 else L27
	test al, al
	jnz .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $82.0 @f64 = 2
	.loc 1 20 0
	movsd xmm8, QWORD PTR [rip + .Lfloat36]
	# $83.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat37]
	# arg @f64 2
	# arg @f64 1
	# $86.0 @s32 = call[arkoi] values_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat38]
	movsd xmm1, QWORD PTR [rip + .Lfloat39]
	call "arkoi_values_f64"
	mov ecx, eax
	# $87.0 @s32 = 44
	.loc 1 20 0
	mov eax, 44
	# $88.0 @bool = neq @s32 $86.0, 44
	cmp ecx, 44
	setne al
	# if $88.0 then L29 else L30
	test al, al
	jnz .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $90.0 @f64 = 0
	.loc 1 22 0
	movsd xmm8, QWORD PTR [rip + .Lfloat40]
	# $91.0 @f64 = -0
	movsd xmm8, QWORD PTR [rip + .Lfloat41]
	# arg @f64 0
	# arg @f64 -0
	# $94.0 @s32 = call[arkoi] values_f64, 2
	movsd xmm0, QWORD PTR [rip + .Lfloat42]
	movsd xmm1, QWORD PTR [rip + .Lfloat43]
	call "arkoi_values_f64"
	mov ecx, eax
	# $95.0 @s32 = 26
	.loc 1 22 0
	mov eax, 26
	# $96.0 @bool = neq @s32 $94.0, 26
	cmp ecx, 26
	setne al
	# if $96.0 then L32 else L33
	test al, al
	jnz .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $98.0 @f64 = 0
	.loc 1 24 0
	movsd xmm8, QWORD PTR [rip + .Lfloat44]
	# arg @f64 0
	# $100.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat45]
	call "arkoi_nan_f64"
	movsd xmm9, xmm0
	# $101.0 @f64 = 1
	.loc 1 24 0
	movsd xmm8, QWORD PTR [rip + .Lfloat46]
	# arg @f64 $100.0
	# arg @f64 1
	# $104.0 @s32 = call[arkoi] values_f64, 2
	movsd xmm0, xmm9
	movsd xmm1, QWORD PTR [rip + .Lfloat47]
	call "arkoi_values_f64"
	# $105.0 @s32 = 32
	.loc 1 24 0
	mov ecx, 32
	# $106.0 @bool = neq @s32 $104.0, 32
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
	# $108.0 @f64 = 1
	.loc 1 26 0
	movsd xmm8, QWORD PTR [rip + .Lfloat48]
	# $109.0 @f64 = 0
	movsd xmm8, QWORD PTR [rip + .Lfloat49]
	# arg @f64 0
	# $111.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat50]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 1
	# arg @f64 $111.0
	# $114.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 26 0
	movsd xmm0, QWORD PTR [rip + .Lfloat51]
	movsd xmm1, xmm8
	call "arkoi_values_f64"
	# $115.0 @s32 = 32
	.loc 1 26 0
	mov ecx, 32
	# $116.0 @bool = neq @s32 $114.0, 32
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
	# $118.0 @f64 = 0
	.loc 1 28 0
	movsd xmm8, QWORD PTR [rip + .Lfloat52]
	# arg @f64 0
	# $120.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat53]
	call "arkoi_nan_f64"
	movsd QWORD PTR [rbp - 16], xmm0
	# $121.0 @f64 = 0
	.loc 1 28 0
	movsd xmm8, QWORD PTR [rip + .Lfloat54]
	# arg @f64 0
	# $123.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat55]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $120.0
	# arg @f64 $123.0
	# $126.0 @s32 = call[arkoi] values_f64, 2
	.loc 1 28 0
	movsd xmm0, QWORD PTR [rbp - 16]
	movsd xmm1, xmm8
	call "arkoi_values_f64"
	# $127.0 @s32 = 32
	.loc 1 28 0
	mov ecx, 32
	# $128.0 @bool = neq @s32 $126.0, 32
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
	# $130.0 @f32 = 1
	.loc 1 30 0
	movss xmm8, DWORD PTR [rip + .Lfloat56]
	# $131.0 @f32 = 2
	movss xmm8, DWORD PTR [rip + .Lfloat57]
	# arg @f32 1
	# arg @f32 2
	# $134.0 @s32 = call[arkoi] branches_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat58]
	movss xmm1, DWORD PTR [rip + .Lfloat59]
	call "arkoi_branches_f32"
	mov ecx, eax
	# $135.0 @s32 = 35
	.loc 1 30 0
	mov eax, 35
	# $136.0 @bool = neq @s32 $134.0, 35
	cmp ecx, 35
	setne al
	# if $136.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $138.0 @f32 = 2
	.loc 1 32 0
	movss xmm8, DWORD PTR [rip + .Lfloat60]
	# $139.0 @f32 = 2
	movss xmm8, DWORD PTR [rip + .Lfloat61]
	# arg @f32 2
	# arg @f32 2
	# $142.0 @s32 = call[arkoi] branches_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat62]
	movss xmm1, DWORD PTR [rip + .Lfloat63]
	call "arkoi_branches_f32"
	# $143.0 @s32 = 26
	.loc 1 32 0
	mov ecx, 26
	# $144.0 @bool = neq @s32 $142.0, 26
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
	# $146.0 @f32 = 2
	.loc 1 34 0
	movss xmm8, DWORD PTR [rip + .Lfloat64]
	# $147.0 @f32 = 1
	movss xmm8, DWORD PTR [rip + .Lfloat65]
	# arg @f32 2
	# arg @f32 1
	# $150.0 @s32 = call[arkoi] branches_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat66]
	movss xmm1, DWORD PTR [rip + .Lfloat67]
	call "arkoi_branches_f32"
	mov ecx, eax
	# $151.0 @s32 = 44
	.loc 1 34 0
	mov eax, 44
	# $152.0 @bool = neq @s32 $150.0, 44
	cmp ecx, 44
	setne al
	# if $152.0 then L50 else L51
	test al, al
	jnz .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $154.0 @f32 = 0
	.loc 1 36 0
	movss xmm8, DWORD PTR [rip + .Lfloat68]
	# $155.0 @f32 = -0
	movss xmm8, DWORD PTR [rip + .Lfloat69]
	# arg @f32 0
	# arg @f32 -0
	# $158.0 @s32 = call[arkoi] branches_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat70]
	movss xmm1, DWORD PTR [rip + .Lfloat71]
	call "arkoi_branches_f32"
	# $159.0 @s32 = 26
	.loc 1 36 0
	mov ecx, 26
	# $160.0 @bool = neq @s32 $158.0, 26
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
	# $162.0 @f32 = 0
	.loc 1 38 0
	movss xmm8, DWORD PTR [rip + .Lfloat72]
	# arg @f32 0
	# $164.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat73]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# $165.0 @f32 = 1
	.loc 1 38 0
	movss xmm9, DWORD PTR [rip + .Lfloat74]
	# arg @f32 $164.0
	# arg @f32 1
	# $168.0 @s32 = call[arkoi] branches_f32, 2
	movss xmm0, xmm8
	movss xmm1, DWORD PTR [rip + .Lfloat75]
	call "arkoi_branches_f32"
	# $169.0 @s32 = 32
	.loc 1 38 0
	mov ecx, 32
	# $170.0 @bool = neq @s32 $168.0, 32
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
	# $172.0 @f32 = 1
	.loc 1 40 0
	movss xmm8, DWORD PTR [rip + .Lfloat76]
	# $173.0 @f32 = 0
	movss xmm8, DWORD PTR [rip + .Lfloat77]
	# arg @f32 0
	# $175.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat78]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 1
	# arg @f32 $175.0
	# $178.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 40 0
	movss xmm0, DWORD PTR [rip + .Lfloat79]
	movss xmm1, xmm8
	call "arkoi_branches_f32"
	mov ecx, eax
	# $179.0 @s32 = 32
	.loc 1 40 0
	mov eax, 32
	# $180.0 @bool = neq @s32 $178.0, 32
	cmp ecx, 32
	setne al
	# if $180.0 then L59 else L60
	test al, al
	jnz .LL59
	jmp .LL60
.LL60:
	# goto L61
	jmp .LL61
.LL61:
	# $182.0 @f32 = 0
	.loc 1 42 0
	movss xmm8, DWORD PTR [rip + .Lfloat80]
	# arg @f32 0
	# $184.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat81]
	call "arkoi_nan_f32"
	movss DWORD PTR [rbp - 20], xmm0
	# $185.0 @f32 = 0
	.loc 1 42 0
	movss xmm8, DWORD PTR [rip + .Lfloat82]
	# arg @f32 0
	# $187.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat83]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $184.0
	# arg @f32 $187.0
	# $190.0 @s32 = call[arkoi] branches_f32, 2
	.loc 1 42 0
	movss xmm0, DWORD PTR [rbp - 20]
	movss xmm1, xmm8
	call "arkoi_branches_f32"
	# $191.0 @s32 = 32
	.loc 1 42 0
	mov ecx, 32
	# $192.0 @bool = neq @s32 $190.0, 32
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
	# $194.0 @f32 = 1
	.loc 1 44 0
	movss xmm8, DWORD PTR [rip + .Lfloat84]
	# $195.0 @f32 = 2
	movss xmm8, DWORD PTR [rip + .Lfloat85]
	# arg @f32 1
	# arg @f32 2
	# $198.0 @s32 = call[arkoi] values_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat86]
	movss xmm1, DWORD PTR [rip + .Lfloat87]
	call "arkoi_values_f32"
	# $199.0 @s32 = 35
	.loc 1 44 0
	mov ecx, 35
	# $200.0 @bool = neq @s32 $198.0, 35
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
	# $202.0 @f32 = 2
	.loc 1 46 0
	movss xmm8, DWORD PTR [rip + .Lfloat88]
	# $203.0 @f32 = 2
	movss xmm8, DWORD PTR [rip + .Lfloat89]
	# arg @f32 2
	# arg @f32 2
	# $206.0 @s32 = call[arkoi] values_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat90]
	movss xmm1, DWORD PTR [rip + .Lfloat91]
	call "arkoi_values_f32"
	# $207.0 @s32 = 26
	.loc 1 46 0
	mov ecx, 26
	# $208.0 @bool = neq @s32 $206.0, 26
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
	# $210.0 @f32 = 2
	.loc 1 48 0
	movss xmm8, DWORD PTR [rip + .Lfloat92]
	# $211.0 @f32 = 1
	movss xmm8, DWORD PTR [rip + .Lfloat93]
	# arg @f32 2
	# arg @f32 1
	# $214.0 @s32 = call[arkoi] values_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat94]
	movss xmm1, DWORD PTR [rip + .Lfloat95]
	call "arkoi_values_f32"
	# $215.0 @s32 = 44
	.loc 1 48 0
	mov ecx, 44
	# $216.0 @bool = neq @s32 $214.0, 44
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
	# $218.0 @f32 = 0
	.loc 1 50 0
	movss xmm8, DWORD PTR [rip + .Lfloat96]
	# $219.0 @f32 = -0
	movss xmm8, DWORD PTR [rip + .Lfloat97]
	# arg @f32 0
	# arg @f32 -0
	# $222.0 @s32 = call[arkoi] values_f32, 2
	movss xmm0, DWORD PTR [rip + .Lfloat98]
	movss xmm1, DWORD PTR [rip + .Lfloat99]
	call "arkoi_values_f32"
	mov ecx, eax
	# $223.0 @s32 = 26
	.loc 1 50 0
	mov eax, 26
	# $224.0 @bool = neq @s32 $222.0, 26
	cmp ecx, 26
	setne al
	# if $224.0 then L74 else L75
	test al, al
	jnz .LL74
	jmp .LL75
.LL75:
	# goto L76
	jmp .LL76
.LL76:
	# $226.0 @f32 = 0
	.loc 1 52 0
	movss xmm8, DWORD PTR [rip + .Lfloat100]
	# arg @f32 0
	# $228.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat101]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# $229.0 @f32 = 1
	.loc 1 52 0
	movss xmm9, DWORD PTR [rip + .Lfloat102]
	# arg @f32 $228.0
	# arg @f32 1
	# $232.0 @s32 = call[arkoi] values_f32, 2
	movss xmm0, xmm8
	movss xmm1, DWORD PTR [rip + .Lfloat103]
	call "arkoi_values_f32"
	# $233.0 @s32 = 32
	.loc 1 52 0
	mov ecx, 32
	# $234.0 @bool = neq @s32 $232.0, 32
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
	# $236.0 @f32 = 1
	.loc 1 54 0
	movss xmm8, DWORD PTR [rip + .Lfloat104]
	# $237.0 @f32 = 0
	movss xmm8, DWORD PTR [rip + .Lfloat105]
	# arg @f32 0
	# $239.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat106]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 1
	# arg @f32 $239.0
	# $242.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 54 0
	movss xmm0, DWORD PTR [rip + .Lfloat107]
	movss xmm1, xmm8
	call "arkoi_values_f32"
	# $243.0 @s32 = 32
	.loc 1 54 0
	mov ecx, 32
	# $244.0 @bool = neq @s32 $242.0, 32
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
	# $246.0 @f32 = 0
	.loc 1 56 0
	movss xmm8, DWORD PTR [rip + .Lfloat108]
	# arg @f32 0
	# $248.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat109]
	call "arkoi_nan_f32"
	movss DWORD PTR [rbp - 24], xmm0
	# $249.0 @f32 = 0
	.loc 1 56 0
	movss xmm8, DWORD PTR [rip + .Lfloat110]
	# arg @f32 0
	# $251.0 @f32 = call[arkoi] nan_f32, 1
	movss xmm0, DWORD PTR [rip + .Lfloat111]
	call "arkoi_nan_f32"
	movss xmm8, xmm0
	# arg @f32 $248.0
	# arg @f32 $251.0
	# $254.0 @s32 = call[arkoi] values_f32, 2
	.loc 1 56 0
	movss xmm0, DWORD PTR [rbp - 24]
	movss xmm1, xmm8
	call "arkoi_values_f32"
	mov ecx, eax
	# $255.0 @s32 = 32
	.loc 1 56 0
	mov eax, 32
	# $256.0 @bool = neq @s32 $254.0, 32
	cmp ecx, 32
	setne al
	# if $256.0 then L83 else L84
	test al, al
	jnz .LL83
	jmp .LL84
.LL84:
	# goto L85
	jmp .LL85
.LL85:
	# $258.0 @f64 = 0
	.loc 1 58 0
	movsd xmm8, QWORD PTR [rip + .Lfloat112]
	# arg @f64 0
	# $260.0 @f64 = call[arkoi] nan_f64, 1
	movsd xmm0, QWORD PTR [rip + .Lfloat113]
	call "arkoi_nan_f64"
	movsd xmm8, xmm0
	# arg @f64 $260.0
	# $262.0 @s32 = call[arkoi] loop_with_nan, 1
	.loc 1 58 0
	movsd xmm0, xmm8
	call "arkoi_loop_with_nan"
	mov ecx, eax
	# $263.0 @s32 = 0
	.loc 1 58 0
	mov eax, 0
	# $264.0 @bool = neq @s32 $262.0, 0
	cmp ecx, 0
	setne al
	# if $264.0 then L86 else L87
	test al, al
	jnz .LL86
	jmp .LL87
.LL87:
	# $266.0 @s32 = 0
	.loc 1 60 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.29 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $267.0 @s32 = $01.29
	# ret $267.0
	leave
	ret
.LL86:
	# $265.0 @s32 = 29
	.loc 1 59 0
	mov eax, 29
	# $01.1 @s32 = 29
	mov eax, 29
	# $01.29 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL83:
	# $257.0 @s32 = 28
	.loc 1 57 0
	mov eax, 28
	# $01.2 @s32 = 28
	mov eax, 28
	# $01.29 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL80:
	# $245.0 @s32 = 27
	.loc 1 55 0
	mov eax, 27
	# $01.3 @s32 = 27
	mov eax, 27
	# $01.29 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL77:
	# $235.0 @s32 = 26
	.loc 1 53 0
	mov eax, 26
	# $01.4 @s32 = 26
	mov eax, 26
	# $01.29 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL74:
	# $225.0 @s32 = 25
	.loc 1 51 0
	mov eax, 25
	# $01.5 @s32 = 25
	mov eax, 25
	# $01.29 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL71:
	# $217.0 @s32 = 24
	.loc 1 49 0
	mov eax, 24
	# $01.6 @s32 = 24
	mov eax, 24
	# $01.29 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL68:
	# $209.0 @s32 = 23
	.loc 1 47 0
	mov eax, 23
	# $01.7 @s32 = 23
	mov eax, 23
	# $01.29 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL65:
	# $201.0 @s32 = 22
	.loc 1 45 0
	mov eax, 22
	# $01.8 @s32 = 22
	mov eax, 22
	# $01.29 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL62:
	# $193.0 @s32 = 21
	.loc 1 43 0
	mov eax, 21
	# $01.9 @s32 = 21
	mov eax, 21
	# $01.29 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL59:
	# $181.0 @s32 = 20
	.loc 1 41 0
	mov eax, 20
	# $01.10 @s32 = 20
	mov eax, 20
	# $01.29 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL56:
	# $171.0 @s32 = 19
	.loc 1 39 0
	mov eax, 19
	# $01.11 @s32 = 19
	mov eax, 19
	# $01.29 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL53:
	# $161.0 @s32 = 18
	.loc 1 37 0
	mov eax, 18
	# $01.12 @s32 = 18
	mov eax, 18
	# $01.29 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL50:
	# $153.0 @s32 = 17
	.loc 1 35 0
	mov eax, 17
	# $01.13 @s32 = 17
	mov eax, 17
	# $01.29 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL47:
	# $145.0 @s32 = 16
	.loc 1 33 0
	mov eax, 16
	# $01.14 @s32 = 16
	mov eax, 16
	# $01.29 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL44:
	# $137.0 @s32 = 15
	.loc 1 31 0
	mov eax, 15
	# $01.15 @s32 = 15
	mov eax, 15
	# $01.29 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL41:
	# $129.0 @s32 = 14
	.loc 1 29 0
	mov eax, 14
	# $01.16 @s32 = 14
	mov eax, 14
	# $01.29 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL38:
	# $117.0 @s32 = 13
	.loc 1 27 0
	mov eax, 13
	# $01.17 @s32 = 13
	mov eax, 13
	# $01.29 @s32 = $01.17
	# goto L1
	jmp .LL1
.LL35:
	# $107.0 @s32 = 12
	.loc 1 25 0
	mov eax, 12
	# $01.18 @s32 = 12
	mov eax, 12
	# $01.29 @s32 = $01.18
	# goto L1
	jmp .LL1
.LL32:
	# $97.0 @s32 = 11
	.loc 1 23 0
	mov eax, 11
	# $01.19 @s32 = 11
	mov eax, 11
	# $01.29 @s32 = $01.19
	# goto L1
	jmp .LL1
.LL29:
	# $89.0 @s32 = 10
	.loc 1 21 0
	mov eax, 10
	# $01.20 @s32 = 10
	mov eax, 10
	# $01.29 @s32 = $01.20
	# goto L1
	jmp .LL1
.LL26:
	# $81.0 @s32 = 9
	.loc 1 19 0
	mov eax, 9
	# $01.21 @s32 = 9
	mov eax, 9
	# $01.29 @s32 = $01.21
	# goto L1
	jmp .LL1
.LL23:
	# $73.0 @s32 = 8
	.loc 1 17 0
	mov eax, 8
	# $01.22 @s32 = 8
	mov eax, 8
	# $01.29 @s32 = $01.22
	# goto L1
	jmp .LL1
.LL20:
	# $65.0 @s32 = 7
	.loc 1 15 0
	mov eax, 7
	# $01.23 @s32 = 7
	mov eax, 7
	# $01.29 @s32 = $01.23
	# goto L1
	jmp .LL1
.LL17:
	# $53.0 @s32 = 6
	.loc 1 13 0
	mov eax, 6
	# $01.24 @s32 = 6
	mov eax, 6
	# $01.29 @s32 = $01.24
	# goto L1
	jmp .LL1
.LL14:
	# $43.0 @s32 = 5
	.loc 1 11 0
	mov eax, 5
	# $01.25 @s32 = 5
	mov eax, 5
	# $01.29 @s32 = $01.25
	# goto L1
	jmp .LL1
.LL11:
	# $33.0 @s32 = 4
	.loc 1 9 0
	mov eax, 4
	# $01.26 @s32 = 4
	mov eax, 4
	# $01.29 @s32 = $01.26
	# goto L1
	jmp .LL1
.LL8:
	# $25.0 @s32 = 3
	.loc 1 7 0
	mov eax, 3
	# $01.27 @s32 = 3
	mov eax, 3
	# $01.29 @s32 = $01.27
	# goto L1
	jmp .LL1
.LL5:
	# $17.0 @s32 = 2
	.loc 1 5 0
	mov eax, 2
	# $01.28 @s32 = 2
	mov eax, 2
	# $01.29 @s32 = $01.28
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 3 0
	mov eax, 1
	# $01.30 @s32 = 1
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
	# $03.0 @f64 = $02.0
	.loc 1 63 0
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

.global "arkoi_branches_f64"
.type "arkoi_branches_f64", @function
"arkoi_branches_f64":
	# $02.0 @f64 = $a.0
	movsd xmm8, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm9, xmm1
	# $05.0 @s32 = 0
	.loc 1 66 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @f64 = $02.0
	.loc 1 67 0
	movsd xmm12, xmm8
	# $07.0 @f64 = $03.0
	movsd xmm13, xmm9
	# $08.0 @bool = lth @f64 $06.0, $07.0
	ucomisd xmm13, xmm12
	seta cl
	# if $08.0 then L93 else L94
	test cl, cl
	jnz .LL93
	jmp .LL94
.LL94:
	# $04.1 @s32 = $04.0
	# goto L95
	jmp .LL95
.LL95:
	# $13.0 @f64 = $02.0
	.loc 1 69 0
	movsd xmm12, xmm8
	# $14.0 @f64 = $03.0
	movsd xmm13, xmm9
	# $15.0 @bool = loe @f64 $13.0, $14.0
	ucomisd xmm13, xmm12
	setae cl
	# if $15.0 then L98 else L99
	test cl, cl
	jnz .LL98
	jmp .LL99
.LL99:
	# $04.2 @s32 = $04.1
	# goto L100
	jmp .LL100
.LL100:
	# $20.0 @f64 = $02.0
	.loc 1 71 0
	movsd xmm13, xmm8
	# $21.0 @f64 = $03.0
	movsd xmm12, xmm9
	# $22.0 @bool = gth @f64 $20.0, $21.0
	ucomisd xmm13, xmm12
	seta cl
	# if $22.0 then L103 else L104
	test cl, cl
	jnz .LL103
	jmp .LL104
.LL104:
	# $04.3 @s32 = $04.2
	mov ecx, eax
	# goto L105
	jmp .LL105
.LL105:
	# $27.0 @f64 = $02.0
	.loc 1 73 0
	movsd xmm12, xmm8
	# $28.0 @f64 = $03.0
	movsd xmm13, xmm9
	# $29.0 @bool = goe @f64 $27.0, $28.0
	ucomisd xmm12, xmm13
	setae al
	# if $29.0 then L108 else L109
	test al, al
	jnz .LL108
	jmp .LL109
.LL109:
	# $04.4 @s32 = $04.3
	# goto L110
	jmp .LL110
.LL110:
	# $34.0 @f64 = $02.0
	.loc 1 75 0
	movsd xmm12, xmm8
	# $35.0 @f64 = $03.0
	movsd xmm13, xmm9
	# $36.0 @bool = equ @f64 $34.0, $35.0
	ucomisd xmm12, xmm13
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
	# $41.0 @f64 = $02.0
	.loc 1 77 0
	movsd xmm12, xmm8
	# $42.0 @f64 = $03.0
	movsd xmm8, xmm9
	# $43.0 @bool = neq @f64 $41.0, $42.0
	ucomisd xmm12, xmm8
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
	# $48.0 @s32 = $04.6
	.loc 1 79 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL118:
	# $44.0 @s32 = $04.5
	.loc 1 78 0
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	seto cl
	# if $47.0 then L121 else L122
	test cl, cl
	jnz .LL121
	jmp .LL122
.LL122:
	# $04.7 @s32 = $46.0
	.loc 1 78 0
	# $04.6 @s32 = $04.7
	# goto L120
	jmp .LL120
.LL121:
	# stop "The sum doesn't fit into @s32"
	.loc 1 78 0
	lea rsi, QWORD PTR [rip + .Ltext114]
	mov rdx, 85
	jmp .Lstop
.LL113:
	# $37.0 @s32 = $04.4
	.loc 1 76 0
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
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
	lea rsi, QWORD PTR [rip + .Ltext115]
	mov rdx, 85
	jmp .Lstop
.LL108:
	# $30.0 @s32 = $04.3
	.loc 1 74 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add ecx, 8
	# $33.0 @bool = status overflow $32.0
	seto al
	# if $33.0 then L111 else L112
	test al, al
	jnz .LL111
	jmp .LL112
.LL112:
	# $04.9 @s32 = $32.0
	.loc 1 74 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L110
	jmp .LL110
.LL111:
	# stop "The sum doesn't fit into @s32"
	.loc 1 74 0
	lea rsi, QWORD PTR [rip + .Ltext116]
	mov rdx, 85
	jmp .Lstop
.LL103:
	# $23.0 @s32 = $04.2
	.loc 1 72 0
	# $24.0 @s32 = 4
	mov ecx, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov ecx, r10d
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
	mov ecx, eax
	# goto L105
	jmp .LL105
.LL106:
	# stop "The sum doesn't fit into @s32"
	.loc 1 72 0
	lea rsi, QWORD PTR [rip + .Ltext117]
	mov rdx, 85
	jmp .Lstop
.LL98:
	# $16.0 @s32 = $04.1
	.loc 1 70 0
	# $17.0 @s32 = 2
	mov ecx, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L101 else L102
	test cl, cl
	jnz .LL101
	jmp .LL102
.LL102:
	# $04.11 @s32 = $18.0
	.loc 1 70 0
	# $04.2 @s32 = $04.11
	# goto L100
	jmp .LL100
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 70 0
	lea rsi, QWORD PTR [rip + .Ltext118]
	mov rdx, 85
	jmp .Lstop
.LL93:
	# $09.0 @s32 = 0
	.loc 1 68 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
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
	# goto L95
	jmp .LL95
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 68 0
	lea rsi, QWORD PTR [rip + .Ltext119]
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
	movsd xmm9, xmm0
	# $03.0 @f64 = $b.0
	movsd xmm8, xmm1
	# $05.0 @f64 = $02.0
	.loc 1 82 0
	movsd xmm12, xmm9
	# $06.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $07.0 @bool = lth @f64 $05.0, $06.0
	ucomisd xmm13, xmm12
	seta al
	# $04.0 @bool = $07.0
	# $09.0 @f64 = $02.0
	.loc 1 83 0
	movsd xmm13, xmm9
	# $10.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $11.0 @bool = loe @f64 $09.0, $10.0
	ucomisd xmm12, xmm13
	setae cl
	# $08.0 @bool = $11.0
	# $13.0 @f64 = $02.0
	.loc 1 84 0
	movsd xmm12, xmm9
	# $14.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $15.0 @bool = gth @f64 $13.0, $14.0
	ucomisd xmm12, xmm13
	seta dl
	# $12.0 @bool = $15.0
	mov BYTE PTR [rbp - 1], dl
	# $17.0 @f64 = $02.0
	.loc 1 85 0
	movsd xmm13, xmm9
	# $18.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $19.0 @bool = goe @f64 $17.0, $18.0
	ucomisd xmm13, xmm12
	setae dl
	# $16.0 @bool = $19.0
	mov BYTE PTR [rbp - 2], dl
	# $21.0 @f64 = $02.0
	.loc 1 86 0
	movsd xmm12, xmm9
	# $22.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $23.0 @bool = equ @f64 $21.0, $22.0
	ucomisd xmm12, xmm13
	sete dl
	setnp r10b
	and dl, r10b
	# $20.0 @bool = $23.0
	mov r8b, dl
	# $25.0 @f64 = $02.0
	.loc 1 87 0
	movsd xmm13, xmm9
	# $26.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $27.0 @bool = neq @f64 $25.0, $26.0
	ucomisd xmm13, xmm12
	setne dl
	setp r10b
	or dl, r10b
	# $24.0 @bool = $27.0
	mov r9b, dl
	# $29.0 @f64 = $02.0
	.loc 1 88 0
	movsd xmm12, xmm9
	# $30.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $31.0 @bool = lth @f64 $29.0, $30.0
	ucomisd xmm13, xmm12
	seta dl
	# $28.0 @bool = $31.0
	mov BYTE PTR [rbp - 3], dl
	# $33.0 @f64 = $02.0
	.loc 1 89 0
	movsd xmm13, xmm9
	# $34.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $35.0 @bool = loe @f64 $33.0, $34.0
	ucomisd xmm12, xmm13
	setae dl
	# $32.0 @bool = $35.0
	mov BYTE PTR [rbp - 4], dl
	# $37.0 @f64 = $02.0
	.loc 1 90 0
	movsd xmm13, xmm9
	# $38.0 @f64 = $03.0
	movsd xmm12, xmm8
	# $39.0 @bool = gth @f64 $37.0, $38.0
	ucomisd xmm13, xmm12
	seta dl
	# $36.0 @bool = $39.0
	mov r15b, dl
	# $41.0 @f64 = $02.0
	.loc 1 91 0
	movsd xmm12, xmm9
	# $42.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $43.0 @bool = goe @f64 $41.0, $42.0
	ucomisd xmm12, xmm13
	setae dl
	# $40.0 @bool = $43.0
	mov r14b, dl
	# $45.0 @f64 = $02.0
	.loc 1 92 0
	movsd xmm12, xmm9
	# $46.0 @f64 = $03.0
	movsd xmm13, xmm8
	# $47.0 @bool = equ @f64 $45.0, $46.0
	ucomisd xmm12, xmm13
	sete dl
	setnp r10b
	and dl, r10b
	# $44.0 @bool = $47.0
	mov bl, dl
	# $49.0 @f64 = $02.0
	.loc 1 93 0
	# $50.0 @f64 = $03.0
	# $51.0 @bool = neq @f64 $49.0, $50.0
	ucomisd xmm9, xmm8
	setne dl
	setp r10b
	or dl, r10b
	# $48.0 @bool = $51.0
	mov r13b, dl
	# $53.0 @bool = $04.0
	.loc 1 94 0
	mov dil, al
	# $54.0 @bool = $08.0
	mov sil, cl
	# $55.0 @bool = $12.0
	mov dl, BYTE PTR [rbp - 1]
	# $56.0 @bool = $16.0
	mov cl, BYTE PTR [rbp - 2]
	# $57.0 @bool = $20.0
	# $58.0 @bool = $24.0
	mov al, r9b
	# arg @bool $53.0
	# arg @bool $54.0
	# arg @bool $55.0
	# arg @bool $56.0
	# arg @bool $57.0
	# arg @bool $58.0
	# $65.0 @s32 = call[arkoi] combine, 6
	mov r9b, al
	call "arkoi_combine"
	# $52.0 @s32 = $65.0
	.loc 1 94 0
	mov r12d, eax
	# $67.0 @bool = $28.0
	.loc 1 95 0
	mov sil, BYTE PTR [rbp - 3]
	# $68.0 @bool = $32.0
	mov dl, BYTE PTR [rbp - 4]
	# $69.0 @bool = $36.0
	mov cl, r15b
	# $70.0 @bool = $40.0
	mov al, r14b
	# $71.0 @bool = $44.0
	mov r8b, bl
	# $72.0 @bool = $48.0
	mov r9b, r13b
	# arg @bool $67.0
	# arg @bool $68.0
	# arg @bool $69.0
	# arg @bool $70.0
	# arg @bool $71.0
	# arg @bool $72.0
	# $79.0 @s32 = call[arkoi] combine, 6
	mov dil, sil
	mov sil, dl
	mov dl, cl
	mov cl, al
	call "arkoi_combine"
	# $66.0 @s32 = $79.0
	.loc 1 95 0
	# $80.0 @s32 = $52.0
	.loc 1 96 0
	mov ecx, r12d
	# $81.0 @s32 = $66.0
	# $82.0 @bool = neq @s32 $80.0, $81.0
	cmp ecx, eax
	setne al
	# if $82.0 then L125 else L126
	test al, al
	jnz .LL125
	jmp .LL126
.LL126:
	# $84.0 @s32 = $52.0
	.loc 1 98 0
	mov eax, r12d
	# $01.0 @s32 = $84.0
	# $01.1 @s32 = $01.0
	# goto L124
	jmp .LL124
.LL124:
	# $85.0 @s32 = $01.1
	# ret $85.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL125:
	# $83.0 @s32 = 0
	.loc 1 97 0
	mov eax, 0
	# $01.2 @s32 = 0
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
	# $03.0 @f32 = $02.0
	.loc 1 101 0
	movss xmm9, xmm8
	# $04.0 @f32 = $02.0
	# $05.0 @f32 = div @f32 $03.0, $04.0
	movss xmm10, xmm9
	divss xmm10, xmm8
	movss xmm8, xmm10
	# $01.0 @f32 = $05.0
	# $06.0 @f32 = $01.0
	# ret $06.0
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
	# $05.0 @s32 = 0
	.loc 1 104 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @f32 = $02.0
	.loc 1 105 0
	movss xmm12, xmm8
	# $07.0 @f32 = $03.0
	movss xmm13, xmm9
	# $08.0 @bool = lth @f32 $06.0, $07.0
	ucomiss xmm13, xmm12
	seta cl
	# if $08.0 then L132 else L133
	test cl, cl
	jnz .LL132
	jmp .LL133
.LL133:
	# $04.1 @s32 = $04.0
	# goto L134
	jmp .LL134
.LL134:
	# $13.0 @f32 = $02.0
	.loc 1 107 0
	movss xmm12, xmm8
	# $14.0 @f32 = $03.0
	movss xmm13, xmm9
	# $15.0 @bool = loe @f32 $13.0, $14.0
	ucomiss xmm13, xmm12
	setae cl
	# if $15.0 then L137 else L138
	test cl, cl
	jnz .LL137
	jmp .LL138
.LL138:
	# $04.2 @s32 = $04.1
	# goto L139
	jmp .LL139
.LL139:
	# $20.0 @f32 = $02.0
	.loc 1 109 0
	movss xmm13, xmm8
	# $21.0 @f32 = $03.0
	movss xmm12, xmm9
	# $22.0 @bool = gth @f32 $20.0, $21.0
	ucomiss xmm13, xmm12
	seta cl
	# if $22.0 then L142 else L143
	test cl, cl
	jnz .LL142
	jmp .LL143
.LL143:
	# $04.3 @s32 = $04.2
	mov ecx, eax
	# goto L144
	jmp .LL144
.LL144:
	# $27.0 @f32 = $02.0
	.loc 1 111 0
	movss xmm12, xmm8
	# $28.0 @f32 = $03.0
	movss xmm13, xmm9
	# $29.0 @bool = goe @f32 $27.0, $28.0
	ucomiss xmm12, xmm13
	setae al
	# if $29.0 then L147 else L148
	test al, al
	jnz .LL147
	jmp .LL148
.LL148:
	# $04.4 @s32 = $04.3
	# goto L149
	jmp .LL149
.LL149:
	# $34.0 @f32 = $02.0
	.loc 1 113 0
	movss xmm12, xmm8
	# $35.0 @f32 = $03.0
	movss xmm13, xmm9
	# $36.0 @bool = equ @f32 $34.0, $35.0
	ucomiss xmm12, xmm13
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
	# $41.0 @f32 = $02.0
	.loc 1 115 0
	movss xmm12, xmm8
	# $42.0 @f32 = $03.0
	movss xmm8, xmm9
	# $43.0 @bool = neq @f32 $41.0, $42.0
	ucomiss xmm12, xmm8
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
	# $48.0 @s32 = $04.6
	.loc 1 117 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL157:
	# $44.0 @s32 = $04.5
	.loc 1 116 0
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	seto cl
	# if $47.0 then L160 else L161
	test cl, cl
	jnz .LL160
	jmp .LL161
.LL161:
	# $04.7 @s32 = $46.0
	.loc 1 116 0
	# $04.6 @s32 = $04.7
	# goto L159
	jmp .LL159
.LL160:
	# stop "The sum doesn't fit into @s32"
	.loc 1 116 0
	lea rsi, QWORD PTR [rip + .Ltext120]
	mov rdx, 86
	jmp .Lstop
.LL152:
	# $37.0 @s32 = $04.4
	.loc 1 114 0
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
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
	lea rsi, QWORD PTR [rip + .Ltext121]
	mov rdx, 86
	jmp .Lstop
.LL147:
	# $30.0 @s32 = $04.3
	.loc 1 112 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add ecx, 8
	# $33.0 @bool = status overflow $32.0
	seto al
	# if $33.0 then L150 else L151
	test al, al
	jnz .LL150
	jmp .LL151
.LL151:
	# $04.9 @s32 = $32.0
	.loc 1 112 0
	mov eax, ecx
	# $04.4 @s32 = $04.9
	mov ecx, eax
	# goto L149
	jmp .LL149
.LL150:
	# stop "The sum doesn't fit into @s32"
	.loc 1 112 0
	lea rsi, QWORD PTR [rip + .Ltext122]
	mov rdx, 86
	jmp .Lstop
.LL142:
	# $23.0 @s32 = $04.2
	.loc 1 110 0
	# $24.0 @s32 = 4
	mov ecx, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov ecx, r10d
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
	mov ecx, eax
	# goto L144
	jmp .LL144
.LL145:
	# stop "The sum doesn't fit into @s32"
	.loc 1 110 0
	lea rsi, QWORD PTR [rip + .Ltext123]
	mov rdx, 86
	jmp .Lstop
.LL137:
	# $16.0 @s32 = $04.1
	.loc 1 108 0
	# $17.0 @s32 = 2
	mov ecx, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	seto cl
	# if $19.0 then L140 else L141
	test cl, cl
	jnz .LL140
	jmp .LL141
.LL141:
	# $04.11 @s32 = $18.0
	.loc 1 108 0
	# $04.2 @s32 = $04.11
	# goto L139
	jmp .LL139
.LL140:
	# stop "The sum doesn't fit into @s32"
	.loc 1 108 0
	lea rsi, QWORD PTR [rip + .Ltext124]
	mov rdx, 86
	jmp .Lstop
.LL132:
	# $09.0 @s32 = 0
	.loc 1 106 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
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
	# goto L134
	jmp .LL134
.LL135:
	# stop "The sum doesn't fit into @s32"
	.loc 1 106 0
	lea rsi, QWORD PTR [rip + .Ltext125]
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
	movss xmm9, xmm0
	# $03.0 @f32 = $b.0
	movss xmm8, xmm1
	# $05.0 @f32 = $02.0
	.loc 1 120 0
	movss xmm12, xmm9
	# $06.0 @f32 = $03.0
	movss xmm13, xmm8
	# $07.0 @bool = lth @f32 $05.0, $06.0
	ucomiss xmm13, xmm12
	seta al
	# $04.0 @bool = $07.0
	# $09.0 @f32 = $02.0
	.loc 1 121 0
	movss xmm13, xmm9
	# $10.0 @f32 = $03.0
	movss xmm12, xmm8
	# $11.0 @bool = loe @f32 $09.0, $10.0
	ucomiss xmm12, xmm13
	setae cl
	# $08.0 @bool = $11.0
	# $13.0 @f32 = $02.0
	.loc 1 122 0
	movss xmm12, xmm9
	# $14.0 @f32 = $03.0
	movss xmm13, xmm8
	# $15.0 @bool = gth @f32 $13.0, $14.0
	ucomiss xmm12, xmm13
	seta dl
	# $12.0 @bool = $15.0
	mov BYTE PTR [rbp - 1], dl
	# $17.0 @f32 = $02.0
	.loc 1 123 0
	movss xmm13, xmm9
	# $18.0 @f32 = $03.0
	movss xmm12, xmm8
	# $19.0 @bool = goe @f32 $17.0, $18.0
	ucomiss xmm13, xmm12
	setae dl
	# $16.0 @bool = $19.0
	mov BYTE PTR [rbp - 2], dl
	# $21.0 @f32 = $02.0
	.loc 1 124 0
	movss xmm12, xmm9
	# $22.0 @f32 = $03.0
	movss xmm13, xmm8
	# $23.0 @bool = equ @f32 $21.0, $22.0
	ucomiss xmm12, xmm13
	sete dl
	setnp r10b
	and dl, r10b
	# $20.0 @bool = $23.0
	mov r8b, dl
	# $25.0 @f32 = $02.0
	.loc 1 125 0
	movss xmm13, xmm9
	# $26.0 @f32 = $03.0
	movss xmm12, xmm8
	# $27.0 @bool = neq @f32 $25.0, $26.0
	ucomiss xmm13, xmm12
	setne dl
	setp r10b
	or dl, r10b
	# $24.0 @bool = $27.0
	mov r9b, dl
	# $29.0 @f32 = $02.0
	.loc 1 126 0
	movss xmm12, xmm9
	# $30.0 @f32 = $03.0
	movss xmm13, xmm8
	# $31.0 @bool = lth @f32 $29.0, $30.0
	ucomiss xmm13, xmm12
	seta dl
	# $28.0 @bool = $31.0
	mov BYTE PTR [rbp - 3], dl
	# $33.0 @f32 = $02.0
	.loc 1 127 0
	movss xmm13, xmm9
	# $34.0 @f32 = $03.0
	movss xmm12, xmm8
	# $35.0 @bool = loe @f32 $33.0, $34.0
	ucomiss xmm12, xmm13
	setae dl
	# $32.0 @bool = $35.0
	mov BYTE PTR [rbp - 4], dl
	# $37.0 @f32 = $02.0
	.loc 1 128 0
	movss xmm13, xmm9
	# $38.0 @f32 = $03.0
	movss xmm12, xmm8
	# $39.0 @bool = gth @f32 $37.0, $38.0
	ucomiss xmm13, xmm12
	seta dl
	# $36.0 @bool = $39.0
	mov r15b, dl
	# $41.0 @f32 = $02.0
	.loc 1 129 0
	movss xmm12, xmm9
	# $42.0 @f32 = $03.0
	movss xmm13, xmm8
	# $43.0 @bool = goe @f32 $41.0, $42.0
	ucomiss xmm12, xmm13
	setae dl
	# $40.0 @bool = $43.0
	mov r14b, dl
	# $45.0 @f32 = $02.0
	.loc 1 130 0
	movss xmm12, xmm9
	# $46.0 @f32 = $03.0
	movss xmm13, xmm8
	# $47.0 @bool = equ @f32 $45.0, $46.0
	ucomiss xmm12, xmm13
	sete dl
	setnp r10b
	and dl, r10b
	# $44.0 @bool = $47.0
	mov bl, dl
	# $49.0 @f32 = $02.0
	.loc 1 131 0
	# $50.0 @f32 = $03.0
	# $51.0 @bool = neq @f32 $49.0, $50.0
	ucomiss xmm9, xmm8
	setne dl
	setp r10b
	or dl, r10b
	# $48.0 @bool = $51.0
	mov r13b, dl
	# $53.0 @bool = $04.0
	.loc 1 132 0
	mov dil, al
	# $54.0 @bool = $08.0
	mov sil, cl
	# $55.0 @bool = $12.0
	mov dl, BYTE PTR [rbp - 1]
	# $56.0 @bool = $16.0
	mov cl, BYTE PTR [rbp - 2]
	# $57.0 @bool = $20.0
	# $58.0 @bool = $24.0
	mov al, r9b
	# arg @bool $53.0
	# arg @bool $54.0
	# arg @bool $55.0
	# arg @bool $56.0
	# arg @bool $57.0
	# arg @bool $58.0
	# $65.0 @s32 = call[arkoi] combine, 6
	mov r9b, al
	call "arkoi_combine"
	# $52.0 @s32 = $65.0
	.loc 1 132 0
	mov r12d, eax
	# $67.0 @bool = $28.0
	.loc 1 133 0
	mov sil, BYTE PTR [rbp - 3]
	# $68.0 @bool = $32.0
	mov dl, BYTE PTR [rbp - 4]
	# $69.0 @bool = $36.0
	mov cl, r15b
	# $70.0 @bool = $40.0
	mov al, r14b
	# $71.0 @bool = $44.0
	mov r8b, bl
	# $72.0 @bool = $48.0
	mov r9b, r13b
	# arg @bool $67.0
	# arg @bool $68.0
	# arg @bool $69.0
	# arg @bool $70.0
	# arg @bool $71.0
	# arg @bool $72.0
	# $79.0 @s32 = call[arkoi] combine, 6
	mov dil, sil
	mov sil, dl
	mov dl, cl
	mov cl, al
	call "arkoi_combine"
	# $66.0 @s32 = $79.0
	.loc 1 133 0
	# $80.0 @s32 = $52.0
	.loc 1 134 0
	mov ecx, r12d
	# $81.0 @s32 = $66.0
	# $82.0 @bool = neq @s32 $80.0, $81.0
	cmp ecx, eax
	setne al
	# if $82.0 then L164 else L165
	test al, al
	jnz .LL164
	jmp .LL165
.LL165:
	# $84.0 @s32 = $52.0
	.loc 1 136 0
	mov eax, r12d
	# $01.0 @s32 = $84.0
	# $01.1 @s32 = $01.0
	# goto L163
	jmp .LL163
.LL163:
	# $85.0 @s32 = $01.1
	# ret $85.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL164:
	# $83.0 @s32 = 0
	.loc 1 135 0
	mov eax, 0
	# $01.2 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.2
	# goto L163
	jmp .LL163
.size "arkoi_values_f32", .-"arkoi_values_f32"

.global "arkoi_combine"
.type "arkoi_combine", @function
"arkoi_combine":
	# $02.0 @bool = $less.0
	# $03.0 @bool = $less_equal.0
	# $04.0 @bool = $greater.0
	# $05.0 @bool = $greater_equal.0
	# $06.0 @bool = $equal.0
	# $07.0 @bool = $not_equal.0
	# $09.0 @s32 = 0
	.loc 1 139 0
	mov eax, 0
	# $08.0 @s32 = 0
	mov eax, 0
	# $10.0 @bool = $02.0
	.loc 1 140 0
	# if $10.0 then L169 else L170
	test dil, dil
	jnz .LL169
	jmp .LL170
.LL170:
	# $08.1 @s32 = $08.0
	# goto L171
	jmp .LL171
.LL171:
	# $15.0 @bool = $03.0
	.loc 1 142 0
	# if $15.0 then L174 else L175
	test sil, sil
	jnz .LL174
	jmp .LL175
.LL175:
	# $08.2 @s32 = $08.1
	# goto L176
	jmp .LL176
.LL176:
	# $20.0 @bool = $04.0
	.loc 1 144 0
	# if $20.0 then L179 else L180
	test dl, dl
	jnz .LL179
	jmp .LL180
.LL180:
	# $08.3 @s32 = $08.2
	# goto L181
	jmp .LL181
.LL181:
	# $25.0 @bool = $05.0
	.loc 1 146 0
	# if $25.0 then L184 else L185
	test cl, cl
	jnz .LL184
	jmp .LL185
.LL185:
	# $08.4 @s32 = $08.3
	mov ecx, eax
	# goto L186
	jmp .LL186
.LL186:
	# $30.0 @bool = $06.0
	.loc 1 148 0
	mov al, r8b
	# if $30.0 then L189 else L190
	test al, al
	jnz .LL189
	jmp .LL190
.LL190:
	# $08.5 @s32 = $08.4
	# goto L191
	jmp .LL191
.LL191:
	# $35.0 @bool = $07.0
	.loc 1 150 0
	mov al, r9b
	# if $35.0 then L194 else L195
	test al, al
	jnz .LL194
	jmp .LL195
.LL195:
	# $08.6 @s32 = $08.5
	mov eax, ecx
	# goto L196
	jmp .LL196
.LL196:
	# $40.0 @s32 = $08.6
	.loc 1 152 0
	# $01.0 @s32 = $40.0
	# $41.0 @s32 = $01.0
	# ret $41.0
	ret
.LL194:
	# $36.0 @s32 = $08.5
	.loc 1 151 0
	# $37.0 @s32 = 32
	mov eax, 32
	# $38.0 @s32 = add @s32 $36.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $39.0 @bool = status overflow $38.0
	seto cl
	# if $39.0 then L197 else L198
	test cl, cl
	jnz .LL197
	jmp .LL198
.LL198:
	# $08.7 @s32 = $38.0
	.loc 1 151 0
	# $08.6 @s32 = $08.7
	# goto L196
	jmp .LL196
.LL197:
	# stop "The sum doesn't fit into @s32"
	.loc 1 151 0
	lea rsi, QWORD PTR [rip + .Ltext126]
	mov rdx, 86
	jmp .Lstop
.LL189:
	# $31.0 @s32 = $08.4
	.loc 1 149 0
	# $32.0 @s32 = 16
	mov eax, 16
	# $33.0 @s32 = add @s32 $31.0, 16
	mov r10d, ecx
	add r10d, 16
	mov eax, r10d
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
	mov ecx, eax
	# goto L191
	jmp .LL191
.LL192:
	# stop "The sum doesn't fit into @s32"
	.loc 1 149 0
	lea rsi, QWORD PTR [rip + .Ltext127]
	mov rdx, 86
	jmp .Lstop
.LL184:
	# $26.0 @s32 = $08.3
	.loc 1 147 0
	# $27.0 @s32 = 8
	mov ecx, 8
	# $28.0 @s32 = add @s32 $26.0, 8
	mov r10d, eax
	add r10d, 8
	mov ecx, r10d
	# $29.0 @bool = status overflow $28.0
	seto al
	# if $29.0 then L187 else L188
	test al, al
	jnz .LL187
	jmp .LL188
.LL188:
	# $08.9 @s32 = $28.0
	.loc 1 147 0
	mov eax, ecx
	# $08.4 @s32 = $08.9
	mov ecx, eax
	# goto L186
	jmp .LL186
.LL187:
	# stop "The sum doesn't fit into @s32"
	.loc 1 147 0
	lea rsi, QWORD PTR [rip + .Ltext128]
	mov rdx, 86
	jmp .Lstop
.LL179:
	# $21.0 @s32 = $08.2
	.loc 1 145 0
	mov edx, eax
	# $22.0 @s32 = 4
	mov eax, 4
	# $23.0 @s32 = add @s32 $21.0, 4
	add edx, 4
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
	lea rsi, QWORD PTR [rip + .Ltext129]
	mov rdx, 86
	jmp .Lstop
.LL174:
	# $16.0 @s32 = $08.1
	.loc 1 143 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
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
	lea rsi, QWORD PTR [rip + .Ltext130]
	mov rdx, 86
	jmp .Lstop
.LL169:
	# $11.0 @s32 = 0
	.loc 1 141 0
	mov eax, 0
	# $12.0 @s32 = 1
	mov eax, 1
	# $13.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov edi, r10d
	# $14.0 @bool = status overflow $13.0
	seto al
	# if $14.0 then L172 else L173
	test al, al
	jnz .LL172
	jmp .LL173
.LL173:
	# $08.12 @s32 = $13.0
	.loc 1 141 0
	mov eax, edi
	# $08.1 @s32 = $08.12
	# goto L171
	jmp .LL171
.LL172:
	# stop "The sum doesn't fit into @s32"
	.loc 1 141 0
	lea rsi, QWORD PTR [rip + .Ltext131]
	mov rdx, 86
	jmp .Lstop
.size "arkoi_combine", .-"arkoi_combine"

.global "arkoi_loop_with_nan"
.type "arkoi_loop_with_nan", @function
"arkoi_loop_with_nan":
	# $02.0 @f64 = $value.0
	movsd xmm8, xmm0
	# $04.0 @s32 = 0
	.loc 1 155 0
	mov eax, 0
	# $03.0 @s32 = 0
	mov eax, 0
	# $03.1 @s32 = $03.0
	# $02.1 @f64 = $02.0
	movsd xmm9, xmm8
	# goto L201
	jmp .LL201
.LL201:
	# $05.0 @f64 = $02.1
	.loc 1 156 0
	movsd xmm12, xmm9
	# $06.0 @f64 = 10
	movsd xmm8, QWORD PTR [rip + .Lfloat132]
	# $07.0 @bool = lth @f64 $05.0, 10
	movsd xmm10, QWORD PTR [rip + .Lfloat133]
	ucomisd xmm10, xmm12
	seta cl
	# if $07.0 then L202 else L203
	test cl, cl
	jnz .LL202
	jmp .LL203
.LL203:
	# $19.0 @s32 = $03.1
	.loc 1 161 0
	# $01.0 @s32 = $19.0
	# $01.1 @s32 = $01.0
	# goto L200
	jmp .LL200
.LL200:
	# $20.0 @s32 = $01.1
	# ret $20.0
	ret
.LL202:
	# $08.0 @s32 = $03.1
	.loc 1 157 0
	# $09.0 @s32 = 1
	mov ecx, 1
	# $10.0 @s32 = add @s32 $08.0, 1
	mov r10d, eax
	add r10d, 1
	mov ecx, r10d
	# $11.0 @bool = status overflow $10.0
	seto al
	# if $11.0 then L204 else L205
	test al, al
	jnz .LL204
	jmp .LL205
.LL205:
	# $03.2 @s32 = $10.0
	.loc 1 157 0
	# $12.0 @f64 = $02.1
	.loc 1 158 0
	# $13.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat134]
	# $14.0 @f64 = add @f64 $12.0, 1
	movsd xmm10, xmm9
	addsd xmm10, QWORD PTR [rip + .Lfloat135]
	movsd xmm8, xmm10
	# $02.2 @f64 = $14.0
	# $15.0 @s32 = $03.2
	.loc 1 159 0
	mov edx, ecx
	# $16.0 @s32 = 3
	mov eax, 3
	# $17.0 @bool = equ @s32 $15.0, 3
	cmp edx, 3
	sete al
	# if $17.0 then L206 else L207
	test al, al
	jnz .LL206
	jmp .LL207
.LL207:
	# $03.1 @s32 = $03.2
	mov eax, ecx
	# $02.1 @f64 = $02.2
	movsd xmm9, xmm8
	# goto L201
	jmp .LL201
.LL206:
	# $18.0 @s32 = $03.2
	.loc 1 160 0
	mov eax, ecx
	# $01.2 @s32 = $18.0
	# $01.1 @s32 = $01.2
	# goto L200
	jmp .LL200
.LL204:
	# stop "The sum doesn't fit into @s32"
	.loc 1 157 0
	lea rsi, QWORD PTR [rip + .Ltext136]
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
	.Lfloat2: .double	1
	.Lfloat3: .double	2
	.Lfloat4: .double	2
	.Lfloat5: .double	2
	.Lfloat6: .double	2
	.Lfloat7: .double	2
	.Lfloat8: .double	2
	.Lfloat9: .double	1
	.Lfloat10: .double	2
	.Lfloat11: .double	1
	.Lfloat12: .double	0
	.Lfloat13: .double	-0
	.Lfloat14: .double	0
	.Lfloat15: .double	-0
	.Lfloat16: .double	0
	.Lfloat17: .double	0
	.Lfloat18: .double	1
	.Lfloat19: .double	1
	.Lfloat20: .double	1
	.Lfloat21: .double	0
	.Lfloat22: .double	0
	.Lfloat23: .double	1
	.Lfloat24: .double	0
	.Lfloat25: .double	0
	.Lfloat26: .double	0
	.Lfloat27: .double	0
	.Lfloat28: .double	1
	.Lfloat29: .double	2
	.Lfloat30: .double	1
	.Lfloat31: .double	2
	.Lfloat32: .double	2
	.Lfloat33: .double	2
	.Lfloat34: .double	2
	.Lfloat35: .double	2
	.Lfloat36: .double	2
	.Lfloat37: .double	1
	.Lfloat38: .double	2
	.Lfloat39: .double	1
	.Lfloat40: .double	0
	.Lfloat41: .double	-0
	.Lfloat42: .double	0
	.Lfloat43: .double	-0
	.Lfloat44: .double	0
	.Lfloat45: .double	0
	.Lfloat46: .double	1
	.Lfloat47: .double	1
	.Lfloat48: .double	1
	.Lfloat49: .double	0
	.Lfloat50: .double	0
	.Lfloat51: .double	1
	.Lfloat52: .double	0
	.Lfloat53: .double	0
	.Lfloat54: .double	0
	.Lfloat55: .double	0
	.Lfloat56: .float	1
	.Lfloat57: .float	2
	.Lfloat58: .float	1
	.Lfloat59: .float	2
	.Lfloat60: .float	2
	.Lfloat61: .float	2
	.Lfloat62: .float	2
	.Lfloat63: .float	2
	.Lfloat64: .float	2
	.Lfloat65: .float	1
	.Lfloat66: .float	2
	.Lfloat67: .float	1
	.Lfloat68: .float	0
	.Lfloat69: .float	-0
	.Lfloat70: .float	0
	.Lfloat71: .float	-0
	.Lfloat72: .float	0
	.Lfloat73: .float	0
	.Lfloat74: .float	1
	.Lfloat75: .float	1
	.Lfloat76: .float	1
	.Lfloat77: .float	0
	.Lfloat78: .float	0
	.Lfloat79: .float	1
	.Lfloat80: .float	0
	.Lfloat81: .float	0
	.Lfloat82: .float	0
	.Lfloat83: .float	0
	.Lfloat84: .float	1
	.Lfloat85: .float	2
	.Lfloat86: .float	1
	.Lfloat87: .float	2
	.Lfloat88: .float	2
	.Lfloat89: .float	2
	.Lfloat90: .float	2
	.Lfloat91: .float	2
	.Lfloat92: .float	2
	.Lfloat93: .float	1
	.Lfloat94: .float	2
	.Lfloat95: .float	1
	.Lfloat96: .float	0
	.Lfloat97: .float	-0
	.Lfloat98: .float	0
	.Lfloat99: .float	-0
	.Lfloat100: .float	0
	.Lfloat101: .float	0
	.Lfloat102: .float	1
	.Lfloat103: .float	1
	.Lfloat104: .float	1
	.Lfloat105: .float	0
	.Lfloat106: .float	0
	.Lfloat107: .float	1
	.Lfloat108: .float	0
	.Lfloat109: .float	0
	.Lfloat110: .float	0
	.Lfloat111: .float	0
	.Lfloat112: .double	0
	.Lfloat113: .double	0
	.Lfloat132: .double	10
	.Lfloat133: .double	10
	.Lfloat134: .double	1
	.Lfloat135: .double	1
.section .rodata
	.Ltext114: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:78:16: The sum doesn't fit into @s32\012"
	.Ltext115: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:76:16: The sum doesn't fit into @s32\012"
	.Ltext116: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:74:16: The sum doesn't fit into @s32\012"
	.Ltext117: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:72:16: The sum doesn't fit into @s32\012"
	.Ltext118: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:70:16: The sum doesn't fit into @s32\012"
	.Ltext119: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:68:16: The sum doesn't fit into @s32\012"
	.Ltext120: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:116:16: The sum doesn't fit into @s32\012"
	.Ltext121: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:114:16: The sum doesn't fit into @s32\012"
	.Ltext122: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:112:16: The sum doesn't fit into @s32\012"
	.Ltext123: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:110:16: The sum doesn't fit into @s32\012"
	.Ltext124: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:108:16: The sum doesn't fit into @s32\012"
	.Ltext125: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:106:16: The sum doesn't fit into @s32\012"
	.Ltext126: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:151:16: The sum doesn't fit into @s32\012"
	.Ltext127: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:149:16: The sum doesn't fit into @s32\012"
	.Ltext128: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:147:16: The sum doesn't fit into @s32\012"
	.Ltext129: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:145:16: The sum doesn't fit into @s32\012"
	.Ltext130: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:143:16: The sum doesn't fit into @s32\012"
	.Ltext131: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:141:16: The sum doesn't fit into @s32\012"
	.Ltext136: .string	"arkoi_language/e2e/programs/nan_comparisons.ark:157:17: The sum doesn't fit into @s32\012"
