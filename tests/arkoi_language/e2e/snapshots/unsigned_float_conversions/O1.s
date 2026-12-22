.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/unsigned_float_conversions.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] u32_to_float, 0
	.loc 1 2 0
	call "arkoi_u32_to_float"
	# $04.0 @bool = neq @s32 $02.0, 0
	.loc 1 2 0
	cmp eax, 0
	setne al
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s32 = call[arkoi] u64_to_float, 0
	.loc 1 4 0
	call "arkoi_u64_to_float"
	# $08.0 @bool = neq @s32 $06.0, 0
	.loc 1 4 0
	cmp eax, 0
	setne al
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s32 = call[arkoi] float_to_u32, 0
	.loc 1 6 0
	call "arkoi_float_to_u32"
	# $12.0 @bool = neq @s32 $10.0, 0
	.loc 1 6 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $14.0 @s32 = call[arkoi] float_to_u64, 0
	.loc 1 8 0
	call "arkoi_float_to_u64"
	# $16.0 @bool = neq @s32 $14.0, 0
	.loc 1 8 0
	cmp eax, 0
	setne al
	# if $16.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# $01.0 @s32 = 0
	.loc 1 10 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.4
	leave
	ret
.LL11:
	# $17.0 @s32 = call[arkoi] float_to_u64, 0
	.loc 1 9 0
	call "arkoi_float_to_u64"
	# $01.1 @s32 = $17.0
	.loc 1 9 0
	# $01.4 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL8:
	# $13.0 @s32 = call[arkoi] float_to_u32, 0
	.loc 1 7 0
	call "arkoi_float_to_u32"
	# $01.2 @s32 = $13.0
	.loc 1 7 0
	# $01.4 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] u64_to_float, 0
	.loc 1 5 0
	call "arkoi_u64_to_float"
	# $01.3 @s32 = $09.0
	.loc 1 5 0
	# $01.4 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] u32_to_float, 0
	.loc 1 3 0
	call "arkoi_u32_to_float"
	# $01.5 @s32 = $05.0
	.loc 1 3 0
	# $01.4 @s32 = $01.5
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_u32_to_float"
.type "arkoi_u32_to_float", @function
"arkoi_u32_to_float":
	# $02.0 @u32 = 4000000000
	.loc 1 14 0
	mov ecx, 4000000000
	# $09.0 @bool = neq @f64 4e+09, 4e+09
	.loc 1 16 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat1]
	setne al
	setp r10b
	or al, r10b
	# if $09.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $13.0 @f32 = cast @u32 $02.0
	.loc 1 18 0
	mov r10d, ecx
	cvtsi2ss xmm10, r10
	movss xmm8, xmm10
	# $16.0 @bool = neq @f32 $13.0, 4e+09
	.loc 1 19 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat2]
	setne al
	setp r10b
	or al, r10b
	# if $16.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# goto L21
	jmp .LL21
.LL21:
	# $25.0 @bool = neq @f64 4294967295, 4294967295
	.loc 1 23 0
	movsd xmm10, QWORD PTR [rip + .Lfloat3]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat4]
	setne al
	setp r10b
	or al, r10b
	# if $25.0 then L22 else L23
	test al, al
	jnz .LL22
	jmp .LL23
.LL23:
	# $01.0 @s32 = 0
	.loc 1 25 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L15
	jmp .LL15
.LL15:
	# ret $01.3
	ret
.LL22:
	# $01.1 @s32 = 3
	.loc 1 24 0
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L15
	jmp .LL15
.LL19:
	# $01.2 @s32 = 2
	.loc 1 20 0
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L15
	jmp .LL15
.LL16:
	# $01.4 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L15
	jmp .LL15
.size "arkoi_u32_to_float", .-"arkoi_u32_to_float"

.global "arkoi_u64_to_float"
.type "arkoi_u64_to_float", @function
"arkoi_u64_to_float":
	# $09.0 @bool = neq @f64 5, 5
	.loc 1 30 0
	movsd xmm10, QWORD PTR [rip + .Lfloat5]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat6]
	setne al
	setp r10b
	or al, r10b
	# if $09.0 then L27 else L28
	test al, al
	jnz .LL27
	jmp .LL28
.LL28:
	# goto L29
	jmp .LL29
.LL29:
	# $11.0 @u64 = 18446744073709551615
	.loc 1 32 0
	mov rax, 18446744073709551615
	# $18.0 @bool = neq @f64 18446744073709551616, 18446744073709551616
	.loc 1 34 0
	movsd xmm10, QWORD PTR [rip + .Lfloat7]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat8]
	setne cl
	setp r10b
	or cl, r10b
	# if $18.0 then L30 else L31
	test cl, cl
	jnz .LL30
	jmp .LL31
.LL31:
	# goto L32
	jmp .LL32
.LL32:
	# $22.0 @f32 = cast @u64 $11.0
	.loc 1 36 0
	mov r10, rax
	test r10, r10
	js .L0
	cvtsi2ss xmm10, r10
	jmp .L1
.L0:
	mov r11, r10
	shr r11, 1
	and r10, 1
	or r11, r10
	cvtsi2ss xmm10, r11
	addss xmm10, xmm10
.L1:
	movss xmm8, xmm10
	# $25.0 @bool = neq @f32 $22.0, 1.8446744e+19
	.loc 1 37 0
	ucomiss xmm8, DWORD PTR [rip + .Lfloat9]
	setne al
	setp r10b
	or al, r10b
	# if $25.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# goto L35
	jmp .LL35
.LL35:
	# $34.0 @bool = neq @f64 9223372036854777856, 9223372036854777856
	.loc 1 42 0
	movsd xmm10, QWORD PTR [rip + .Lfloat10]
	ucomisd xmm10, QWORD PTR [rip + .Lfloat11]
	setne al
	setp r10b
	or al, r10b
	# if $34.0 then L36 else L37
	test al, al
	jnz .LL36
	jmp .LL37
.LL37:
	# goto L38
	jmp .LL38
.LL38:
	# $43.0 @bool = neq @f32 9.223373e+18, 9.223373e+18
	.loc 1 46 0
	movss xmm10, DWORD PTR [rip + .Lfloat12]
	ucomiss xmm10, DWORD PTR [rip + .Lfloat13]
	setne al
	setp r10b
	or al, r10b
	# if $43.0 then L39 else L40
	test al, al
	jnz .LL39
	jmp .LL40
.LL40:
	# $01.0 @s32 = 0
	.loc 1 48 0
	mov eax, 0
	# $01.5 @s32 = $01.0
	# goto L26
	jmp .LL26
.LL26:
	# ret $01.5
	ret
.LL39:
	# $01.1 @s32 = 8
	.loc 1 47 0
	mov eax, 8
	# $01.5 @s32 = $01.1
	# goto L26
	jmp .LL26
.LL36:
	# $01.2 @s32 = 7
	.loc 1 43 0
	mov eax, 7
	# $01.5 @s32 = $01.2
	# goto L26
	jmp .LL26
.LL33:
	# $01.3 @s32 = 6
	.loc 1 38 0
	mov eax, 6
	# $01.5 @s32 = $01.3
	# goto L26
	jmp .LL26
.LL30:
	# $01.4 @s32 = 5
	.loc 1 35 0
	mov eax, 5
	# $01.5 @s32 = $01.4
	# goto L26
	jmp .LL26
.LL27:
	# $01.6 @s32 = 4
	.loc 1 31 0
	mov eax, 4
	# $01.5 @s32 = $01.6
	# goto L26
	jmp .LL26
.size "arkoi_u64_to_float", .-"arkoi_u64_to_float"

.global "arkoi_float_to_u32"
.type "arkoi_float_to_u32", @function
"arkoi_float_to_u32":
	# $09.0 @bool = neq @u32 4000000000, 4000000000
	.loc 1 53 0
	mov r10d, 4000000000
	cmp r10d, 4000000000
	setne al
	# if $09.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $18.0 @bool = neq @u32 4000000000, 4000000000
	.loc 1 57 0
	mov r10d, 4000000000
	cmp r10d, 4000000000
	setne al
	# if $18.0 then L47 else L48
	test al, al
	jnz .LL47
	jmp .LL48
.LL48:
	# $01.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $01.2 @s32 = $01.0
	# goto L43
	jmp .LL43
.LL43:
	# ret $01.2
	ret
.LL47:
	# $01.1 @s32 = 10
	.loc 1 58 0
	mov eax, 10
	# $01.2 @s32 = $01.1
	# goto L43
	jmp .LL43
.LL44:
	# $01.3 @s32 = 9
	.loc 1 54 0
	mov eax, 9
	# $01.2 @s32 = $01.3
	# goto L43
	jmp .LL43
.size "arkoi_float_to_u32", .-"arkoi_float_to_u32"

.global "arkoi_float_to_u64"
.type "arkoi_float_to_u64", @function
"arkoi_float_to_u64":
	# $09.0 @bool = neq @u64 5, 5
	.loc 1 65 0
	mov r10, 5
	cmp r10, 5
	setne al
	# if $09.0 then L52 else L53
	test al, al
	jnz .LL52
	jmp .LL53
.LL53:
	# goto L54
	jmp .LL54
.LL54:
	# $18.0 @bool = neq @u64 9223372036854775808, 9223372036854775808
	.loc 1 69 0
	mov r10, 9223372036854775808
	mov r11, 9223372036854775808
	cmp r10, r11
	setne al
	# if $18.0 then L55 else L56
	test al, al
	jnz .LL55
	jmp .LL56
.LL56:
	# goto L57
	jmp .LL57
.LL57:
	# $27.0 @bool = neq @u64 18446744073709549568, 18446744073709549568
	.loc 1 73 0
	mov r10, 18446744073709549568
	cmp r10, 18446744073709549568
	setne al
	# if $27.0 then L58 else L59
	test al, al
	jnz .LL58
	jmp .LL59
.LL59:
	# goto L60
	jmp .LL60
.LL60:
	# $36.0 @bool = neq @u64 13835058055282163712, 13835058055282163712
	.loc 1 77 0
	mov r10, 13835058055282163712
	mov r11, 13835058055282163712
	cmp r10, r11
	setne al
	# if $36.0 then L61 else L62
	test al, al
	jnz .LL61
	jmp .LL62
.LL62:
	# $01.0 @s32 = 0
	.loc 1 79 0
	mov eax, 0
	# $01.4 @s32 = $01.0
	# goto L51
	jmp .LL51
.LL51:
	# ret $01.4
	ret
.LL61:
	# $01.1 @s32 = 14
	.loc 1 78 0
	mov eax, 14
	# $01.4 @s32 = $01.1
	# goto L51
	jmp .LL51
.LL58:
	# $01.2 @s32 = 13
	.loc 1 74 0
	mov eax, 13
	# $01.4 @s32 = $01.2
	# goto L51
	jmp .LL51
.LL55:
	# $01.3 @s32 = 12
	.loc 1 70 0
	mov eax, 12
	# $01.4 @s32 = $01.3
	# goto L51
	jmp .LL51
.LL52:
	# $01.5 @s32 = 11
	.loc 1 66 0
	mov eax, 11
	# $01.4 @s32 = $01.5
	# goto L51
	jmp .LL51
.size "arkoi_float_to_u64", .-"arkoi_float_to_u64"

.section .data
	.Lfloat0: .double	4e+09
	.Lfloat1: .double	4e+09
	.Lfloat2: .float	4e+09
	.Lfloat3: .double	4294967295
	.Lfloat4: .double	4294967295
	.Lfloat5: .double	5
	.Lfloat6: .double	5
	.Lfloat7: .double	18446744073709551616
	.Lfloat8: .double	18446744073709551616
	.Lfloat9: .float	1.8446744e+19
	.Lfloat10: .double	9223372036854777856
	.Lfloat11: .double	9223372036854777856
	.Lfloat12: .float	9.223373e+18
	.Lfloat13: .float	9.223373e+18
