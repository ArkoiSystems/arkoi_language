.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/signed_with_u64.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s64 = -9223372036854775808
	.loc 1 4 0
	mov rax, -9223372036854775808
	# $03.0 @u64 = 0
	mov rax, 0
	# arg @s64 -9223372036854775808
	# arg @u64 0
	# $06.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, -9223372036854775808
	mov rsi, 0
	call "arkoi_mask_s64_u64"
	mov ecx, eax
	# $07.0 @s32 = 35
	.loc 1 4 0
	mov eax, 35
	# $08.0 @bool = neq @s32 $06.0, 35
	cmp ecx, 35
	# if $08.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @s64 = -1
	.loc 1 6 0
	mov rax, -1
	# $11.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# arg @s64 -1
	# arg @u64 18446744073709551615
	# $14.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, -1
	mov rsi, 18446744073709551615
	call "arkoi_mask_s64_u64"
	# $15.0 @s32 = 35
	.loc 1 6 0
	mov ecx, 35
	# $16.0 @bool = neq @s32 $14.0, 35
	cmp eax, 35
	# if $16.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $18.0 @s64 = 0
	.loc 1 8 0
	mov rax, 0
	# $19.0 @u64 = 0
	mov rax, 0
	# arg @s64 0
	# arg @u64 0
	# $22.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, 0
	mov rsi, 0
	call "arkoi_mask_s64_u64"
	mov ecx, eax
	# $23.0 @s32 = 26
	.loc 1 8 0
	mov eax, 26
	# $24.0 @bool = neq @s32 $22.0, 26
	cmp ecx, 26
	# if $24.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $26.0 @s64 = 9223372036854775807
	.loc 1 10 0
	mov rax, 9223372036854775807
	# $27.0 @u64 = 9223372036854775807
	mov rax, 9223372036854775807
	# arg @s64 9223372036854775807
	# arg @u64 9223372036854775807
	# $30.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, 9223372036854775807
	mov rsi, 9223372036854775807
	call "arkoi_mask_s64_u64"
	mov ecx, eax
	# $31.0 @s32 = 26
	.loc 1 10 0
	mov eax, 26
	# $32.0 @bool = neq @s32 $30.0, 26
	cmp ecx, 26
	# if $32.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $34.0 @s64 = 9223372036854775807
	.loc 1 12 0
	mov rax, 9223372036854775807
	# $35.0 @u64 = 9223372036854775808
	mov rax, 9223372036854775808
	# arg @s64 9223372036854775807
	# arg @u64 9223372036854775808
	# $38.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, 9223372036854775807
	mov rsi, 9223372036854775808
	call "arkoi_mask_s64_u64"
	mov ecx, eax
	# $39.0 @s32 = 35
	.loc 1 12 0
	mov eax, 35
	# $40.0 @bool = neq @s32 $38.0, 35
	cmp ecx, 35
	# if $40.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $42.0 @s64 = 5
	.loc 1 14 0
	mov rax, 5
	# $43.0 @u64 = 3
	mov rax, 3
	# arg @s64 5
	# arg @u64 3
	# $46.0 @s32 = call[arkoi] mask_s64_u64, 2
	mov rdi, 5
	mov rsi, 3
	call "arkoi_mask_s64_u64"
	mov ecx, eax
	# $47.0 @s32 = 44
	.loc 1 14 0
	mov eax, 44
	# $48.0 @bool = neq @s32 $46.0, 44
	cmp ecx, 44
	# if $48.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $50.0 @u64 = 18446744073709551615
	.loc 1 16 0
	mov rax, 18446744073709551615
	# $51.0 @s64 = -1
	mov rax, -1
	# arg @u64 18446744073709551615
	# arg @s64 -1
	# $54.0 @s32 = call[arkoi] mask_u64_s64, 2
	mov rdi, 18446744073709551615
	mov rsi, -1
	call "arkoi_mask_u64_s64"
	mov ecx, eax
	# $55.0 @s32 = 44
	.loc 1 16 0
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
	# $58.0 @u64 = 0
	.loc 1 18 0
	mov rax, 0
	# $59.0 @s64 = -9223372036854775808
	mov rax, -9223372036854775808
	# arg @u64 0
	# arg @s64 -9223372036854775808
	# $62.0 @s32 = call[arkoi] mask_u64_s64, 2
	mov rdi, 0
	mov rsi, -9223372036854775808
	call "arkoi_mask_u64_s64"
	# $63.0 @s32 = 44
	.loc 1 18 0
	mov ecx, 44
	# $64.0 @bool = neq @s32 $62.0, 44
	cmp eax, 44
	# if $64.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $66.0 @u64 = 9223372036854775808
	.loc 1 20 0
	mov rax, 9223372036854775808
	# $67.0 @s64 = 9223372036854775807
	mov rax, 9223372036854775807
	# arg @u64 9223372036854775808
	# arg @s64 9223372036854775807
	# $70.0 @s32 = call[arkoi] mask_u64_s64, 2
	mov rdi, 9223372036854775808
	mov rsi, 9223372036854775807
	call "arkoi_mask_u64_s64"
	mov ecx, eax
	# $71.0 @s32 = 44
	.loc 1 20 0
	mov eax, 44
	# $72.0 @bool = neq @s32 $70.0, 44
	cmp ecx, 44
	# if $72.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $74.0 @u64 = 7
	.loc 1 22 0
	mov rax, 7
	# $75.0 @s64 = 7
	mov rax, 7
	# arg @u64 7
	# arg @s64 7
	# $78.0 @s32 = call[arkoi] mask_u64_s64, 2
	mov rdi, 7
	mov rsi, 7
	call "arkoi_mask_u64_s64"
	# $79.0 @s32 = 26
	.loc 1 22 0
	mov ecx, 26
	# $80.0 @bool = neq @s32 $78.0, 26
	cmp eax, 26
	# if $80.0 then L29 else L30
	jne .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $82.0 @u64 = 3
	.loc 1 24 0
	mov rax, 3
	# $83.0 @s64 = 5
	mov rax, 5
	# arg @u64 3
	# arg @s64 5
	# $86.0 @s32 = call[arkoi] mask_u64_s64, 2
	mov rdi, 3
	mov rsi, 5
	call "arkoi_mask_u64_s64"
	mov ecx, eax
	# $87.0 @s32 = 35
	.loc 1 24 0
	mov eax, 35
	# $88.0 @bool = neq @s32 $86.0, 35
	cmp ecx, 35
	# if $88.0 then L32 else L33
	jne .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $90.0 @s8 = -1
	.loc 1 26 0
	mov al, -1
	# $91.0 @u64 = 255
	mov rax, 255
	# arg @s32 -1
	# arg @u64 255
	# $94.0 @s32 = call[arkoi] mask_s8_u64, 2
	mov dil, -1
	mov rsi, 255
	call "arkoi_mask_s8_u64"
	mov ecx, eax
	# $95.0 @s32 = 35
	.loc 1 26 0
	mov eax, 35
	# $96.0 @bool = neq @s32 $94.0, 35
	cmp ecx, 35
	# if $96.0 then L35 else L36
	jne .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $98.0 @s8 = -128
	.loc 1 28 0
	mov al, -128
	# $99.0 @u64 = 0
	mov rax, 0
	# arg @s32 -128
	# arg @u64 0
	# $102.0 @s32 = call[arkoi] mask_s8_u64, 2
	mov dil, -128
	mov rsi, 0
	call "arkoi_mask_s8_u64"
	# $103.0 @s32 = 35
	.loc 1 28 0
	mov ecx, 35
	# $104.0 @bool = neq @s32 $102.0, 35
	cmp eax, 35
	# if $104.0 then L38 else L39
	jne .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $106.0 @s8 = 127
	.loc 1 30 0
	mov al, 127
	# $107.0 @u64 = 127
	mov rax, 127
	# arg @s32 127
	# arg @u64 127
	# $110.0 @s32 = call[arkoi] mask_s8_u64, 2
	mov dil, 127
	mov rsi, 127
	call "arkoi_mask_s8_u64"
	mov ecx, eax
	# $111.0 @s32 = 26
	.loc 1 30 0
	mov eax, 26
	# $112.0 @bool = neq @s32 $110.0, 26
	cmp ecx, 26
	# if $112.0 then L41 else L42
	jne .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $114.0 @s8 = 127
	.loc 1 32 0
	mov al, 127
	# $115.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# arg @s32 127
	# arg @u64 18446744073709551615
	# $118.0 @s32 = call[arkoi] mask_s8_u64, 2
	mov dil, 127
	mov rsi, 18446744073709551615
	call "arkoi_mask_s8_u64"
	# $119.0 @s32 = 35
	.loc 1 32 0
	mov ecx, 35
	# $120.0 @bool = neq @s32 $118.0, 35
	cmp eax, 35
	# if $120.0 then L44 else L45
	jne .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $122.0 @s32 = -1
	.loc 1 34 0
	mov eax, -1
	# $123.0 @u64 = 4294967295
	mov rax, 4294967295
	# arg @s32 -1
	# arg @u64 4294967295
	# $126.0 @s32 = call[arkoi] mask_s32_u64, 2
	mov edi, -1
	mov rsi, 4294967295
	call "arkoi_mask_s32_u64"
	mov ecx, eax
	# $127.0 @s32 = 35
	.loc 1 34 0
	mov eax, 35
	# $128.0 @bool = neq @s32 $126.0, 35
	cmp ecx, 35
	# if $128.0 then L47 else L48
	jne .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $130.0 @s32 = 2147483647
	.loc 1 36 0
	mov eax, 2147483647
	# $131.0 @u64 = 2147483647
	mov rax, 2147483647
	# arg @s32 2147483647
	# arg @u64 2147483647
	# $134.0 @s32 = call[arkoi] mask_s32_u64, 2
	mov edi, 2147483647
	mov rsi, 2147483647
	call "arkoi_mask_s32_u64"
	# $135.0 @s32 = 26
	.loc 1 36 0
	mov ecx, 26
	# $136.0 @bool = neq @s32 $134.0, 26
	cmp eax, 26
	# if $136.0 then L50 else L51
	jne .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $138.0 @s32 = 2147483647
	.loc 1 38 0
	mov eax, 2147483647
	# $139.0 @u64 = 0
	mov rax, 0
	# arg @s32 2147483647
	# arg @u64 0
	# $142.0 @s32 = call[arkoi] mask_s32_u64, 2
	mov edi, 2147483647
	mov rsi, 0
	call "arkoi_mask_s32_u64"
	mov ecx, eax
	# $143.0 @s32 = 44
	.loc 1 38 0
	mov eax, 44
	# $144.0 @bool = neq @s32 $142.0, 44
	cmp ecx, 44
	# if $144.0 then L53 else L54
	jne .LL53
	jmp .LL54
.LL54:
	# $146.0 @s32 = 0
	.loc 1 40 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.18 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $147.0 @s32 = $01.18
	# ret $147.0
	leave
	ret
.LL53:
	# $145.0 @s32 = 18
	.loc 1 39 0
	mov eax, 18
	# $01.1 @s32 = 18
	mov eax, 18
	# $01.18 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL50:
	# $137.0 @s32 = 17
	.loc 1 37 0
	mov eax, 17
	# $01.2 @s32 = 17
	mov eax, 17
	# $01.18 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL47:
	# $129.0 @s32 = 16
	.loc 1 35 0
	mov eax, 16
	# $01.3 @s32 = 16
	mov eax, 16
	# $01.18 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL44:
	# $121.0 @s32 = 15
	.loc 1 33 0
	mov eax, 15
	# $01.4 @s32 = 15
	mov eax, 15
	# $01.18 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL41:
	# $113.0 @s32 = 14
	.loc 1 31 0
	mov eax, 14
	# $01.5 @s32 = 14
	mov eax, 14
	# $01.18 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL38:
	# $105.0 @s32 = 13
	.loc 1 29 0
	mov eax, 13
	# $01.6 @s32 = 13
	mov eax, 13
	# $01.18 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL35:
	# $97.0 @s32 = 12
	.loc 1 27 0
	mov eax, 12
	# $01.7 @s32 = 12
	mov eax, 12
	# $01.18 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL32:
	# $89.0 @s32 = 11
	.loc 1 25 0
	mov eax, 11
	# $01.8 @s32 = 11
	mov eax, 11
	# $01.18 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL29:
	# $81.0 @s32 = 10
	.loc 1 23 0
	mov eax, 10
	# $01.9 @s32 = 10
	mov eax, 10
	# $01.18 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL26:
	# $73.0 @s32 = 9
	.loc 1 21 0
	mov eax, 9
	# $01.10 @s32 = 9
	mov eax, 9
	# $01.18 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL23:
	# $65.0 @s32 = 8
	.loc 1 19 0
	mov eax, 8
	# $01.11 @s32 = 8
	mov eax, 8
	# $01.18 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL20:
	# $57.0 @s32 = 7
	.loc 1 17 0
	mov eax, 7
	# $01.12 @s32 = 7
	mov eax, 7
	# $01.18 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL17:
	# $49.0 @s32 = 6
	.loc 1 15 0
	mov eax, 6
	# $01.13 @s32 = 6
	mov eax, 6
	# $01.18 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL14:
	# $41.0 @s32 = 5
	.loc 1 13 0
	mov eax, 5
	# $01.14 @s32 = 5
	mov eax, 5
	# $01.18 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL11:
	# $33.0 @s32 = 4
	.loc 1 11 0
	mov eax, 4
	# $01.15 @s32 = 4
	mov eax, 4
	# $01.18 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL8:
	# $25.0 @s32 = 3
	.loc 1 9 0
	mov eax, 3
	# $01.16 @s32 = 3
	mov eax, 3
	# $01.18 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL5:
	# $17.0 @s32 = 2
	.loc 1 7 0
	mov eax, 2
	# $01.17 @s32 = 2
	mov eax, 2
	# $01.18 @s32 = $01.17
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 5 0
	mov eax, 1
	# $01.19 @s32 = 1
	mov eax, 1
	# $01.18 @s32 = $01.19
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_mask_s64_u64"
.type "arkoi_mask_s64_u64", @function
"arkoi_mask_s64_u64":
	# $02.0 @s64 = $a.0
	mov rcx, rdi
	# $03.0 @u64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 43 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov esi, 0
	# $06.0 @s64 = $02.0
	.loc 1 44 0
	mov rdi, rcx
	# $07.0 @u64 = $03.0
	mov rax, rdx
	# $09.0 @bool = lth @s64 $06.0, 0
	cmp rdi, 0
	# if $09.0 then L62 else L63
	jl .LL62
	jmp .LL63
.LL63:
	# $10.0 @u64 = cast @s64 $06.0
	.loc 1 44 0
	mov r10, rdi
	mov rdi, r10
	# $11.0 @bool = lth @u64 $10.0, $07.0
	cmp rdi, rax
	setb al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L61
	jmp .LL61
.LL61:
	# $12.0 @bool = $08.1
	.loc 1 44 0
	# if $12.0 then L58 else L59
	test al, al
	jne .LL58
	jmp .LL59
.LL59:
	# $04.1 @s32 = $04.0
	# goto L60
	jmp .LL60
.LL60:
	# $17.0 @s64 = $02.0
	.loc 1 46 0
	mov rdi, rcx
	# $18.0 @u64 = $03.0
	mov r8, rdx
	# $20.0 @bool = lth @s64 $17.0, 0
	cmp rdi, 0
	# if $20.0 then L70 else L71
	jl .LL70
	jmp .LL71
.LL71:
	# $21.0 @u64 = cast @s64 $17.0
	.loc 1 46 0
	mov r10, rdi
	mov rax, r10
	# $22.0 @bool = loe @u64 $21.0, $18.0
	cmp rax, r8
	setbe al
	# $19.0 @bool = $22.0
	# $19.1 @bool = $19.0
	# goto L69
	jmp .LL69
.LL69:
	# $23.0 @bool = $19.1
	.loc 1 46 0
	# if $23.0 then L66 else L67
	test al, al
	jne .LL66
	jmp .LL67
.LL67:
	# $04.2 @s32 = $04.1
	mov edi, esi
	# goto L68
	jmp .LL68
.LL68:
	# $28.0 @s64 = $02.0
	.loc 1 48 0
	mov rsi, rcx
	# $29.0 @u64 = $03.0
	mov rax, rdx
	# $31.0 @bool = lth @s64 $28.0, 0
	cmp rsi, 0
	# if $31.0 then L78 else L79
	jl .LL78
	jmp .LL79
.LL79:
	# $32.0 @u64 = cast @s64 $28.0
	.loc 1 48 0
	mov r10, rsi
	mov rsi, r10
	# $33.0 @bool = gth @u64 $32.0, $29.0
	cmp rsi, rax
	seta al
	# $30.0 @bool = $33.0
	# $30.1 @bool = $30.0
	# goto L77
	jmp .LL77
.LL77:
	# $34.0 @bool = $30.1
	.loc 1 48 0
	# if $34.0 then L74 else L75
	test al, al
	jne .LL74
	jmp .LL75
.LL75:
	# $04.3 @s32 = $04.2
	mov eax, edi
	# goto L76
	jmp .LL76
.LL76:
	# $39.0 @s64 = $02.0
	.loc 1 50 0
	mov rdi, rcx
	# $40.0 @u64 = $03.0
	mov rsi, rdx
	# $42.0 @bool = lth @s64 $39.0, 0
	cmp rdi, 0
	# if $42.0 then L86 else L87
	jl .LL86
	jmp .LL87
.LL87:
	# $43.0 @u64 = cast @s64 $39.0
	.loc 1 50 0
	mov r10, rdi
	mov rdi, r10
	# $44.0 @bool = goe @u64 $43.0, $40.0
	cmp rdi, rsi
	setae sil
	# $41.0 @bool = $44.0
	# $41.1 @bool = $41.0
	# goto L85
	jmp .LL85
.LL85:
	# $45.0 @bool = $41.1
	.loc 1 50 0
	# if $45.0 then L82 else L83
	test sil, sil
	jne .LL82
	jmp .LL83
.LL83:
	# $04.4 @s32 = $04.3
	mov esi, eax
	# goto L84
	jmp .LL84
.LL84:
	# $50.0 @s64 = $02.0
	.loc 1 52 0
	mov r8, rcx
	# $51.0 @u64 = $03.0
	mov rax, rdx
	# $53.0 @bool = lth @s64 $50.0, 0
	cmp r8, 0
	# if $53.0 then L94 else L95
	jl .LL94
	jmp .LL95
.LL95:
	# $54.0 @u64 = cast @s64 $50.0
	.loc 1 52 0
	mov r10, r8
	mov rdi, r10
	# $55.0 @bool = equ @u64 $54.0, $51.0
	cmp rdi, rax
	sete al
	# $52.0 @bool = $55.0
	# $52.1 @bool = $52.0
	# goto L93
	jmp .LL93
.LL93:
	# $56.0 @bool = $52.1
	.loc 1 52 0
	# if $56.0 then L90 else L91
	test al, al
	jne .LL90
	jmp .LL91
.LL91:
	# $04.5 @s32 = $04.4
	# goto L92
	jmp .LL92
.LL92:
	# $61.0 @s64 = $02.0
	.loc 1 54 0
	mov rax, rcx
	# $62.0 @u64 = $03.0
	mov rcx, rdx
	# $64.0 @bool = lth @s64 $61.0, 0
	cmp rax, 0
	# if $64.0 then L102 else L103
	jl .LL102
	jmp .LL103
.LL103:
	# $65.0 @u64 = cast @s64 $61.0
	.loc 1 54 0
	mov r10, rax
	mov rax, r10
	# $66.0 @bool = neq @u64 $65.0, $62.0
	cmp rax, rcx
	setne al
	# $63.0 @bool = $66.0
	# $63.1 @bool = $63.0
	# goto L101
	jmp .LL101
.LL101:
	# $67.0 @bool = $63.1
	.loc 1 54 0
	# if $67.0 then L98 else L99
	test al, al
	jne .LL98
	jmp .LL99
.LL99:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L100
	jmp .LL100
.LL100:
	# $72.0 @s32 = $04.6
	.loc 1 56 0
	# $01.0 @s32 = $72.0
	# $73.0 @s32 = $01.0
	# ret $73.0
	ret
.LL98:
	# $68.0 @s32 = $04.5
	.loc 1 55 0
	mov ecx, esi
	# $69.0 @s32 = 32
	mov eax, 32
	# $70.0 @s32 = add @s32 $68.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L104 else L105
	jo .LL104
	jmp .LL105
.LL105:
	# $04.7 @s32 = $70.0
	.loc 1 55 0
	# $04.6 @s32 = $04.7
	# goto L100
	jmp .LL100
.LL104:
	# stop "The sum doesn't fit into @s32"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 85
	jmp .Lstop
.LL102:
	# $63.2 @bool = 1
	.loc 1 54 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L101
	jmp .LL101
.LL90:
	# $57.0 @s32 = $04.4
	.loc 1 53 0
	# $58.0 @s32 = 16
	mov eax, 16
	# $59.0 @s32 = add @s32 $57.0, 16
	add esi, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L96 else L97
	jo .LL96
	jmp .LL97
.LL97:
	# $04.8 @s32 = $59.0
	.loc 1 53 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L92
	jmp .LL92
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 85
	jmp .Lstop
.LL94:
	# $52.2 @bool = 0
	.loc 1 52 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L93
	jmp .LL93
.LL82:
	# $46.0 @s32 = $04.3
	.loc 1 51 0
	# $47.0 @s32 = 8
	mov esi, 8
	# $48.0 @s32 = add @s32 $46.0, 8
	add eax, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L88 else L89
	jo .LL88
	jmp .LL89
.LL89:
	# $04.9 @s32 = $48.0
	.loc 1 51 0
	# $04.4 @s32 = $04.9
	mov esi, eax
	# goto L84
	jmp .LL84
.LL88:
	# stop "The sum doesn't fit into @s32"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 85
	jmp .Lstop
.LL86:
	# $41.2 @bool = 0
	.loc 1 50 0
	mov sil, 0
	# $41.1 @bool = $41.2
	# goto L85
	jmp .LL85
.LL74:
	# $35.0 @s32 = $04.2
	.loc 1 49 0
	mov eax, edi
	# $36.0 @s32 = 4
	mov esi, 4
	# $37.0 @s32 = add @s32 $35.0, 4
	add eax, 4
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L80 else L81
	jo .LL80
	jmp .LL81
.LL81:
	# $04.10 @s32 = $37.0
	.loc 1 49 0
	# $04.3 @s32 = $04.10
	# goto L76
	jmp .LL76
.LL80:
	# stop "The sum doesn't fit into @s32"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 85
	jmp .Lstop
.LL78:
	# $30.2 @bool = 0
	.loc 1 48 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L77
	jmp .LL77
.LL66:
	# $24.0 @s32 = $04.1
	.loc 1 47 0
	# $25.0 @s32 = 2
	mov eax, 2
	# $26.0 @s32 = add @s32 $24.0, 2
	mov r10d, esi
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L72 else L73
	jo .LL72
	jmp .LL73
.LL73:
	# $04.11 @s32 = $26.0
	.loc 1 47 0
	# $04.2 @s32 = $04.11
	mov edi, eax
	# goto L68
	jmp .LL68
.LL72:
	# stop "The sum doesn't fit into @s32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 85
	jmp .Lstop
.LL70:
	# $19.2 @bool = 1
	.loc 1 46 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L69
	jmp .LL69
.LL58:
	# $13.0 @s32 = 0
	.loc 1 45 0
	mov eax, 0
	# $14.0 @s32 = 1
	mov eax, 1
	# $15.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L64 else L65
	jo .LL64
	jmp .LL65
.LL65:
	# $04.12 @s32 = $15.0
	.loc 1 45 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	mov esi, eax
	# goto L60
	jmp .LL60
.LL64:
	# stop "The sum doesn't fit into @s32"
	.loc 1 45 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 85
	jmp .Lstop
.LL62:
	# $08.2 @bool = 1
	.loc 1 44 0
	mov al, 1
	# $08.1 @bool = $08.2
	# goto L61
	jmp .LL61
.size "arkoi_mask_s64_u64", .-"arkoi_mask_s64_u64"

.global "arkoi_mask_u64_s64"
.type "arkoi_mask_u64_s64", @function
"arkoi_mask_u64_s64":
	# $02.0 @u64 = $a.0
	mov rcx, rdi
	# $03.0 @s64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 59 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov esi, 0
	# $06.0 @u64 = $02.0
	.loc 1 60 0
	mov rdi, rcx
	# $07.0 @s64 = $03.0
	mov rax, rdx
	# $09.0 @bool = lth @s64 $07.0, 0
	cmp rax, 0
	# if $09.0 then L112 else L113
	jl .LL112
	jmp .LL113
.LL113:
	# $10.0 @u64 = cast @s64 $07.0
	.loc 1 60 0
	mov r10, rax
	mov rax, r10
	# $11.0 @bool = gth @u64 $10.0, $06.0
	cmp rax, rdi
	seta al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L111
	jmp .LL111
.LL111:
	# $12.0 @bool = $08.1
	.loc 1 60 0
	# if $12.0 then L108 else L109
	test al, al
	jne .LL108
	jmp .LL109
.LL109:
	# $04.1 @s32 = $04.0
	# goto L110
	jmp .LL110
.LL110:
	# $17.0 @u64 = $02.0
	.loc 1 62 0
	mov rdi, rcx
	# $18.0 @s64 = $03.0
	mov r8, rdx
	# $20.0 @bool = lth @s64 $18.0, 0
	cmp r8, 0
	# if $20.0 then L120 else L121
	jl .LL120
	jmp .LL121
.LL121:
	# $21.0 @u64 = cast @s64 $18.0
	.loc 1 62 0
	mov r10, r8
	mov rax, r10
	# $22.0 @bool = goe @u64 $21.0, $17.0
	cmp rax, rdi
	setae al
	# $19.0 @bool = $22.0
	# $19.1 @bool = $19.0
	# goto L119
	jmp .LL119
.LL119:
	# $23.0 @bool = $19.1
	.loc 1 62 0
	# if $23.0 then L116 else L117
	test al, al
	jne .LL116
	jmp .LL117
.LL117:
	# $04.2 @s32 = $04.1
	mov edi, esi
	# goto L118
	jmp .LL118
.LL118:
	# $28.0 @u64 = $02.0
	.loc 1 64 0
	mov rsi, rcx
	# $29.0 @s64 = $03.0
	mov rax, rdx
	# $31.0 @bool = lth @s64 $29.0, 0
	cmp rax, 0
	# if $31.0 then L128 else L129
	jl .LL128
	jmp .LL129
.LL129:
	# $32.0 @u64 = cast @s64 $29.0
	.loc 1 64 0
	mov r10, rax
	mov rax, r10
	# $33.0 @bool = lth @u64 $32.0, $28.0
	cmp rax, rsi
	setb al
	# $30.0 @bool = $33.0
	# $30.1 @bool = $30.0
	# goto L127
	jmp .LL127
.LL127:
	# $34.0 @bool = $30.1
	.loc 1 64 0
	# if $34.0 then L124 else L125
	test al, al
	jne .LL124
	jmp .LL125
.LL125:
	# $04.3 @s32 = $04.2
	mov eax, edi
	# goto L126
	jmp .LL126
.LL126:
	# $39.0 @u64 = $02.0
	.loc 1 66 0
	mov rdi, rcx
	# $40.0 @s64 = $03.0
	mov rsi, rdx
	# $42.0 @bool = lth @s64 $40.0, 0
	cmp rsi, 0
	# if $42.0 then L136 else L137
	jl .LL136
	jmp .LL137
.LL137:
	# $43.0 @u64 = cast @s64 $40.0
	.loc 1 66 0
	mov r10, rsi
	mov rsi, r10
	# $44.0 @bool = loe @u64 $43.0, $39.0
	cmp rsi, rdi
	setbe sil
	# $41.0 @bool = $44.0
	# $41.1 @bool = $41.0
	# goto L135
	jmp .LL135
.LL135:
	# $45.0 @bool = $41.1
	.loc 1 66 0
	# if $45.0 then L132 else L133
	test sil, sil
	jne .LL132
	jmp .LL133
.LL133:
	# $04.4 @s32 = $04.3
	mov esi, eax
	# goto L134
	jmp .LL134
.LL134:
	# $50.0 @u64 = $02.0
	.loc 1 68 0
	mov r8, rcx
	# $51.0 @s64 = $03.0
	mov rax, rdx
	# $53.0 @bool = lth @s64 $51.0, 0
	cmp rax, 0
	# if $53.0 then L144 else L145
	jl .LL144
	jmp .LL145
.LL145:
	# $54.0 @u64 = cast @s64 $51.0
	.loc 1 68 0
	mov r10, rax
	mov rax, r10
	# $55.0 @bool = equ @u64 $54.0, $50.0
	cmp rax, r8
	sete al
	# $52.0 @bool = $55.0
	# $52.1 @bool = $52.0
	# goto L143
	jmp .LL143
.LL143:
	# $56.0 @bool = $52.1
	.loc 1 68 0
	# if $56.0 then L140 else L141
	test al, al
	jne .LL140
	jmp .LL141
.LL141:
	# $04.5 @s32 = $04.4
	# goto L142
	jmp .LL142
.LL142:
	# $61.0 @u64 = $02.0
	.loc 1 70 0
	# $62.0 @s64 = $03.0
	mov rax, rdx
	# $64.0 @bool = lth @s64 $62.0, 0
	cmp rax, 0
	# if $64.0 then L152 else L153
	jl .LL152
	jmp .LL153
.LL153:
	# $65.0 @u64 = cast @s64 $62.0
	.loc 1 70 0
	mov r10, rax
	mov rax, r10
	# $66.0 @bool = neq @u64 $65.0, $61.0
	cmp rax, rcx
	setne al
	# $63.0 @bool = $66.0
	# $63.1 @bool = $63.0
	# goto L151
	jmp .LL151
.LL151:
	# $67.0 @bool = $63.1
	.loc 1 70 0
	# if $67.0 then L148 else L149
	test al, al
	jne .LL148
	jmp .LL149
.LL149:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L150
	jmp .LL150
.LL150:
	# $72.0 @s32 = $04.6
	.loc 1 72 0
	# $01.0 @s32 = $72.0
	# $73.0 @s32 = $01.0
	# ret $73.0
	ret
.LL148:
	# $68.0 @s32 = $04.5
	.loc 1 71 0
	mov ecx, esi
	# $69.0 @s32 = 32
	mov eax, 32
	# $70.0 @s32 = add @s32 $68.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L154 else L155
	jo .LL154
	jmp .LL155
.LL155:
	# $04.7 @s32 = $70.0
	.loc 1 71 0
	# $04.6 @s32 = $04.7
	# goto L150
	jmp .LL150
.LL154:
	# stop "The sum doesn't fit into @s32"
	.loc 1 71 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 85
	jmp .Lstop
.LL152:
	# $63.2 @bool = 1
	.loc 1 70 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L151
	jmp .LL151
.LL140:
	# $57.0 @s32 = $04.4
	.loc 1 69 0
	# $58.0 @s32 = 16
	mov eax, 16
	# $59.0 @s32 = add @s32 $57.0, 16
	add esi, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L146 else L147
	jo .LL146
	jmp .LL147
.LL147:
	# $04.8 @s32 = $59.0
	.loc 1 69 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L142
	jmp .LL142
.LL146:
	# stop "The sum doesn't fit into @s32"
	.loc 1 69 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 85
	jmp .Lstop
.LL144:
	# $52.2 @bool = 0
	.loc 1 68 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L143
	jmp .LL143
.LL132:
	# $46.0 @s32 = $04.3
	.loc 1 67 0
	# $47.0 @s32 = 8
	mov esi, 8
	# $48.0 @s32 = add @s32 $46.0, 8
	add eax, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L138 else L139
	jo .LL138
	jmp .LL139
.LL139:
	# $04.9 @s32 = $48.0
	.loc 1 67 0
	# $04.4 @s32 = $04.9
	mov esi, eax
	# goto L134
	jmp .LL134
.LL138:
	# stop "The sum doesn't fit into @s32"
	.loc 1 67 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 85
	jmp .Lstop
.LL136:
	# $41.2 @bool = 1
	.loc 1 66 0
	mov sil, 1
	# $41.1 @bool = $41.2
	# goto L135
	jmp .LL135
.LL124:
	# $35.0 @s32 = $04.2
	.loc 1 65 0
	mov eax, edi
	# $36.0 @s32 = 4
	mov esi, 4
	# $37.0 @s32 = add @s32 $35.0, 4
	add eax, 4
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L130 else L131
	jo .LL130
	jmp .LL131
.LL131:
	# $04.10 @s32 = $37.0
	.loc 1 65 0
	# $04.3 @s32 = $04.10
	# goto L126
	jmp .LL126
.LL130:
	# stop "The sum doesn't fit into @s32"
	.loc 1 65 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 85
	jmp .Lstop
.LL128:
	# $30.2 @bool = 1
	.loc 1 64 0
	mov al, 1
	# $30.1 @bool = $30.2
	# goto L127
	jmp .LL127
.LL116:
	# $24.0 @s32 = $04.1
	.loc 1 63 0
	# $25.0 @s32 = 2
	mov eax, 2
	# $26.0 @s32 = add @s32 $24.0, 2
	mov r10d, esi
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L122 else L123
	jo .LL122
	jmp .LL123
.LL123:
	# $04.11 @s32 = $26.0
	.loc 1 63 0
	# $04.2 @s32 = $04.11
	mov edi, eax
	# goto L118
	jmp .LL118
.LL122:
	# stop "The sum doesn't fit into @s32"
	.loc 1 63 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 85
	jmp .Lstop
.LL120:
	# $19.2 @bool = 0
	.loc 1 62 0
	mov al, 0
	# $19.1 @bool = $19.2
	# goto L119
	jmp .LL119
.LL108:
	# $13.0 @s32 = 0
	.loc 1 61 0
	mov eax, 0
	# $14.0 @s32 = 1
	mov eax, 1
	# $15.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L114 else L115
	jo .LL114
	jmp .LL115
.LL115:
	# $04.12 @s32 = $15.0
	.loc 1 61 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	mov esi, eax
	# goto L110
	jmp .LL110
.LL114:
	# stop "The sum doesn't fit into @s32"
	.loc 1 61 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 85
	jmp .Lstop
.LL112:
	# $08.2 @bool = 0
	.loc 1 60 0
	mov al, 0
	# $08.1 @bool = $08.2
	# goto L111
	jmp .LL111
.size "arkoi_mask_u64_s64", .-"arkoi_mask_u64_s64"

.global "arkoi_mask_s8_u64"
.type "arkoi_mask_s8_u64", @function
"arkoi_mask_s8_u64":
	# $02.0 @s8 = $a.0
	mov cl, dil
	# $03.0 @u64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 75 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov esi, 0
	# $06.0 @s8 = $02.0
	.loc 1 76 0
	mov dil, cl
	# $07.0 @u64 = $03.0
	mov rax, rdx
	# $09.0 @bool = lth @s8 $06.0, 0
	cmp dil, 0
	# if $09.0 then L162 else L163
	jl .LL162
	jmp .LL163
.LL163:
	# $10.0 @u64 = cast @s8 $06.0
	.loc 1 76 0
	movsx rdi, dil
	# $11.0 @bool = lth @u64 $10.0, $07.0
	cmp rdi, rax
	setb al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L161
	jmp .LL161
.LL161:
	# $12.0 @bool = $08.1
	.loc 1 76 0
	# if $12.0 then L158 else L159
	test al, al
	jne .LL158
	jmp .LL159
.LL159:
	# $04.1 @s32 = $04.0
	# goto L160
	jmp .LL160
.LL160:
	# $17.0 @s8 = $02.0
	.loc 1 78 0
	mov dil, cl
	# $18.0 @u64 = $03.0
	mov r8, rdx
	# $20.0 @bool = lth @s8 $17.0, 0
	cmp dil, 0
	# if $20.0 then L170 else L171
	jl .LL170
	jmp .LL171
.LL171:
	# $21.0 @u64 = cast @s8 $17.0
	.loc 1 78 0
	movsx rax, dil
	# $22.0 @bool = loe @u64 $21.0, $18.0
	cmp rax, r8
	setbe al
	# $19.0 @bool = $22.0
	# $19.1 @bool = $19.0
	# goto L169
	jmp .LL169
.LL169:
	# $23.0 @bool = $19.1
	.loc 1 78 0
	# if $23.0 then L166 else L167
	test al, al
	jne .LL166
	jmp .LL167
.LL167:
	# $04.2 @s32 = $04.1
	mov edi, esi
	# goto L168
	jmp .LL168
.LL168:
	# $28.0 @s8 = $02.0
	.loc 1 80 0
	mov sil, cl
	# $29.0 @u64 = $03.0
	mov rax, rdx
	# $31.0 @bool = lth @s8 $28.0, 0
	cmp sil, 0
	# if $31.0 then L178 else L179
	jl .LL178
	jmp .LL179
.LL179:
	# $32.0 @u64 = cast @s8 $28.0
	.loc 1 80 0
	movsx rsi, sil
	# $33.0 @bool = gth @u64 $32.0, $29.0
	cmp rsi, rax
	seta al
	# $30.0 @bool = $33.0
	# $30.1 @bool = $30.0
	# goto L177
	jmp .LL177
.LL177:
	# $34.0 @bool = $30.1
	.loc 1 80 0
	# if $34.0 then L174 else L175
	test al, al
	jne .LL174
	jmp .LL175
.LL175:
	# $04.3 @s32 = $04.2
	mov eax, edi
	# goto L176
	jmp .LL176
.LL176:
	# $39.0 @s8 = $02.0
	.loc 1 82 0
	mov dil, cl
	# $40.0 @u64 = $03.0
	mov rsi, rdx
	# $42.0 @bool = lth @s8 $39.0, 0
	cmp dil, 0
	# if $42.0 then L186 else L187
	jl .LL186
	jmp .LL187
.LL187:
	# $43.0 @u64 = cast @s8 $39.0
	.loc 1 82 0
	movsx rdi, dil
	# $44.0 @bool = goe @u64 $43.0, $40.0
	cmp rdi, rsi
	setae sil
	# $41.0 @bool = $44.0
	# $41.1 @bool = $41.0
	# goto L185
	jmp .LL185
.LL185:
	# $45.0 @bool = $41.1
	.loc 1 82 0
	# if $45.0 then L182 else L183
	test sil, sil
	jne .LL182
	jmp .LL183
.LL183:
	# $04.4 @s32 = $04.3
	mov esi, eax
	# goto L184
	jmp .LL184
.LL184:
	# $50.0 @s8 = $02.0
	.loc 1 84 0
	mov r8b, cl
	# $51.0 @u64 = $03.0
	mov rax, rdx
	# $53.0 @bool = lth @s8 $50.0, 0
	cmp r8b, 0
	# if $53.0 then L194 else L195
	jl .LL194
	jmp .LL195
.LL195:
	# $54.0 @u64 = cast @s8 $50.0
	.loc 1 84 0
	movsx rdi, r8b
	# $55.0 @bool = equ @u64 $54.0, $51.0
	cmp rdi, rax
	sete al
	# $52.0 @bool = $55.0
	# $52.1 @bool = $52.0
	# goto L193
	jmp .LL193
.LL193:
	# $56.0 @bool = $52.1
	.loc 1 84 0
	# if $56.0 then L190 else L191
	test al, al
	jne .LL190
	jmp .LL191
.LL191:
	# $04.5 @s32 = $04.4
	# goto L192
	jmp .LL192
.LL192:
	# $61.0 @s8 = $02.0
	.loc 1 86 0
	mov al, cl
	# $62.0 @u64 = $03.0
	mov rcx, rdx
	# $64.0 @bool = lth @s8 $61.0, 0
	cmp al, 0
	# if $64.0 then L202 else L203
	jl .LL202
	jmp .LL203
.LL203:
	# $65.0 @u64 = cast @s8 $61.0
	.loc 1 86 0
	movsx rax, al
	# $66.0 @bool = neq @u64 $65.0, $62.0
	cmp rax, rcx
	setne al
	# $63.0 @bool = $66.0
	# $63.1 @bool = $63.0
	# goto L201
	jmp .LL201
.LL201:
	# $67.0 @bool = $63.1
	.loc 1 86 0
	# if $67.0 then L198 else L199
	test al, al
	jne .LL198
	jmp .LL199
.LL199:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L200
	jmp .LL200
.LL200:
	# $72.0 @s32 = $04.6
	.loc 1 88 0
	# $01.0 @s32 = $72.0
	# $73.0 @s32 = $01.0
	# ret $73.0
	ret
.LL198:
	# $68.0 @s32 = $04.5
	.loc 1 87 0
	mov ecx, esi
	# $69.0 @s32 = 32
	mov eax, 32
	# $70.0 @s32 = add @s32 $68.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L204 else L205
	jo .LL204
	jmp .LL205
.LL205:
	# $04.7 @s32 = $70.0
	.loc 1 87 0
	# $04.6 @s32 = $04.7
	# goto L200
	jmp .LL200
.LL204:
	# stop "The sum doesn't fit into @s32"
	.loc 1 87 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 85
	jmp .Lstop
.LL202:
	# $63.2 @bool = 1
	.loc 1 86 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L201
	jmp .LL201
.LL190:
	# $57.0 @s32 = $04.4
	.loc 1 85 0
	# $58.0 @s32 = 16
	mov eax, 16
	# $59.0 @s32 = add @s32 $57.0, 16
	add esi, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L196 else L197
	jo .LL196
	jmp .LL197
.LL197:
	# $04.8 @s32 = $59.0
	.loc 1 85 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L192
	jmp .LL192
.LL196:
	# stop "The sum doesn't fit into @s32"
	.loc 1 85 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 85
	jmp .Lstop
.LL194:
	# $52.2 @bool = 0
	.loc 1 84 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L193
	jmp .LL193
.LL182:
	# $46.0 @s32 = $04.3
	.loc 1 83 0
	# $47.0 @s32 = 8
	mov esi, 8
	# $48.0 @s32 = add @s32 $46.0, 8
	add eax, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L188 else L189
	jo .LL188
	jmp .LL189
.LL189:
	# $04.9 @s32 = $48.0
	.loc 1 83 0
	# $04.4 @s32 = $04.9
	mov esi, eax
	# goto L184
	jmp .LL184
.LL188:
	# stop "The sum doesn't fit into @s32"
	.loc 1 83 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 85
	jmp .Lstop
.LL186:
	# $41.2 @bool = 0
	.loc 1 82 0
	mov sil, 0
	# $41.1 @bool = $41.2
	# goto L185
	jmp .LL185
.LL174:
	# $35.0 @s32 = $04.2
	.loc 1 81 0
	mov eax, edi
	# $36.0 @s32 = 4
	mov esi, 4
	# $37.0 @s32 = add @s32 $35.0, 4
	add eax, 4
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L180 else L181
	jo .LL180
	jmp .LL181
.LL181:
	# $04.10 @s32 = $37.0
	.loc 1 81 0
	# $04.3 @s32 = $04.10
	# goto L176
	jmp .LL176
.LL180:
	# stop "The sum doesn't fit into @s32"
	.loc 1 81 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 85
	jmp .Lstop
.LL178:
	# $30.2 @bool = 0
	.loc 1 80 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L177
	jmp .LL177
.LL166:
	# $24.0 @s32 = $04.1
	.loc 1 79 0
	# $25.0 @s32 = 2
	mov eax, 2
	# $26.0 @s32 = add @s32 $24.0, 2
	mov r10d, esi
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L172 else L173
	jo .LL172
	jmp .LL173
.LL173:
	# $04.11 @s32 = $26.0
	.loc 1 79 0
	# $04.2 @s32 = $04.11
	mov edi, eax
	# goto L168
	jmp .LL168
.LL172:
	# stop "The sum doesn't fit into @s32"
	.loc 1 79 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 85
	jmp .Lstop
.LL170:
	# $19.2 @bool = 1
	.loc 1 78 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L169
	jmp .LL169
.LL158:
	# $13.0 @s32 = 0
	.loc 1 77 0
	mov eax, 0
	# $14.0 @s32 = 1
	mov eax, 1
	# $15.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L164 else L165
	jo .LL164
	jmp .LL165
.LL165:
	# $04.12 @s32 = $15.0
	.loc 1 77 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	mov esi, eax
	# goto L160
	jmp .LL160
.LL164:
	# stop "The sum doesn't fit into @s32"
	.loc 1 77 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 85
	jmp .Lstop
.LL162:
	# $08.2 @bool = 1
	.loc 1 76 0
	mov al, 1
	# $08.1 @bool = $08.2
	# goto L161
	jmp .LL161
.size "arkoi_mask_s8_u64", .-"arkoi_mask_s8_u64"

.global "arkoi_mask_s32_u64"
.type "arkoi_mask_s32_u64", @function
"arkoi_mask_s32_u64":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @u64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 91 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov esi, 0
	# $06.0 @s32 = $02.0
	.loc 1 92 0
	mov edi, ecx
	# $07.0 @u64 = $03.0
	mov rax, rdx
	# $09.0 @bool = lth @s32 $06.0, 0
	cmp edi, 0
	# if $09.0 then L212 else L213
	jl .LL212
	jmp .LL213
.LL213:
	# $10.0 @u64 = cast @s32 $06.0
	.loc 1 92 0
	movsxd rdi, edi
	# $11.0 @bool = lth @u64 $10.0, $07.0
	cmp rdi, rax
	setb al
	# $08.0 @bool = $11.0
	# $08.1 @bool = $08.0
	# goto L211
	jmp .LL211
.LL211:
	# $12.0 @bool = $08.1
	.loc 1 92 0
	# if $12.0 then L208 else L209
	test al, al
	jne .LL208
	jmp .LL209
.LL209:
	# $04.1 @s32 = $04.0
	# goto L210
	jmp .LL210
.LL210:
	# $17.0 @s32 = $02.0
	.loc 1 94 0
	mov edi, ecx
	# $18.0 @u64 = $03.0
	mov r8, rdx
	# $20.0 @bool = lth @s32 $17.0, 0
	cmp edi, 0
	# if $20.0 then L220 else L221
	jl .LL220
	jmp .LL221
.LL221:
	# $21.0 @u64 = cast @s32 $17.0
	.loc 1 94 0
	movsxd rax, edi
	# $22.0 @bool = loe @u64 $21.0, $18.0
	cmp rax, r8
	setbe al
	# $19.0 @bool = $22.0
	# $19.1 @bool = $19.0
	# goto L219
	jmp .LL219
.LL219:
	# $23.0 @bool = $19.1
	.loc 1 94 0
	# if $23.0 then L216 else L217
	test al, al
	jne .LL216
	jmp .LL217
.LL217:
	# $04.2 @s32 = $04.1
	mov edi, esi
	# goto L218
	jmp .LL218
.LL218:
	# $28.0 @s32 = $02.0
	.loc 1 96 0
	mov esi, ecx
	# $29.0 @u64 = $03.0
	mov rax, rdx
	# $31.0 @bool = lth @s32 $28.0, 0
	cmp esi, 0
	# if $31.0 then L228 else L229
	jl .LL228
	jmp .LL229
.LL229:
	# $32.0 @u64 = cast @s32 $28.0
	.loc 1 96 0
	movsxd rsi, esi
	# $33.0 @bool = gth @u64 $32.0, $29.0
	cmp rsi, rax
	seta al
	# $30.0 @bool = $33.0
	# $30.1 @bool = $30.0
	# goto L227
	jmp .LL227
.LL227:
	# $34.0 @bool = $30.1
	.loc 1 96 0
	# if $34.0 then L224 else L225
	test al, al
	jne .LL224
	jmp .LL225
.LL225:
	# $04.3 @s32 = $04.2
	mov eax, edi
	# goto L226
	jmp .LL226
.LL226:
	# $39.0 @s32 = $02.0
	.loc 1 98 0
	mov edi, ecx
	# $40.0 @u64 = $03.0
	mov rsi, rdx
	# $42.0 @bool = lth @s32 $39.0, 0
	cmp edi, 0
	# if $42.0 then L236 else L237
	jl .LL236
	jmp .LL237
.LL237:
	# $43.0 @u64 = cast @s32 $39.0
	.loc 1 98 0
	movsxd rdi, edi
	# $44.0 @bool = goe @u64 $43.0, $40.0
	cmp rdi, rsi
	setae sil
	# $41.0 @bool = $44.0
	# $41.1 @bool = $41.0
	# goto L235
	jmp .LL235
.LL235:
	# $45.0 @bool = $41.1
	.loc 1 98 0
	# if $45.0 then L232 else L233
	test sil, sil
	jne .LL232
	jmp .LL233
.LL233:
	# $04.4 @s32 = $04.3
	mov esi, eax
	# goto L234
	jmp .LL234
.LL234:
	# $50.0 @s32 = $02.0
	.loc 1 100 0
	mov r8d, ecx
	# $51.0 @u64 = $03.0
	mov rax, rdx
	# $53.0 @bool = lth @s32 $50.0, 0
	cmp r8d, 0
	# if $53.0 then L244 else L245
	jl .LL244
	jmp .LL245
.LL245:
	# $54.0 @u64 = cast @s32 $50.0
	.loc 1 100 0
	movsxd rdi, r8d
	# $55.0 @bool = equ @u64 $54.0, $51.0
	cmp rdi, rax
	sete al
	# $52.0 @bool = $55.0
	# $52.1 @bool = $52.0
	# goto L243
	jmp .LL243
.LL243:
	# $56.0 @bool = $52.1
	.loc 1 100 0
	# if $56.0 then L240 else L241
	test al, al
	jne .LL240
	jmp .LL241
.LL241:
	# $04.5 @s32 = $04.4
	# goto L242
	jmp .LL242
.LL242:
	# $61.0 @s32 = $02.0
	.loc 1 102 0
	mov eax, ecx
	# $62.0 @u64 = $03.0
	mov rcx, rdx
	# $64.0 @bool = lth @s32 $61.0, 0
	cmp eax, 0
	# if $64.0 then L252 else L253
	jl .LL252
	jmp .LL253
.LL253:
	# $65.0 @u64 = cast @s32 $61.0
	.loc 1 102 0
	movsxd rax, eax
	# $66.0 @bool = neq @u64 $65.0, $62.0
	cmp rax, rcx
	setne al
	# $63.0 @bool = $66.0
	# $63.1 @bool = $63.0
	# goto L251
	jmp .LL251
.LL251:
	# $67.0 @bool = $63.1
	.loc 1 102 0
	# if $67.0 then L248 else L249
	test al, al
	jne .LL248
	jmp .LL249
.LL249:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L250
	jmp .LL250
.LL250:
	# $72.0 @s32 = $04.6
	.loc 1 104 0
	# $01.0 @s32 = $72.0
	# $73.0 @s32 = $01.0
	# ret $73.0
	ret
.LL248:
	# $68.0 @s32 = $04.5
	.loc 1 103 0
	mov ecx, esi
	# $69.0 @s32 = 32
	mov eax, 32
	# $70.0 @s32 = add @s32 $68.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $71.0 @bool = status overflow $70.0
	# if $71.0 then L254 else L255
	jo .LL254
	jmp .LL255
.LL255:
	# $04.7 @s32 = $70.0
	.loc 1 103 0
	# $04.6 @s32 = $04.7
	# goto L250
	jmp .LL250
.LL254:
	# stop "The sum doesn't fit into @s32"
	.loc 1 103 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 86
	jmp .Lstop
.LL252:
	# $63.2 @bool = 1
	.loc 1 102 0
	mov al, 1
	# $63.1 @bool = $63.2
	# goto L251
	jmp .LL251
.LL240:
	# $57.0 @s32 = $04.4
	.loc 1 101 0
	# $58.0 @s32 = 16
	mov eax, 16
	# $59.0 @s32 = add @s32 $57.0, 16
	add esi, 16
	# $60.0 @bool = status overflow $59.0
	# if $60.0 then L246 else L247
	jo .LL246
	jmp .LL247
.LL247:
	# $04.8 @s32 = $59.0
	.loc 1 101 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L242
	jmp .LL242
.LL246:
	# stop "The sum doesn't fit into @s32"
	.loc 1 101 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 86
	jmp .Lstop
.LL244:
	# $52.2 @bool = 0
	.loc 1 100 0
	mov al, 0
	# $52.1 @bool = $52.2
	# goto L243
	jmp .LL243
.LL232:
	# $46.0 @s32 = $04.3
	.loc 1 99 0
	# $47.0 @s32 = 8
	mov esi, 8
	# $48.0 @s32 = add @s32 $46.0, 8
	add eax, 8
	# $49.0 @bool = status overflow $48.0
	# if $49.0 then L238 else L239
	jo .LL238
	jmp .LL239
.LL239:
	# $04.9 @s32 = $48.0
	.loc 1 99 0
	# $04.4 @s32 = $04.9
	mov esi, eax
	# goto L234
	jmp .LL234
.LL238:
	# stop "The sum doesn't fit into @s32"
	.loc 1 99 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 85
	jmp .Lstop
.LL236:
	# $41.2 @bool = 0
	.loc 1 98 0
	mov sil, 0
	# $41.1 @bool = $41.2
	# goto L235
	jmp .LL235
.LL224:
	# $35.0 @s32 = $04.2
	.loc 1 97 0
	mov eax, edi
	# $36.0 @s32 = 4
	mov esi, 4
	# $37.0 @s32 = add @s32 $35.0, 4
	add eax, 4
	# $38.0 @bool = status overflow $37.0
	# if $38.0 then L230 else L231
	jo .LL230
	jmp .LL231
.LL231:
	# $04.10 @s32 = $37.0
	.loc 1 97 0
	# $04.3 @s32 = $04.10
	# goto L226
	jmp .LL226
.LL230:
	# stop "The sum doesn't fit into @s32"
	.loc 1 97 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 85
	jmp .Lstop
.LL228:
	# $30.2 @bool = 0
	.loc 1 96 0
	mov al, 0
	# $30.1 @bool = $30.2
	# goto L227
	jmp .LL227
.LL216:
	# $24.0 @s32 = $04.1
	.loc 1 95 0
	# $25.0 @s32 = 2
	mov eax, 2
	# $26.0 @s32 = add @s32 $24.0, 2
	mov r10d, esi
	add r10d, 2
	mov eax, r10d
	# $27.0 @bool = status overflow $26.0
	# if $27.0 then L222 else L223
	jo .LL222
	jmp .LL223
.LL223:
	# $04.11 @s32 = $26.0
	.loc 1 95 0
	# $04.2 @s32 = $04.11
	mov edi, eax
	# goto L218
	jmp .LL218
.LL222:
	# stop "The sum doesn't fit into @s32"
	.loc 1 95 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 85
	jmp .Lstop
.LL220:
	# $19.2 @bool = 1
	.loc 1 94 0
	mov al, 1
	# $19.1 @bool = $19.2
	# goto L219
	jmp .LL219
.LL208:
	# $13.0 @s32 = 0
	.loc 1 93 0
	mov eax, 0
	# $14.0 @s32 = 1
	mov eax, 1
	# $15.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $16.0 @bool = status overflow $15.0
	# if $16.0 then L214 else L215
	jo .LL214
	jmp .LL215
.LL215:
	# $04.12 @s32 = $15.0
	.loc 1 93 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	mov esi, eax
	# goto L210
	jmp .LL210
.LL214:
	# stop "The sum doesn't fit into @s32"
	.loc 1 93 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 85
	jmp .Lstop
.LL212:
	# $08.2 @bool = 1
	.loc 1 92 0
	mov al, 1
	# $08.1 @bool = $08.2
	# goto L211
	jmp .LL211
.size "arkoi_mask_s32_u64", .-"arkoi_mask_s32_u64"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:55:16: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:53:16: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:51:16: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:49:16: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:47:16: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:45:16: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:71:16: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:69:16: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:67:16: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:65:16: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:63:16: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:61:16: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:87:16: The sum doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:85:16: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:83:16: The sum doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:81:16: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:79:16: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:77:16: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:103:16: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:101:16: The sum doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:99:16: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:97:16: The sum doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:95:16: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/signed_with_u64.ark:93:16: The sum doesn't fit into @s32\012"
