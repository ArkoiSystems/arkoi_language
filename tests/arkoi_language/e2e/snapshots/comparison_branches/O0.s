.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/comparison_branches.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s8 = -128
	.loc 1 5 0
	mov al, -128
	# $03.0 @s8 = 127
	mov al, 127
	# arg @s32 -128
	# arg @s32 127
	# $06.0 @s32 = call[arkoi] branches_s8, 2
	mov dil, -128
	mov sil, 127
	call "arkoi_branches_s8"
	# $07.0 @s32 = 35
	.loc 1 5 0
	mov ecx, 35
	# $08.0 @bool = neq @s32 $06.0, 35
	cmp eax, 35
	# if $08.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $10.0 @s8 = 127
	.loc 1 7 0
	mov al, 127
	# $11.0 @s8 = -128
	mov al, -128
	# arg @s32 127
	# arg @s32 -128
	# $14.0 @s32 = call[arkoi] branches_s8, 2
	mov dil, 127
	mov sil, -128
	call "arkoi_branches_s8"
	mov ecx, eax
	# $15.0 @s32 = 44
	.loc 1 7 0
	mov eax, 44
	# $16.0 @bool = neq @s32 $14.0, 44
	cmp ecx, 44
	# if $16.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $18.0 @s8 = -1
	.loc 1 9 0
	mov al, -1
	# $19.0 @s8 = 0
	mov al, 0
	# arg @s32 -1
	# arg @s32 0
	# $22.0 @s32 = call[arkoi] branches_s8, 2
	mov dil, -1
	mov sil, 0
	call "arkoi_branches_s8"
	# $23.0 @s32 = 35
	.loc 1 9 0
	mov ecx, 35
	# $24.0 @bool = neq @s32 $22.0, 35
	cmp eax, 35
	# if $24.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $26.0 @s8 = -128
	.loc 1 11 0
	mov al, -128
	# $27.0 @s8 = -128
	mov al, -128
	# arg @s32 -128
	# arg @s32 -128
	# $30.0 @s32 = call[arkoi] branches_s8, 2
	mov dil, -128
	mov sil, -128
	call "arkoi_branches_s8"
	# $31.0 @s32 = 26
	.loc 1 11 0
	mov ecx, 26
	# $32.0 @bool = neq @s32 $30.0, 26
	cmp eax, 26
	# if $32.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $34.0 @u8 = 0
	.loc 1 13 0
	mov al, 0
	# $35.0 @u8 = 255
	mov al, 255
	# arg @u32 0
	# arg @u32 255
	# $38.0 @s32 = call[arkoi] branches_u8, 2
	mov dil, 0
	mov sil, 255
	call "arkoi_branches_u8"
	# $39.0 @s32 = 35
	.loc 1 13 0
	mov ecx, 35
	# $40.0 @bool = neq @s32 $38.0, 35
	cmp eax, 35
	# if $40.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $42.0 @u8 = 255
	.loc 1 15 0
	mov al, 255
	# $43.0 @u8 = 0
	mov al, 0
	# arg @u32 255
	# arg @u32 0
	# $46.0 @s32 = call[arkoi] branches_u8, 2
	mov dil, 255
	mov sil, 0
	call "arkoi_branches_u8"
	mov ecx, eax
	# $47.0 @s32 = 44
	.loc 1 15 0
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
	# $50.0 @u8 = 128
	.loc 1 17 0
	mov al, 128
	# $51.0 @u8 = 127
	mov al, 127
	# arg @u32 128
	# arg @u32 127
	# $54.0 @s32 = call[arkoi] branches_u8, 2
	mov dil, 128
	mov sil, 127
	call "arkoi_branches_u8"
	# $55.0 @s32 = 44
	.loc 1 17 0
	mov ecx, 44
	# $56.0 @bool = neq @s32 $54.0, 44
	cmp eax, 44
	# if $56.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $58.0 @u8 = 255
	.loc 1 19 0
	mov al, 255
	# $59.0 @u8 = 255
	mov al, 255
	# arg @u32 255
	# arg @u32 255
	# $62.0 @s32 = call[arkoi] branches_u8, 2
	mov dil, 255
	mov sil, 255
	call "arkoi_branches_u8"
	# $63.0 @s32 = 26
	.loc 1 19 0
	mov ecx, 26
	# $64.0 @bool = neq @s32 $62.0, 26
	cmp eax, 26
	# if $64.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $66.0 @s16 = -32768
	.loc 1 21 0
	mov ax, -32768
	# $67.0 @s16 = 32767
	mov ax, 32767
	# arg @s32 -32768
	# arg @s32 32767
	# $70.0 @s32 = call[arkoi] branches_s16, 2
	mov di, -32768
	mov si, 32767
	call "arkoi_branches_s16"
	mov ecx, eax
	# $71.0 @s32 = 35
	.loc 1 21 0
	mov eax, 35
	# $72.0 @bool = neq @s32 $70.0, 35
	cmp ecx, 35
	# if $72.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# goto L28
	jmp .LL28
.LL28:
	# $74.0 @s16 = -1
	.loc 1 23 0
	mov ax, -1
	# $75.0 @s16 = 0
	mov ax, 0
	# arg @s32 -1
	# arg @s32 0
	# $78.0 @s32 = call[arkoi] branches_s16, 2
	mov di, -1
	mov si, 0
	call "arkoi_branches_s16"
	mov ecx, eax
	# $79.0 @s32 = 35
	.loc 1 23 0
	mov eax, 35
	# $80.0 @bool = neq @s32 $78.0, 35
	cmp ecx, 35
	# if $80.0 then L29 else L30
	jne .LL29
	jmp .LL30
.LL30:
	# goto L31
	jmp .LL31
.LL31:
	# $82.0 @u16 = 32768
	.loc 1 25 0
	mov ax, 32768
	# $83.0 @u16 = 32767
	mov ax, 32767
	# arg @u32 32768
	# arg @u32 32767
	# $86.0 @s32 = call[arkoi] branches_u16, 2
	mov di, 32768
	mov si, 32767
	call "arkoi_branches_u16"
	# $87.0 @s32 = 44
	.loc 1 25 0
	mov ecx, 44
	# $88.0 @bool = neq @s32 $86.0, 44
	cmp eax, 44
	# if $88.0 then L32 else L33
	jne .LL32
	jmp .LL33
.LL33:
	# goto L34
	jmp .LL34
.LL34:
	# $90.0 @u16 = 65535
	.loc 1 27 0
	mov ax, 65535
	# $91.0 @u16 = 0
	mov ax, 0
	# arg @u32 65535
	# arg @u32 0
	# $94.0 @s32 = call[arkoi] branches_u16, 2
	mov di, 65535
	mov si, 0
	call "arkoi_branches_u16"
	mov ecx, eax
	# $95.0 @s32 = 44
	.loc 1 27 0
	mov eax, 44
	# $96.0 @bool = neq @s32 $94.0, 44
	cmp ecx, 44
	# if $96.0 then L35 else L36
	jne .LL35
	jmp .LL36
.LL36:
	# goto L37
	jmp .LL37
.LL37:
	# $98.0 @s32 = -2147483648
	.loc 1 29 0
	mov eax, -2147483648
	# $99.0 @s32 = 2147483647
	mov eax, 2147483647
	# arg @s32 -2147483648
	# arg @s32 2147483647
	# $102.0 @s32 = call[arkoi] branches_s32, 2
	mov edi, -2147483648
	mov esi, 2147483647
	call "arkoi_branches_s32"
	mov ecx, eax
	# $103.0 @s32 = 35
	.loc 1 29 0
	mov eax, 35
	# $104.0 @bool = neq @s32 $102.0, 35
	cmp ecx, 35
	# if $104.0 then L38 else L39
	jne .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $106.0 @s32 = -1
	.loc 1 31 0
	mov eax, -1
	# $107.0 @s32 = 1
	mov eax, 1
	# arg @s32 -1
	# arg @s32 1
	# $110.0 @s32 = call[arkoi] branches_s32, 2
	mov edi, -1
	mov esi, 1
	call "arkoi_branches_s32"
	mov ecx, eax
	# $111.0 @s32 = 35
	.loc 1 31 0
	mov eax, 35
	# $112.0 @bool = neq @s32 $110.0, 35
	cmp ecx, 35
	# if $112.0 then L41 else L42
	jne .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $114.0 @s32 = 5
	.loc 1 33 0
	mov eax, 5
	# $115.0 @s32 = 5
	mov eax, 5
	# arg @s32 5
	# arg @s32 5
	# $118.0 @s32 = call[arkoi] branches_s32, 2
	mov edi, 5
	mov esi, 5
	call "arkoi_branches_s32"
	# $119.0 @s32 = 26
	.loc 1 33 0
	mov ecx, 26
	# $120.0 @bool = neq @s32 $118.0, 26
	cmp eax, 26
	# if $120.0 then L44 else L45
	jne .LL44
	jmp .LL45
.LL45:
	# goto L46
	jmp .LL46
.LL46:
	# $122.0 @u32 = 2147483648
	.loc 1 35 0
	mov eax, 2147483648
	# $123.0 @u32 = 2147483647
	mov eax, 2147483647
	# arg @u32 2147483648
	# arg @u32 2147483647
	# $126.0 @s32 = call[arkoi] branches_u32, 2
	mov edi, 2147483648
	mov esi, 2147483647
	call "arkoi_branches_u32"
	mov ecx, eax
	# $127.0 @s32 = 44
	.loc 1 35 0
	mov eax, 44
	# $128.0 @bool = neq @s32 $126.0, 44
	cmp ecx, 44
	# if $128.0 then L47 else L48
	jne .LL47
	jmp .LL48
.LL48:
	# goto L49
	jmp .LL49
.LL49:
	# $130.0 @u32 = 4294967295
	.loc 1 37 0
	mov eax, 4294967295
	# $131.0 @u32 = 0
	mov eax, 0
	# arg @u32 4294967295
	# arg @u32 0
	# $134.0 @s32 = call[arkoi] branches_u32, 2
	mov edi, 4294967295
	mov esi, 0
	call "arkoi_branches_u32"
	# $135.0 @s32 = 44
	.loc 1 37 0
	mov ecx, 44
	# $136.0 @bool = neq @s32 $134.0, 44
	cmp eax, 44
	# if $136.0 then L50 else L51
	jne .LL50
	jmp .LL51
.LL51:
	# goto L52
	jmp .LL52
.LL52:
	# $138.0 @s64 = -9223372036854775808
	.loc 1 39 0
	mov rax, -9223372036854775808
	# $139.0 @s64 = 9223372036854775807
	mov rax, 9223372036854775807
	# arg @s64 -9223372036854775808
	# arg @s64 9223372036854775807
	# $142.0 @s32 = call[arkoi] branches_s64, 2
	mov rdi, -9223372036854775808
	mov rsi, 9223372036854775807
	call "arkoi_branches_s64"
	mov ecx, eax
	# $143.0 @s32 = 35
	.loc 1 39 0
	mov eax, 35
	# $144.0 @bool = neq @s32 $142.0, 35
	cmp ecx, 35
	# if $144.0 then L53 else L54
	jne .LL53
	jmp .LL54
.LL54:
	# goto L55
	jmp .LL55
.LL55:
	# $146.0 @s64 = -1
	.loc 1 41 0
	mov rax, -1
	# $147.0 @s64 = 0
	mov rax, 0
	# arg @s64 -1
	# arg @s64 0
	# $150.0 @s32 = call[arkoi] branches_s64, 2
	mov rdi, -1
	mov rsi, 0
	call "arkoi_branches_s64"
	mov ecx, eax
	# $151.0 @s32 = 35
	.loc 1 41 0
	mov eax, 35
	# $152.0 @bool = neq @s32 $150.0, 35
	cmp ecx, 35
	# if $152.0 then L56 else L57
	jne .LL56
	jmp .LL57
.LL57:
	# goto L58
	jmp .LL58
.LL58:
	# $154.0 @u64 = 9223372036854775808
	.loc 1 43 0
	mov rax, 9223372036854775808
	# $155.0 @u64 = 9223372036854775807
	mov rax, 9223372036854775807
	# arg @u64 9223372036854775808
	# arg @u64 9223372036854775807
	# $158.0 @s32 = call[arkoi] branches_u64, 2
	mov rdi, 9223372036854775808
	mov rsi, 9223372036854775807
	call "arkoi_branches_u64"
	mov ecx, eax
	# $159.0 @s32 = 44
	.loc 1 43 0
	mov eax, 44
	# $160.0 @bool = neq @s32 $158.0, 44
	cmp ecx, 44
	# if $160.0 then L59 else L60
	jne .LL59
	jmp .LL60
.LL60:
	# goto L61
	jmp .LL61
.LL61:
	# $162.0 @u64 = 18446744073709551615
	.loc 1 45 0
	mov rax, 18446744073709551615
	# $163.0 @u64 = 0
	mov rax, 0
	# arg @u64 18446744073709551615
	# arg @u64 0
	# $166.0 @s32 = call[arkoi] branches_u64, 2
	mov rdi, 18446744073709551615
	mov rsi, 0
	call "arkoi_branches_u64"
	# $167.0 @s32 = 44
	.loc 1 45 0
	mov ecx, 44
	# $168.0 @bool = neq @s32 $166.0, 44
	cmp eax, 44
	# if $168.0 then L62 else L63
	jne .LL62
	jmp .LL63
.LL63:
	# goto L64
	jmp .LL64
.LL64:
	# $170.0 @s32 = 1
	.loc 1 47 0
	mov eax, 1
	# $171.0 @s32 = 2
	mov eax, 2
	# arg @s32 1
	# arg @s32 2
	# $174.0 @s32 = call[arkoi] kept, 2
	mov edi, 1
	mov esi, 2
	call "arkoi_kept"
	mov ecx, eax
	# $175.0 @s32 = 2
	.loc 1 47 0
	mov eax, 2
	# $176.0 @bool = neq @s32 $174.0, 2
	cmp ecx, 2
	# if $176.0 then L65 else L66
	jne .LL65
	jmp .LL66
.LL66:
	# goto L67
	jmp .LL67
.LL67:
	# $178.0 @s32 = 2
	.loc 1 49 0
	mov eax, 2
	# $179.0 @s32 = 1
	mov eax, 1
	# arg @s32 2
	# arg @s32 1
	# $182.0 @s32 = call[arkoi] kept, 2
	mov edi, 2
	mov esi, 1
	call "arkoi_kept"
	mov ecx, eax
	# $183.0 @s32 = 0
	.loc 1 49 0
	mov eax, 0
	# $184.0 @bool = neq @s32 $182.0, 0
	cmp ecx, 0
	# if $184.0 then L68 else L69
	jne .LL68
	jmp .LL69
.LL69:
	# $186.0 @s32 = 0
	.loc 1 51 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.23 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $187.0 @s32 = $01.23
	# ret $187.0
	leave
	ret
.LL68:
	# $185.0 @s32 = 23
	.loc 1 50 0
	mov eax, 23
	# $01.1 @s32 = 23
	mov eax, 23
	# $01.23 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL65:
	# $177.0 @s32 = 22
	.loc 1 48 0
	mov eax, 22
	# $01.2 @s32 = 22
	mov eax, 22
	# $01.23 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL62:
	# $169.0 @s32 = 21
	.loc 1 46 0
	mov eax, 21
	# $01.3 @s32 = 21
	mov eax, 21
	# $01.23 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL59:
	# $161.0 @s32 = 20
	.loc 1 44 0
	mov eax, 20
	# $01.4 @s32 = 20
	mov eax, 20
	# $01.23 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL56:
	# $153.0 @s32 = 19
	.loc 1 42 0
	mov eax, 19
	# $01.5 @s32 = 19
	mov eax, 19
	# $01.23 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL53:
	# $145.0 @s32 = 18
	.loc 1 40 0
	mov eax, 18
	# $01.6 @s32 = 18
	mov eax, 18
	# $01.23 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL50:
	# $137.0 @s32 = 17
	.loc 1 38 0
	mov eax, 17
	# $01.7 @s32 = 17
	mov eax, 17
	# $01.23 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL47:
	# $129.0 @s32 = 16
	.loc 1 36 0
	mov eax, 16
	# $01.8 @s32 = 16
	mov eax, 16
	# $01.23 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL44:
	# $121.0 @s32 = 15
	.loc 1 34 0
	mov eax, 15
	# $01.9 @s32 = 15
	mov eax, 15
	# $01.23 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL41:
	# $113.0 @s32 = 14
	.loc 1 32 0
	mov eax, 14
	# $01.10 @s32 = 14
	mov eax, 14
	# $01.23 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL38:
	# $105.0 @s32 = 13
	.loc 1 30 0
	mov eax, 13
	# $01.11 @s32 = 13
	mov eax, 13
	# $01.23 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL35:
	# $97.0 @s32 = 12
	.loc 1 28 0
	mov eax, 12
	# $01.12 @s32 = 12
	mov eax, 12
	# $01.23 @s32 = $01.12
	# goto L1
	jmp .LL1
.LL32:
	# $89.0 @s32 = 11
	.loc 1 26 0
	mov eax, 11
	# $01.13 @s32 = 11
	mov eax, 11
	# $01.23 @s32 = $01.13
	# goto L1
	jmp .LL1
.LL29:
	# $81.0 @s32 = 10
	.loc 1 24 0
	mov eax, 10
	# $01.14 @s32 = 10
	mov eax, 10
	# $01.23 @s32 = $01.14
	# goto L1
	jmp .LL1
.LL26:
	# $73.0 @s32 = 9
	.loc 1 22 0
	mov eax, 9
	# $01.15 @s32 = 9
	mov eax, 9
	# $01.23 @s32 = $01.15
	# goto L1
	jmp .LL1
.LL23:
	# $65.0 @s32 = 8
	.loc 1 20 0
	mov eax, 8
	# $01.16 @s32 = 8
	mov eax, 8
	# $01.23 @s32 = $01.16
	# goto L1
	jmp .LL1
.LL20:
	# $57.0 @s32 = 7
	.loc 1 18 0
	mov eax, 7
	# $01.17 @s32 = 7
	mov eax, 7
	# $01.23 @s32 = $01.17
	# goto L1
	jmp .LL1
.LL17:
	# $49.0 @s32 = 6
	.loc 1 16 0
	mov eax, 6
	# $01.18 @s32 = 6
	mov eax, 6
	# $01.23 @s32 = $01.18
	# goto L1
	jmp .LL1
.LL14:
	# $41.0 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $01.19 @s32 = 5
	mov eax, 5
	# $01.23 @s32 = $01.19
	# goto L1
	jmp .LL1
.LL11:
	# $33.0 @s32 = 4
	.loc 1 12 0
	mov eax, 4
	# $01.20 @s32 = 4
	mov eax, 4
	# $01.23 @s32 = $01.20
	# goto L1
	jmp .LL1
.LL8:
	# $25.0 @s32 = 3
	.loc 1 10 0
	mov eax, 3
	# $01.21 @s32 = 3
	mov eax, 3
	# $01.23 @s32 = $01.21
	# goto L1
	jmp .LL1
.LL5:
	# $17.0 @s32 = 2
	.loc 1 8 0
	mov eax, 2
	# $01.22 @s32 = 2
	mov eax, 2
	# $01.23 @s32 = $01.22
	# goto L1
	jmp .LL1
.LL2:
	# $09.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.24 @s32 = 1
	mov eax, 1
	# $01.23 @s32 = $01.24
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_branches_s8"
.type "arkoi_branches_s8", @function
"arkoi_branches_s8":
	# $02.0 @s8 = $a.0
	mov cl, dil
	# $03.0 @s8 = $b.0
	mov dl, sil
	# $05.0 @s32 = 0
	.loc 1 54 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @s8 = $02.0
	.loc 1 55 0
	mov sil, cl
	# $07.0 @s8 = $03.0
	mov dil, dl
	# $08.0 @bool = lth @s8 $06.0, $07.0
	cmp sil, dil
	# if $08.0 then L73 else L74
	jl .LL73
	jmp .LL74
.LL74:
	# $04.1 @s32 = $04.0
	# goto L75
	jmp .LL75
.LL75:
	# $13.0 @s8 = $02.0
	.loc 1 57 0
	mov sil, cl
	# $14.0 @s8 = $03.0
	mov dil, dl
	# $15.0 @bool = loe @s8 $13.0, $14.0
	cmp sil, dil
	# if $15.0 then L78 else L79
	jle .LL78
	jmp .LL79
.LL79:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L80
	jmp .LL80
.LL80:
	# $20.0 @s8 = $02.0
	.loc 1 59 0
	mov dil, cl
	# $21.0 @s8 = $03.0
	mov al, dl
	# $22.0 @bool = gth @s8 $20.0, $21.0
	cmp dil, al
	# if $22.0 then L83 else L84
	jg .LL83
	jmp .LL84
.LL84:
	# $04.3 @s32 = $04.2
	# goto L85
	jmp .LL85
.LL85:
	# $27.0 @s8 = $02.0
	.loc 1 61 0
	mov al, cl
	# $28.0 @s8 = $03.0
	mov dil, dl
	# $29.0 @bool = goe @s8 $27.0, $28.0
	cmp al, dil
	# if $29.0 then L88 else L89
	jge .LL88
	jmp .LL89
.LL89:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L90
	jmp .LL90
.LL90:
	# $34.0 @s8 = $02.0
	.loc 1 63 0
	mov al, cl
	# $35.0 @s8 = $03.0
	mov sil, dl
	# $36.0 @bool = equ @s8 $34.0, $35.0
	cmp al, sil
	# if $36.0 then L93 else L94
	je .LL93
	jmp .LL94
.LL94:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L95
	jmp .LL95
.LL95:
	# $41.0 @s8 = $02.0
	.loc 1 65 0
	# $42.0 @s8 = $03.0
	mov al, dl
	# $43.0 @bool = neq @s8 $41.0, $42.0
	cmp cl, al
	# if $43.0 then L98 else L99
	jne .LL98
	jmp .LL99
.LL99:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L100
	jmp .LL100
.LL100:
	# $48.0 @s32 = $04.6
	.loc 1 67 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL98:
	# $44.0 @s32 = $04.5
	.loc 1 66 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L101 else L102
	jo .LL101
	jmp .LL102
.LL102:
	# $04.7 @s32 = $46.0
	.loc 1 66 0
	# $04.6 @s32 = $04.7
	# goto L100
	jmp .LL100
.LL101:
	# stop "The sum doesn't fit into @s32"
	.loc 1 66 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 89
	jmp .Lstop
.LL93:
	# $37.0 @s32 = $04.4
	.loc 1 64 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L96 else L97
	jo .LL96
	jmp .LL97
.LL97:
	# $04.8 @s32 = $39.0
	.loc 1 64 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L95
	jmp .LL95
.LL96:
	# stop "The sum doesn't fit into @s32"
	.loc 1 64 0
	lea rsi, QWORD PTR [rip + .Ltext1]
	mov rdx, 89
	jmp .Lstop
.LL88:
	# $30.0 @s32 = $04.3
	.loc 1 62 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L91 else L92
	jo .LL91
	jmp .LL92
.LL92:
	# $04.9 @s32 = $32.0
	.loc 1 62 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L90
	jmp .LL90
.LL91:
	# stop "The sum doesn't fit into @s32"
	.loc 1 62 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 89
	jmp .Lstop
.LL83:
	# $23.0 @s32 = $04.2
	.loc 1 60 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L86 else L87
	jo .LL86
	jmp .LL87
.LL87:
	# $04.10 @s32 = $25.0
	.loc 1 60 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L85
	jmp .LL85
.LL86:
	# stop "The sum doesn't fit into @s32"
	.loc 1 60 0
	lea rsi, QWORD PTR [rip + .Ltext3]
	mov rdx, 89
	jmp .Lstop
.LL78:
	# $16.0 @s32 = $04.1
	.loc 1 58 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L81 else L82
	jo .LL81
	jmp .LL82
.LL82:
	# $04.11 @s32 = $18.0
	.loc 1 58 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L80
	jmp .LL80
.LL81:
	# stop "The sum doesn't fit into @s32"
	.loc 1 58 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 89
	jmp .Lstop
.LL73:
	# $09.0 @s32 = 0
	.loc 1 56 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L76 else L77
	jo .LL76
	jmp .LL77
.LL77:
	# $04.12 @s32 = $11.0
	.loc 1 56 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L75
	jmp .LL75
.LL76:
	# stop "The sum doesn't fit into @s32"
	.loc 1 56 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_branches_s8", .-"arkoi_branches_s8"

.global "arkoi_branches_u8"
.type "arkoi_branches_u8", @function
"arkoi_branches_u8":
	# $02.0 @u8 = $a.0
	mov cl, dil
	# $03.0 @u8 = $b.0
	mov dl, sil
	# $05.0 @s32 = 0
	.loc 1 70 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @u8 = $02.0
	.loc 1 71 0
	mov sil, cl
	# $07.0 @u8 = $03.0
	mov dil, dl
	# $08.0 @bool = lth @u8 $06.0, $07.0
	cmp sil, dil
	# if $08.0 then L105 else L106
	jb .LL105
	jmp .LL106
.LL106:
	# $04.1 @s32 = $04.0
	# goto L107
	jmp .LL107
.LL107:
	# $13.0 @u8 = $02.0
	.loc 1 73 0
	mov sil, cl
	# $14.0 @u8 = $03.0
	mov dil, dl
	# $15.0 @bool = loe @u8 $13.0, $14.0
	cmp sil, dil
	# if $15.0 then L110 else L111
	jbe .LL110
	jmp .LL111
.LL111:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L112
	jmp .LL112
.LL112:
	# $20.0 @u8 = $02.0
	.loc 1 75 0
	mov dil, cl
	# $21.0 @u8 = $03.0
	mov al, dl
	# $22.0 @bool = gth @u8 $20.0, $21.0
	cmp dil, al
	# if $22.0 then L115 else L116
	ja .LL115
	jmp .LL116
.LL116:
	# $04.3 @s32 = $04.2
	# goto L117
	jmp .LL117
.LL117:
	# $27.0 @u8 = $02.0
	.loc 1 77 0
	mov al, cl
	# $28.0 @u8 = $03.0
	mov dil, dl
	# $29.0 @bool = goe @u8 $27.0, $28.0
	cmp al, dil
	# if $29.0 then L120 else L121
	jae .LL120
	jmp .LL121
.LL121:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L122
	jmp .LL122
.LL122:
	# $34.0 @u8 = $02.0
	.loc 1 79 0
	mov al, cl
	# $35.0 @u8 = $03.0
	mov sil, dl
	# $36.0 @bool = equ @u8 $34.0, $35.0
	cmp al, sil
	# if $36.0 then L125 else L126
	je .LL125
	jmp .LL126
.LL126:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L127
	jmp .LL127
.LL127:
	# $41.0 @u8 = $02.0
	.loc 1 81 0
	# $42.0 @u8 = $03.0
	mov al, dl
	# $43.0 @bool = neq @u8 $41.0, $42.0
	cmp cl, al
	# if $43.0 then L130 else L131
	jne .LL130
	jmp .LL131
.LL131:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L132
	jmp .LL132
.LL132:
	# $48.0 @s32 = $04.6
	.loc 1 83 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL130:
	# $44.0 @s32 = $04.5
	.loc 1 82 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L133 else L134
	jo .LL133
	jmp .LL134
.LL134:
	# $04.7 @s32 = $46.0
	.loc 1 82 0
	# $04.6 @s32 = $04.7
	# goto L132
	jmp .LL132
.LL133:
	# stop "The sum doesn't fit into @s32"
	.loc 1 82 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 89
	jmp .Lstop
.LL125:
	# $37.0 @s32 = $04.4
	.loc 1 80 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L128 else L129
	jo .LL128
	jmp .LL129
.LL129:
	# $04.8 @s32 = $39.0
	.loc 1 80 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L127
	jmp .LL127
.LL128:
	# stop "The sum doesn't fit into @s32"
	.loc 1 80 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 89
	jmp .Lstop
.LL120:
	# $30.0 @s32 = $04.3
	.loc 1 78 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L123 else L124
	jo .LL123
	jmp .LL124
.LL124:
	# $04.9 @s32 = $32.0
	.loc 1 78 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L122
	jmp .LL122
.LL123:
	# stop "The sum doesn't fit into @s32"
	.loc 1 78 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	mov rdx, 89
	jmp .Lstop
.LL115:
	# $23.0 @s32 = $04.2
	.loc 1 76 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L118 else L119
	jo .LL118
	jmp .LL119
.LL119:
	# $04.10 @s32 = $25.0
	.loc 1 76 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L117
	jmp .LL117
.LL118:
	# stop "The sum doesn't fit into @s32"
	.loc 1 76 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 89
	jmp .Lstop
.LL110:
	# $16.0 @s32 = $04.1
	.loc 1 74 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L113 else L114
	jo .LL113
	jmp .LL114
.LL114:
	# $04.11 @s32 = $18.0
	.loc 1 74 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L112
	jmp .LL112
.LL113:
	# stop "The sum doesn't fit into @s32"
	.loc 1 74 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 89
	jmp .Lstop
.LL105:
	# $09.0 @s32 = 0
	.loc 1 72 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L108 else L109
	jo .LL108
	jmp .LL109
.LL109:
	# $04.12 @s32 = $11.0
	.loc 1 72 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L107
	jmp .LL107
.LL108:
	# stop "The sum doesn't fit into @s32"
	.loc 1 72 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_branches_u8", .-"arkoi_branches_u8"

.global "arkoi_branches_s16"
.type "arkoi_branches_s16", @function
"arkoi_branches_s16":
	# $02.0 @s16 = $a.0
	mov cx, di
	# $03.0 @s16 = $b.0
	mov dx, si
	# $05.0 @s32 = 0
	.loc 1 86 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @s16 = $02.0
	.loc 1 87 0
	mov si, cx
	# $07.0 @s16 = $03.0
	mov di, dx
	# $08.0 @bool = lth @s16 $06.0, $07.0
	cmp si, di
	# if $08.0 then L137 else L138
	jl .LL137
	jmp .LL138
.LL138:
	# $04.1 @s32 = $04.0
	# goto L139
	jmp .LL139
.LL139:
	# $13.0 @s16 = $02.0
	.loc 1 89 0
	mov si, cx
	# $14.0 @s16 = $03.0
	mov di, dx
	# $15.0 @bool = loe @s16 $13.0, $14.0
	cmp si, di
	# if $15.0 then L142 else L143
	jle .LL142
	jmp .LL143
.LL143:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L144
	jmp .LL144
.LL144:
	# $20.0 @s16 = $02.0
	.loc 1 91 0
	mov di, cx
	# $21.0 @s16 = $03.0
	mov ax, dx
	# $22.0 @bool = gth @s16 $20.0, $21.0
	cmp di, ax
	# if $22.0 then L147 else L148
	jg .LL147
	jmp .LL148
.LL148:
	# $04.3 @s32 = $04.2
	# goto L149
	jmp .LL149
.LL149:
	# $27.0 @s16 = $02.0
	.loc 1 93 0
	mov ax, cx
	# $28.0 @s16 = $03.0
	mov di, dx
	# $29.0 @bool = goe @s16 $27.0, $28.0
	cmp ax, di
	# if $29.0 then L152 else L153
	jge .LL152
	jmp .LL153
.LL153:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L154
	jmp .LL154
.LL154:
	# $34.0 @s16 = $02.0
	.loc 1 95 0
	mov ax, cx
	# $35.0 @s16 = $03.0
	mov si, dx
	# $36.0 @bool = equ @s16 $34.0, $35.0
	cmp ax, si
	# if $36.0 then L157 else L158
	je .LL157
	jmp .LL158
.LL158:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L159
	jmp .LL159
.LL159:
	# $41.0 @s16 = $02.0
	.loc 1 97 0
	# $42.0 @s16 = $03.0
	mov ax, dx
	# $43.0 @bool = neq @s16 $41.0, $42.0
	cmp cx, ax
	# if $43.0 then L162 else L163
	jne .LL162
	jmp .LL163
.LL163:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L164
	jmp .LL164
.LL164:
	# $48.0 @s32 = $04.6
	.loc 1 99 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL162:
	# $44.0 @s32 = $04.5
	.loc 1 98 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L165 else L166
	jo .LL165
	jmp .LL166
.LL166:
	# $04.7 @s32 = $46.0
	.loc 1 98 0
	# $04.6 @s32 = $04.7
	# goto L164
	jmp .LL164
.LL165:
	# stop "The sum doesn't fit into @s32"
	.loc 1 98 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 89
	jmp .Lstop
.LL157:
	# $37.0 @s32 = $04.4
	.loc 1 96 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L160 else L161
	jo .LL160
	jmp .LL161
.LL161:
	# $04.8 @s32 = $39.0
	.loc 1 96 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L159
	jmp .LL159
.LL160:
	# stop "The sum doesn't fit into @s32"
	.loc 1 96 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	mov rdx, 89
	jmp .Lstop
.LL152:
	# $30.0 @s32 = $04.3
	.loc 1 94 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L155 else L156
	jo .LL155
	jmp .LL156
.LL156:
	# $04.9 @s32 = $32.0
	.loc 1 94 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L154
	jmp .LL154
.LL155:
	# stop "The sum doesn't fit into @s32"
	.loc 1 94 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 89
	jmp .Lstop
.LL147:
	# $23.0 @s32 = $04.2
	.loc 1 92 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L150 else L151
	jo .LL150
	jmp .LL151
.LL151:
	# $04.10 @s32 = $25.0
	.loc 1 92 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L149
	jmp .LL149
.LL150:
	# stop "The sum doesn't fit into @s32"
	.loc 1 92 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	mov rdx, 89
	jmp .Lstop
.LL142:
	# $16.0 @s32 = $04.1
	.loc 1 90 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L145 else L146
	jo .LL145
	jmp .LL146
.LL146:
	# $04.11 @s32 = $18.0
	.loc 1 90 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L144
	jmp .LL144
.LL145:
	# stop "The sum doesn't fit into @s32"
	.loc 1 90 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	mov rdx, 89
	jmp .Lstop
.LL137:
	# $09.0 @s32 = 0
	.loc 1 88 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L140 else L141
	jo .LL140
	jmp .LL141
.LL141:
	# $04.12 @s32 = $11.0
	.loc 1 88 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L139
	jmp .LL139
.LL140:
	# stop "The sum doesn't fit into @s32"
	.loc 1 88 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	mov rdx, 89
	jmp .Lstop
.size "arkoi_branches_s16", .-"arkoi_branches_s16"

.global "arkoi_branches_u16"
.type "arkoi_branches_u16", @function
"arkoi_branches_u16":
	# $02.0 @u16 = $a.0
	mov cx, di
	# $03.0 @u16 = $b.0
	mov dx, si
	# $05.0 @s32 = 0
	.loc 1 102 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @u16 = $02.0
	.loc 1 103 0
	mov si, cx
	# $07.0 @u16 = $03.0
	mov di, dx
	# $08.0 @bool = lth @u16 $06.0, $07.0
	cmp si, di
	# if $08.0 then L169 else L170
	jb .LL169
	jmp .LL170
.LL170:
	# $04.1 @s32 = $04.0
	# goto L171
	jmp .LL171
.LL171:
	# $13.0 @u16 = $02.0
	.loc 1 105 0
	mov si, cx
	# $14.0 @u16 = $03.0
	mov di, dx
	# $15.0 @bool = loe @u16 $13.0, $14.0
	cmp si, di
	# if $15.0 then L174 else L175
	jbe .LL174
	jmp .LL175
.LL175:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L176
	jmp .LL176
.LL176:
	# $20.0 @u16 = $02.0
	.loc 1 107 0
	mov di, cx
	# $21.0 @u16 = $03.0
	mov ax, dx
	# $22.0 @bool = gth @u16 $20.0, $21.0
	cmp di, ax
	# if $22.0 then L179 else L180
	ja .LL179
	jmp .LL180
.LL180:
	# $04.3 @s32 = $04.2
	# goto L181
	jmp .LL181
.LL181:
	# $27.0 @u16 = $02.0
	.loc 1 109 0
	mov ax, cx
	# $28.0 @u16 = $03.0
	mov di, dx
	# $29.0 @bool = goe @u16 $27.0, $28.0
	cmp ax, di
	# if $29.0 then L184 else L185
	jae .LL184
	jmp .LL185
.LL185:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L186
	jmp .LL186
.LL186:
	# $34.0 @u16 = $02.0
	.loc 1 111 0
	mov ax, cx
	# $35.0 @u16 = $03.0
	mov si, dx
	# $36.0 @bool = equ @u16 $34.0, $35.0
	cmp ax, si
	# if $36.0 then L189 else L190
	je .LL189
	jmp .LL190
.LL190:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L191
	jmp .LL191
.LL191:
	# $41.0 @u16 = $02.0
	.loc 1 113 0
	# $42.0 @u16 = $03.0
	mov ax, dx
	# $43.0 @bool = neq @u16 $41.0, $42.0
	cmp cx, ax
	# if $43.0 then L194 else L195
	jne .LL194
	jmp .LL195
.LL195:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L196
	jmp .LL196
.LL196:
	# $48.0 @s32 = $04.6
	.loc 1 115 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL194:
	# $44.0 @s32 = $04.5
	.loc 1 114 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L197 else L198
	jo .LL197
	jmp .LL198
.LL198:
	# $04.7 @s32 = $46.0
	.loc 1 114 0
	# $04.6 @s32 = $04.7
	# goto L196
	jmp .LL196
.LL197:
	# stop "The sum doesn't fit into @s32"
	.loc 1 114 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	mov rdx, 90
	jmp .Lstop
.LL189:
	# $37.0 @s32 = $04.4
	.loc 1 112 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L192 else L193
	jo .LL192
	jmp .LL193
.LL193:
	# $04.8 @s32 = $39.0
	.loc 1 112 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L191
	jmp .LL191
.LL192:
	# stop "The sum doesn't fit into @s32"
	.loc 1 112 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	mov rdx, 90
	jmp .Lstop
.LL184:
	# $30.0 @s32 = $04.3
	.loc 1 110 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L187 else L188
	jo .LL187
	jmp .LL188
.LL188:
	# $04.9 @s32 = $32.0
	.loc 1 110 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L186
	jmp .LL186
.LL187:
	# stop "The sum doesn't fit into @s32"
	.loc 1 110 0
	lea rsi, QWORD PTR [rip + .Ltext20]
	mov rdx, 90
	jmp .Lstop
.LL179:
	# $23.0 @s32 = $04.2
	.loc 1 108 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L182 else L183
	jo .LL182
	jmp .LL183
.LL183:
	# $04.10 @s32 = $25.0
	.loc 1 108 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L181
	jmp .LL181
.LL182:
	# stop "The sum doesn't fit into @s32"
	.loc 1 108 0
	lea rsi, QWORD PTR [rip + .Ltext21]
	mov rdx, 90
	jmp .Lstop
.LL174:
	# $16.0 @s32 = $04.1
	.loc 1 106 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L177 else L178
	jo .LL177
	jmp .LL178
.LL178:
	# $04.11 @s32 = $18.0
	.loc 1 106 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L176
	jmp .LL176
.LL177:
	# stop "The sum doesn't fit into @s32"
	.loc 1 106 0
	lea rsi, QWORD PTR [rip + .Ltext22]
	mov rdx, 90
	jmp .Lstop
.LL169:
	# $09.0 @s32 = 0
	.loc 1 104 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L172 else L173
	jo .LL172
	jmp .LL173
.LL173:
	# $04.12 @s32 = $11.0
	.loc 1 104 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L171
	jmp .LL171
.LL172:
	# stop "The sum doesn't fit into @s32"
	.loc 1 104 0
	lea rsi, QWORD PTR [rip + .Ltext23]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_branches_u16", .-"arkoi_branches_u16"

.global "arkoi_branches_s32"
.type "arkoi_branches_s32", @function
"arkoi_branches_s32":
	# $02.0 @s32 = $a.0
	mov ecx, edi
	# $03.0 @s32 = $b.0
	mov edx, esi
	# $05.0 @s32 = 0
	.loc 1 118 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @s32 = $02.0
	.loc 1 119 0
	mov esi, ecx
	# $07.0 @s32 = $03.0
	mov edi, edx
	# $08.0 @bool = lth @s32 $06.0, $07.0
	cmp esi, edi
	# if $08.0 then L201 else L202
	jl .LL201
	jmp .LL202
.LL202:
	# $04.1 @s32 = $04.0
	# goto L203
	jmp .LL203
.LL203:
	# $13.0 @s32 = $02.0
	.loc 1 121 0
	mov esi, ecx
	# $14.0 @s32 = $03.0
	mov edi, edx
	# $15.0 @bool = loe @s32 $13.0, $14.0
	cmp esi, edi
	# if $15.0 then L206 else L207
	jle .LL206
	jmp .LL207
.LL207:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L208
	jmp .LL208
.LL208:
	# $20.0 @s32 = $02.0
	.loc 1 123 0
	mov edi, ecx
	# $21.0 @s32 = $03.0
	mov eax, edx
	# $22.0 @bool = gth @s32 $20.0, $21.0
	cmp edi, eax
	# if $22.0 then L211 else L212
	jg .LL211
	jmp .LL212
.LL212:
	# $04.3 @s32 = $04.2
	# goto L213
	jmp .LL213
.LL213:
	# $27.0 @s32 = $02.0
	.loc 1 125 0
	mov eax, ecx
	# $28.0 @s32 = $03.0
	mov edi, edx
	# $29.0 @bool = goe @s32 $27.0, $28.0
	cmp eax, edi
	# if $29.0 then L216 else L217
	jge .LL216
	jmp .LL217
.LL217:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L218
	jmp .LL218
.LL218:
	# $34.0 @s32 = $02.0
	.loc 1 127 0
	mov eax, ecx
	# $35.0 @s32 = $03.0
	mov esi, edx
	# $36.0 @bool = equ @s32 $34.0, $35.0
	cmp eax, esi
	# if $36.0 then L221 else L222
	je .LL221
	jmp .LL222
.LL222:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L223
	jmp .LL223
.LL223:
	# $41.0 @s32 = $02.0
	.loc 1 129 0
	# $42.0 @s32 = $03.0
	mov eax, edx
	# $43.0 @bool = neq @s32 $41.0, $42.0
	cmp ecx, eax
	# if $43.0 then L226 else L227
	jne .LL226
	jmp .LL227
.LL227:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L228
	jmp .LL228
.LL228:
	# $48.0 @s32 = $04.6
	.loc 1 131 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL226:
	# $44.0 @s32 = $04.5
	.loc 1 130 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L229 else L230
	jo .LL229
	jmp .LL230
.LL230:
	# $04.7 @s32 = $46.0
	.loc 1 130 0
	# $04.6 @s32 = $04.7
	# goto L228
	jmp .LL228
.LL229:
	# stop "The sum doesn't fit into @s32"
	.loc 1 130 0
	lea rsi, QWORD PTR [rip + .Ltext24]
	mov rdx, 90
	jmp .Lstop
.LL221:
	# $37.0 @s32 = $04.4
	.loc 1 128 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L224 else L225
	jo .LL224
	jmp .LL225
.LL225:
	# $04.8 @s32 = $39.0
	.loc 1 128 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L223
	jmp .LL223
.LL224:
	# stop "The sum doesn't fit into @s32"
	.loc 1 128 0
	lea rsi, QWORD PTR [rip + .Ltext25]
	mov rdx, 90
	jmp .Lstop
.LL216:
	# $30.0 @s32 = $04.3
	.loc 1 126 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L219 else L220
	jo .LL219
	jmp .LL220
.LL220:
	# $04.9 @s32 = $32.0
	.loc 1 126 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L218
	jmp .LL218
.LL219:
	# stop "The sum doesn't fit into @s32"
	.loc 1 126 0
	lea rsi, QWORD PTR [rip + .Ltext26]
	mov rdx, 90
	jmp .Lstop
.LL211:
	# $23.0 @s32 = $04.2
	.loc 1 124 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L214 else L215
	jo .LL214
	jmp .LL215
.LL215:
	# $04.10 @s32 = $25.0
	.loc 1 124 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L213
	jmp .LL213
.LL214:
	# stop "The sum doesn't fit into @s32"
	.loc 1 124 0
	lea rsi, QWORD PTR [rip + .Ltext27]
	mov rdx, 90
	jmp .Lstop
.LL206:
	# $16.0 @s32 = $04.1
	.loc 1 122 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L209 else L210
	jo .LL209
	jmp .LL210
.LL210:
	# $04.11 @s32 = $18.0
	.loc 1 122 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L208
	jmp .LL208
.LL209:
	# stop "The sum doesn't fit into @s32"
	.loc 1 122 0
	lea rsi, QWORD PTR [rip + .Ltext28]
	mov rdx, 90
	jmp .Lstop
.LL201:
	# $09.0 @s32 = 0
	.loc 1 120 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L204 else L205
	jo .LL204
	jmp .LL205
.LL205:
	# $04.12 @s32 = $11.0
	.loc 1 120 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L203
	jmp .LL203
.LL204:
	# stop "The sum doesn't fit into @s32"
	.loc 1 120 0
	lea rsi, QWORD PTR [rip + .Ltext29]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_branches_s32", .-"arkoi_branches_s32"

.global "arkoi_branches_u32"
.type "arkoi_branches_u32", @function
"arkoi_branches_u32":
	# $02.0 @u32 = $a.0
	mov ecx, edi
	# $03.0 @u32 = $b.0
	mov edx, esi
	# $05.0 @s32 = 0
	.loc 1 134 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @u32 = $02.0
	.loc 1 135 0
	mov esi, ecx
	# $07.0 @u32 = $03.0
	mov edi, edx
	# $08.0 @bool = lth @u32 $06.0, $07.0
	cmp esi, edi
	# if $08.0 then L233 else L234
	jb .LL233
	jmp .LL234
.LL234:
	# $04.1 @s32 = $04.0
	# goto L235
	jmp .LL235
.LL235:
	# $13.0 @u32 = $02.0
	.loc 1 137 0
	mov esi, ecx
	# $14.0 @u32 = $03.0
	mov edi, edx
	# $15.0 @bool = loe @u32 $13.0, $14.0
	cmp esi, edi
	# if $15.0 then L238 else L239
	jbe .LL238
	jmp .LL239
.LL239:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L240
	jmp .LL240
.LL240:
	# $20.0 @u32 = $02.0
	.loc 1 139 0
	mov edi, ecx
	# $21.0 @u32 = $03.0
	mov eax, edx
	# $22.0 @bool = gth @u32 $20.0, $21.0
	cmp edi, eax
	# if $22.0 then L243 else L244
	ja .LL243
	jmp .LL244
.LL244:
	# $04.3 @s32 = $04.2
	# goto L245
	jmp .LL245
.LL245:
	# $27.0 @u32 = $02.0
	.loc 1 141 0
	mov eax, ecx
	# $28.0 @u32 = $03.0
	mov edi, edx
	# $29.0 @bool = goe @u32 $27.0, $28.0
	cmp eax, edi
	# if $29.0 then L248 else L249
	jae .LL248
	jmp .LL249
.LL249:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L250
	jmp .LL250
.LL250:
	# $34.0 @u32 = $02.0
	.loc 1 143 0
	mov eax, ecx
	# $35.0 @u32 = $03.0
	mov esi, edx
	# $36.0 @bool = equ @u32 $34.0, $35.0
	cmp eax, esi
	# if $36.0 then L253 else L254
	je .LL253
	jmp .LL254
.LL254:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L255
	jmp .LL255
.LL255:
	# $41.0 @u32 = $02.0
	.loc 1 145 0
	# $42.0 @u32 = $03.0
	mov eax, edx
	# $43.0 @bool = neq @u32 $41.0, $42.0
	cmp ecx, eax
	# if $43.0 then L258 else L259
	jne .LL258
	jmp .LL259
.LL259:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L260
	jmp .LL260
.LL260:
	# $48.0 @s32 = $04.6
	.loc 1 147 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL258:
	# $44.0 @s32 = $04.5
	.loc 1 146 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L261 else L262
	jo .LL261
	jmp .LL262
.LL262:
	# $04.7 @s32 = $46.0
	.loc 1 146 0
	# $04.6 @s32 = $04.7
	# goto L260
	jmp .LL260
.LL261:
	# stop "The sum doesn't fit into @s32"
	.loc 1 146 0
	lea rsi, QWORD PTR [rip + .Ltext30]
	mov rdx, 90
	jmp .Lstop
.LL253:
	# $37.0 @s32 = $04.4
	.loc 1 144 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L256 else L257
	jo .LL256
	jmp .LL257
.LL257:
	# $04.8 @s32 = $39.0
	.loc 1 144 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L255
	jmp .LL255
.LL256:
	# stop "The sum doesn't fit into @s32"
	.loc 1 144 0
	lea rsi, QWORD PTR [rip + .Ltext31]
	mov rdx, 90
	jmp .Lstop
.LL248:
	# $30.0 @s32 = $04.3
	.loc 1 142 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L251 else L252
	jo .LL251
	jmp .LL252
.LL252:
	# $04.9 @s32 = $32.0
	.loc 1 142 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L250
	jmp .LL250
.LL251:
	# stop "The sum doesn't fit into @s32"
	.loc 1 142 0
	lea rsi, QWORD PTR [rip + .Ltext32]
	mov rdx, 90
	jmp .Lstop
.LL243:
	# $23.0 @s32 = $04.2
	.loc 1 140 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L246 else L247
	jo .LL246
	jmp .LL247
.LL247:
	# $04.10 @s32 = $25.0
	.loc 1 140 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L245
	jmp .LL245
.LL246:
	# stop "The sum doesn't fit into @s32"
	.loc 1 140 0
	lea rsi, QWORD PTR [rip + .Ltext33]
	mov rdx, 90
	jmp .Lstop
.LL238:
	# $16.0 @s32 = $04.1
	.loc 1 138 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L241 else L242
	jo .LL241
	jmp .LL242
.LL242:
	# $04.11 @s32 = $18.0
	.loc 1 138 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L240
	jmp .LL240
.LL241:
	# stop "The sum doesn't fit into @s32"
	.loc 1 138 0
	lea rsi, QWORD PTR [rip + .Ltext34]
	mov rdx, 90
	jmp .Lstop
.LL233:
	# $09.0 @s32 = 0
	.loc 1 136 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L236 else L237
	jo .LL236
	jmp .LL237
.LL237:
	# $04.12 @s32 = $11.0
	.loc 1 136 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L235
	jmp .LL235
.LL236:
	# stop "The sum doesn't fit into @s32"
	.loc 1 136 0
	lea rsi, QWORD PTR [rip + .Ltext35]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_branches_u32", .-"arkoi_branches_u32"

.global "arkoi_branches_s64"
.type "arkoi_branches_s64", @function
"arkoi_branches_s64":
	# $02.0 @s64 = $a.0
	mov rcx, rdi
	# $03.0 @s64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 150 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @s64 = $02.0
	.loc 1 151 0
	mov rsi, rcx
	# $07.0 @s64 = $03.0
	mov rdi, rdx
	# $08.0 @bool = lth @s64 $06.0, $07.0
	cmp rsi, rdi
	# if $08.0 then L265 else L266
	jl .LL265
	jmp .LL266
.LL266:
	# $04.1 @s32 = $04.0
	# goto L267
	jmp .LL267
.LL267:
	# $13.0 @s64 = $02.0
	.loc 1 153 0
	mov rsi, rcx
	# $14.0 @s64 = $03.0
	mov rdi, rdx
	# $15.0 @bool = loe @s64 $13.0, $14.0
	cmp rsi, rdi
	# if $15.0 then L270 else L271
	jle .LL270
	jmp .LL271
.LL271:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L272
	jmp .LL272
.LL272:
	# $20.0 @s64 = $02.0
	.loc 1 155 0
	mov rdi, rcx
	# $21.0 @s64 = $03.0
	mov rax, rdx
	# $22.0 @bool = gth @s64 $20.0, $21.0
	cmp rdi, rax
	# if $22.0 then L275 else L276
	jg .LL275
	jmp .LL276
.LL276:
	# $04.3 @s32 = $04.2
	# goto L277
	jmp .LL277
.LL277:
	# $27.0 @s64 = $02.0
	.loc 1 157 0
	mov rax, rcx
	# $28.0 @s64 = $03.0
	mov rdi, rdx
	# $29.0 @bool = goe @s64 $27.0, $28.0
	cmp rax, rdi
	# if $29.0 then L280 else L281
	jge .LL280
	jmp .LL281
.LL281:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L282
	jmp .LL282
.LL282:
	# $34.0 @s64 = $02.0
	.loc 1 159 0
	mov rax, rcx
	# $35.0 @s64 = $03.0
	mov rsi, rdx
	# $36.0 @bool = equ @s64 $34.0, $35.0
	cmp rax, rsi
	# if $36.0 then L285 else L286
	je .LL285
	jmp .LL286
.LL286:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L287
	jmp .LL287
.LL287:
	# $41.0 @s64 = $02.0
	.loc 1 161 0
	# $42.0 @s64 = $03.0
	mov rax, rdx
	# $43.0 @bool = neq @s64 $41.0, $42.0
	cmp rcx, rax
	# if $43.0 then L290 else L291
	jne .LL290
	jmp .LL291
.LL291:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L292
	jmp .LL292
.LL292:
	# $48.0 @s32 = $04.6
	.loc 1 163 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL290:
	# $44.0 @s32 = $04.5
	.loc 1 162 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L293 else L294
	jo .LL293
	jmp .LL294
.LL294:
	# $04.7 @s32 = $46.0
	.loc 1 162 0
	# $04.6 @s32 = $04.7
	# goto L292
	jmp .LL292
.LL293:
	# stop "The sum doesn't fit into @s32"
	.loc 1 162 0
	lea rsi, QWORD PTR [rip + .Ltext36]
	mov rdx, 90
	jmp .Lstop
.LL285:
	# $37.0 @s32 = $04.4
	.loc 1 160 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L288 else L289
	jo .LL288
	jmp .LL289
.LL289:
	# $04.8 @s32 = $39.0
	.loc 1 160 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L287
	jmp .LL287
.LL288:
	# stop "The sum doesn't fit into @s32"
	.loc 1 160 0
	lea rsi, QWORD PTR [rip + .Ltext37]
	mov rdx, 90
	jmp .Lstop
.LL280:
	# $30.0 @s32 = $04.3
	.loc 1 158 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L283 else L284
	jo .LL283
	jmp .LL284
.LL284:
	# $04.9 @s32 = $32.0
	.loc 1 158 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L282
	jmp .LL282
.LL283:
	# stop "The sum doesn't fit into @s32"
	.loc 1 158 0
	lea rsi, QWORD PTR [rip + .Ltext38]
	mov rdx, 90
	jmp .Lstop
.LL275:
	# $23.0 @s32 = $04.2
	.loc 1 156 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L278 else L279
	jo .LL278
	jmp .LL279
.LL279:
	# $04.10 @s32 = $25.0
	.loc 1 156 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L277
	jmp .LL277
.LL278:
	# stop "The sum doesn't fit into @s32"
	.loc 1 156 0
	lea rsi, QWORD PTR [rip + .Ltext39]
	mov rdx, 90
	jmp .Lstop
.LL270:
	# $16.0 @s32 = $04.1
	.loc 1 154 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L273 else L274
	jo .LL273
	jmp .LL274
.LL274:
	# $04.11 @s32 = $18.0
	.loc 1 154 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L272
	jmp .LL272
.LL273:
	# stop "The sum doesn't fit into @s32"
	.loc 1 154 0
	lea rsi, QWORD PTR [rip + .Ltext40]
	mov rdx, 90
	jmp .Lstop
.LL265:
	# $09.0 @s32 = 0
	.loc 1 152 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L268 else L269
	jo .LL268
	jmp .LL269
.LL269:
	# $04.12 @s32 = $11.0
	.loc 1 152 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L267
	jmp .LL267
.LL268:
	# stop "The sum doesn't fit into @s32"
	.loc 1 152 0
	lea rsi, QWORD PTR [rip + .Ltext41]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_branches_s64", .-"arkoi_branches_s64"

.global "arkoi_branches_u64"
.type "arkoi_branches_u64", @function
"arkoi_branches_u64":
	# $02.0 @u64 = $a.0
	mov rcx, rdi
	# $03.0 @u64 = $b.0
	mov rdx, rsi
	# $05.0 @s32 = 0
	.loc 1 166 0
	mov eax, 0
	# $04.0 @s32 = 0
	mov eax, 0
	# $06.0 @u64 = $02.0
	.loc 1 167 0
	mov rsi, rcx
	# $07.0 @u64 = $03.0
	mov rdi, rdx
	# $08.0 @bool = lth @u64 $06.0, $07.0
	cmp rsi, rdi
	# if $08.0 then L297 else L298
	jb .LL297
	jmp .LL298
.LL298:
	# $04.1 @s32 = $04.0
	# goto L299
	jmp .LL299
.LL299:
	# $13.0 @u64 = $02.0
	.loc 1 169 0
	mov rsi, rcx
	# $14.0 @u64 = $03.0
	mov rdi, rdx
	# $15.0 @bool = loe @u64 $13.0, $14.0
	cmp rsi, rdi
	# if $15.0 then L302 else L303
	jbe .LL302
	jmp .LL303
.LL303:
	# $04.2 @s32 = $04.1
	mov esi, eax
	# goto L304
	jmp .LL304
.LL304:
	# $20.0 @u64 = $02.0
	.loc 1 171 0
	mov rdi, rcx
	# $21.0 @u64 = $03.0
	mov rax, rdx
	# $22.0 @bool = gth @u64 $20.0, $21.0
	cmp rdi, rax
	# if $22.0 then L307 else L308
	ja .LL307
	jmp .LL308
.LL308:
	# $04.3 @s32 = $04.2
	# goto L309
	jmp .LL309
.LL309:
	# $27.0 @u64 = $02.0
	.loc 1 173 0
	mov rax, rcx
	# $28.0 @u64 = $03.0
	mov rdi, rdx
	# $29.0 @bool = goe @u64 $27.0, $28.0
	cmp rax, rdi
	# if $29.0 then L312 else L313
	jae .LL312
	jmp .LL313
.LL313:
	# $04.4 @s32 = $04.3
	mov edi, esi
	# goto L314
	jmp .LL314
.LL314:
	# $34.0 @u64 = $02.0
	.loc 1 175 0
	mov rax, rcx
	# $35.0 @u64 = $03.0
	mov rsi, rdx
	# $36.0 @bool = equ @u64 $34.0, $35.0
	cmp rax, rsi
	# if $36.0 then L317 else L318
	je .LL317
	jmp .LL318
.LL318:
	# $04.5 @s32 = $04.4
	mov esi, edi
	# goto L319
	jmp .LL319
.LL319:
	# $41.0 @u64 = $02.0
	.loc 1 177 0
	# $42.0 @u64 = $03.0
	mov rax, rdx
	# $43.0 @bool = neq @u64 $41.0, $42.0
	cmp rcx, rax
	# if $43.0 then L322 else L323
	jne .LL322
	jmp .LL323
.LL323:
	# $04.6 @s32 = $04.5
	mov eax, esi
	# goto L324
	jmp .LL324
.LL324:
	# $48.0 @s32 = $04.6
	.loc 1 179 0
	# $01.0 @s32 = $48.0
	# $49.0 @s32 = $01.0
	# ret $49.0
	ret
.LL322:
	# $44.0 @s32 = $04.5
	.loc 1 178 0
	mov ecx, esi
	# $45.0 @s32 = 32
	mov eax, 32
	# $46.0 @s32 = add @s32 $44.0, 32
	mov r10d, ecx
	add r10d, 32
	mov eax, r10d
	# $47.0 @bool = status overflow $46.0
	# if $47.0 then L325 else L326
	jo .LL325
	jmp .LL326
.LL326:
	# $04.7 @s32 = $46.0
	.loc 1 178 0
	# $04.6 @s32 = $04.7
	# goto L324
	jmp .LL324
.LL325:
	# stop "The sum doesn't fit into @s32"
	.loc 1 178 0
	lea rsi, QWORD PTR [rip + .Ltext42]
	mov rdx, 90
	jmp .Lstop
.LL317:
	# $37.0 @s32 = $04.4
	.loc 1 176 0
	mov esi, edi
	# $38.0 @s32 = 16
	mov eax, 16
	# $39.0 @s32 = add @s32 $37.0, 16
	add esi, 16
	# $40.0 @bool = status overflow $39.0
	# if $40.0 then L320 else L321
	jo .LL320
	jmp .LL321
.LL321:
	# $04.8 @s32 = $39.0
	.loc 1 176 0
	mov eax, esi
	# $04.5 @s32 = $04.8
	mov esi, eax
	# goto L319
	jmp .LL319
.LL320:
	# stop "The sum doesn't fit into @s32"
	.loc 1 176 0
	lea rsi, QWORD PTR [rip + .Ltext43]
	mov rdx, 90
	jmp .Lstop
.LL312:
	# $30.0 @s32 = $04.3
	.loc 1 174 0
	# $31.0 @s32 = 8
	mov eax, 8
	# $32.0 @s32 = add @s32 $30.0, 8
	add esi, 8
	# $33.0 @bool = status overflow $32.0
	# if $33.0 then L315 else L316
	jo .LL315
	jmp .LL316
.LL316:
	# $04.9 @s32 = $32.0
	.loc 1 174 0
	mov eax, esi
	# $04.4 @s32 = $04.9
	mov edi, eax
	# goto L314
	jmp .LL314
.LL315:
	# stop "The sum doesn't fit into @s32"
	.loc 1 174 0
	lea rsi, QWORD PTR [rip + .Ltext44]
	mov rdx, 90
	jmp .Lstop
.LL307:
	# $23.0 @s32 = $04.2
	.loc 1 172 0
	mov eax, esi
	# $24.0 @s32 = 4
	mov esi, 4
	# $25.0 @s32 = add @s32 $23.0, 4
	mov r10d, eax
	add r10d, 4
	mov esi, r10d
	# $26.0 @bool = status overflow $25.0
	# if $26.0 then L310 else L311
	jo .LL310
	jmp .LL311
.LL311:
	# $04.10 @s32 = $25.0
	.loc 1 172 0
	mov eax, esi
	# $04.3 @s32 = $04.10
	mov esi, eax
	# goto L309
	jmp .LL309
.LL310:
	# stop "The sum doesn't fit into @s32"
	.loc 1 172 0
	lea rsi, QWORD PTR [rip + .Ltext45]
	mov rdx, 90
	jmp .Lstop
.LL302:
	# $16.0 @s32 = $04.1
	.loc 1 170 0
	# $17.0 @s32 = 2
	mov esi, 2
	# $18.0 @s32 = add @s32 $16.0, 2
	add eax, 2
	# $19.0 @bool = status overflow $18.0
	# if $19.0 then L305 else L306
	jo .LL305
	jmp .LL306
.LL306:
	# $04.11 @s32 = $18.0
	.loc 1 170 0
	# $04.2 @s32 = $04.11
	mov esi, eax
	# goto L304
	jmp .LL304
.LL305:
	# stop "The sum doesn't fit into @s32"
	.loc 1 170 0
	lea rsi, QWORD PTR [rip + .Ltext46]
	mov rdx, 90
	jmp .Lstop
.LL297:
	# $09.0 @s32 = 0
	.loc 1 168 0
	mov eax, 0
	# $10.0 @s32 = 1
	mov eax, 1
	# $11.0 @s32 = add @s32 0, 1
	mov r10d, 0
	add r10d, 1
	mov esi, r10d
	# $12.0 @bool = status overflow $11.0
	# if $12.0 then L300 else L301
	jo .LL300
	jmp .LL301
.LL301:
	# $04.12 @s32 = $11.0
	.loc 1 168 0
	mov eax, esi
	# $04.1 @s32 = $04.12
	# goto L299
	jmp .LL299
.LL300:
	# stop "The sum doesn't fit into @s32"
	.loc 1 168 0
	lea rsi, QWORD PTR [rip + .Ltext47]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_branches_u64", .-"arkoi_branches_u64"

.global "arkoi_kept"
.type "arkoi_kept", @function
"arkoi_kept":
	# $02.0 @s32 = $a.0
	mov eax, edi
	# $03.0 @s32 = $b.0
	mov ecx, esi
	# $05.0 @s32 = $02.0
	.loc 1 183 0
	# $06.0 @s32 = $03.0
	# $07.0 @bool = lth @s32 $05.0, $06.0
	cmp eax, ecx
	setl al
	# $04.0 @bool = $07.0
	mov cl, al
	# $08.0 @bool = $04.0
	.loc 1 184 0
	mov al, cl
	# if $08.0 then L329 else L330
	test al, al
	jne .LL329
	jmp .LL330
.LL330:
	# $14.0 @bool = $04.0
	.loc 1 186 0
	mov al, cl
	# $15.0 @s32 = cast @bool $14.0
	movzx r10d, al
	mov eax, r10d
	# $01.0 @s32 = $15.0
	# $01.1 @s32 = $01.0
	# goto L328
	jmp .LL328
.LL328:
	# $16.0 @s32 = $01.1
	# ret $16.0
	ret
.LL329:
	# $09.0 @bool = $04.0
	.loc 1 185 0
	mov al, cl
	# $10.0 @s32 = cast @bool $09.0
	movzx r10d, al
	mov ecx, r10d
	# $11.0 @s32 = 1
	mov eax, 1
	# $12.0 @s32 = add @s32 $10.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $13.0 @bool = status overflow $12.0
	# if $13.0 then L332 else L333
	jo .LL332
	jmp .LL333
.LL333:
	# $01.2 @s32 = $12.0
	.loc 1 185 0
	# $01.1 @s32 = $01.2
	# goto L328
	jmp .LL328
.LL332:
	# stop "The sum doesn't fit into @s32"
	.loc 1 185 0
	lea rsi, QWORD PTR [rip + .Ltext48]
	mov rdx, 90
	jmp .Lstop
.size "arkoi_kept", .-"arkoi_kept"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/comparison_branches.ark:66:16: The sum doesn't fit into @s32\012"
	.Ltext1: .string	"arkoi_language/e2e/programs/comparison_branches.ark:64:16: The sum doesn't fit into @s32\012"
	.Ltext2: .string	"arkoi_language/e2e/programs/comparison_branches.ark:62:16: The sum doesn't fit into @s32\012"
	.Ltext3: .string	"arkoi_language/e2e/programs/comparison_branches.ark:60:16: The sum doesn't fit into @s32\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/comparison_branches.ark:58:16: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/comparison_branches.ark:56:16: The sum doesn't fit into @s32\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/comparison_branches.ark:82:16: The sum doesn't fit into @s32\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/comparison_branches.ark:80:16: The sum doesn't fit into @s32\012"
	.Ltext8: .string	"arkoi_language/e2e/programs/comparison_branches.ark:78:16: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/comparison_branches.ark:76:16: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/comparison_branches.ark:74:16: The sum doesn't fit into @s32\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/comparison_branches.ark:72:16: The sum doesn't fit into @s32\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/comparison_branches.ark:98:16: The sum doesn't fit into @s32\012"
	.Ltext13: .string	"arkoi_language/e2e/programs/comparison_branches.ark:96:16: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/comparison_branches.ark:94:16: The sum doesn't fit into @s32\012"
	.Ltext15: .string	"arkoi_language/e2e/programs/comparison_branches.ark:92:16: The sum doesn't fit into @s32\012"
	.Ltext16: .string	"arkoi_language/e2e/programs/comparison_branches.ark:90:16: The sum doesn't fit into @s32\012"
	.Ltext17: .string	"arkoi_language/e2e/programs/comparison_branches.ark:88:16: The sum doesn't fit into @s32\012"
	.Ltext18: .string	"arkoi_language/e2e/programs/comparison_branches.ark:114:16: The sum doesn't fit into @s32\012"
	.Ltext19: .string	"arkoi_language/e2e/programs/comparison_branches.ark:112:16: The sum doesn't fit into @s32\012"
	.Ltext20: .string	"arkoi_language/e2e/programs/comparison_branches.ark:110:16: The sum doesn't fit into @s32\012"
	.Ltext21: .string	"arkoi_language/e2e/programs/comparison_branches.ark:108:16: The sum doesn't fit into @s32\012"
	.Ltext22: .string	"arkoi_language/e2e/programs/comparison_branches.ark:106:16: The sum doesn't fit into @s32\012"
	.Ltext23: .string	"arkoi_language/e2e/programs/comparison_branches.ark:104:16: The sum doesn't fit into @s32\012"
	.Ltext24: .string	"arkoi_language/e2e/programs/comparison_branches.ark:130:16: The sum doesn't fit into @s32\012"
	.Ltext25: .string	"arkoi_language/e2e/programs/comparison_branches.ark:128:16: The sum doesn't fit into @s32\012"
	.Ltext26: .string	"arkoi_language/e2e/programs/comparison_branches.ark:126:16: The sum doesn't fit into @s32\012"
	.Ltext27: .string	"arkoi_language/e2e/programs/comparison_branches.ark:124:16: The sum doesn't fit into @s32\012"
	.Ltext28: .string	"arkoi_language/e2e/programs/comparison_branches.ark:122:16: The sum doesn't fit into @s32\012"
	.Ltext29: .string	"arkoi_language/e2e/programs/comparison_branches.ark:120:16: The sum doesn't fit into @s32\012"
	.Ltext30: .string	"arkoi_language/e2e/programs/comparison_branches.ark:146:16: The sum doesn't fit into @s32\012"
	.Ltext31: .string	"arkoi_language/e2e/programs/comparison_branches.ark:144:16: The sum doesn't fit into @s32\012"
	.Ltext32: .string	"arkoi_language/e2e/programs/comparison_branches.ark:142:16: The sum doesn't fit into @s32\012"
	.Ltext33: .string	"arkoi_language/e2e/programs/comparison_branches.ark:140:16: The sum doesn't fit into @s32\012"
	.Ltext34: .string	"arkoi_language/e2e/programs/comparison_branches.ark:138:16: The sum doesn't fit into @s32\012"
	.Ltext35: .string	"arkoi_language/e2e/programs/comparison_branches.ark:136:16: The sum doesn't fit into @s32\012"
	.Ltext36: .string	"arkoi_language/e2e/programs/comparison_branches.ark:162:16: The sum doesn't fit into @s32\012"
	.Ltext37: .string	"arkoi_language/e2e/programs/comparison_branches.ark:160:16: The sum doesn't fit into @s32\012"
	.Ltext38: .string	"arkoi_language/e2e/programs/comparison_branches.ark:158:16: The sum doesn't fit into @s32\012"
	.Ltext39: .string	"arkoi_language/e2e/programs/comparison_branches.ark:156:16: The sum doesn't fit into @s32\012"
	.Ltext40: .string	"arkoi_language/e2e/programs/comparison_branches.ark:154:16: The sum doesn't fit into @s32\012"
	.Ltext41: .string	"arkoi_language/e2e/programs/comparison_branches.ark:152:16: The sum doesn't fit into @s32\012"
	.Ltext42: .string	"arkoi_language/e2e/programs/comparison_branches.ark:178:16: The sum doesn't fit into @s32\012"
	.Ltext43: .string	"arkoi_language/e2e/programs/comparison_branches.ark:176:16: The sum doesn't fit into @s32\012"
	.Ltext44: .string	"arkoi_language/e2e/programs/comparison_branches.ark:174:16: The sum doesn't fit into @s32\012"
	.Ltext45: .string	"arkoi_language/e2e/programs/comparison_branches.ark:172:16: The sum doesn't fit into @s32\012"
	.Ltext46: .string	"arkoi_language/e2e/programs/comparison_branches.ark:170:16: The sum doesn't fit into @s32\012"
	.Ltext47: .string	"arkoi_language/e2e/programs/comparison_branches.ark:168:16: The sum doesn't fit into @s32\012"
	.Ltext48: .string	"arkoi_language/e2e/programs/comparison_branches.ark:185:16: The sum doesn't fit into @s32\012"
