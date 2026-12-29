.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/wrapping_calculations.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $03.0 @u8 = 200
	.loc 1 3 0
	mov al, 200
	# $02.0 @u8 = 200
	mov al, 200
	# $05.0 @u8 = 200
	.loc 1 4 0
	mov al, 200
	# $06.0 @u8 = 100
	mov al, 100
	# $07.0 @u8 = add @u8 200, 100
	mov r10b, 200
	add r10b, 100
	mov al, r10b
	# $04.0 @u8 = $07.0
	mov cl, al
	# $08.0 @u8 = $04.0
	.loc 1 5 0
	mov dl, cl
	# $09.0 @u8 = 44
	mov al, 44
	# $10.0 @bool = neq @u8 $08.0, 44
	cmp dl, 44
	# if $10.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $12.0 @u8 = 200
	.loc 1 8 0
	mov al, 200
	# $13.0 @u8 = 100
	mov al, 100
	# $14.0 @u8 = add @u8 200, 100
	mov r10b, 200
	add r10b, 100
	mov al, r10b
	# $15.0 @s32 = cast @u8 $14.0
	movzx edx, al
	# $16.0 @s32 = 44
	mov eax, 44
	# $17.0 @bool = neq @s32 $15.0, 44
	cmp edx, 44
	# if $17.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $20.0 @s8 = 127
	.loc 1 10 0
	mov al, 127
	# $19.0 @s8 = 127
	mov al, 127
	# $21.0 @s8 = 127
	.loc 1 11 0
	mov al, 127
	# $22.0 @s8 = 1
	mov al, 1
	# $23.0 @s8 = add @s8 127, 1
	mov r10b, 127
	add r10b, 1
	mov al, r10b
	# $24.0 @s8 = -128
	mov dl, -128
	# $25.0 @bool = neq @s8 $23.0, -128
	cmp al, -128
	# if $25.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $28.0 @u8 = 0
	.loc 1 13 0
	mov al, 0
	# $27.0 @u8 = 0
	mov al, 0
	# $29.0 @u8 = 0
	.loc 1 14 0
	mov al, 0
	# $30.0 @u8 = 1
	mov al, 1
	# $31.0 @u8 = sub @u8 0, 1
	mov r10b, 0
	sub r10b, 1
	mov dl, r10b
	# $32.0 @u8 = 255
	mov al, 255
	# $33.0 @bool = neq @u8 $31.0, 255
	cmp dl, 255
	# if $33.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $36.0 @u8 = 16
	.loc 1 16 0
	mov al, 16
	# $35.0 @u8 = 16
	mov al, 16
	# $37.0 @u8 = 16
	.loc 1 17 0
	mov al, 16
	# $38.0 @u8 = 16
	mov al, 16
	# $39.0 @u8 = mul @u8 16, 16
	mov r10, rax
	mov al, 16
	mul BYTE PTR [rip + .Lint0]
	mov dl, al
	mov rax, r10
	# $40.0 @u8 = 0
	mov al, 0
	# $41.0 @bool = neq @u8 $39.0, 0
	cmp dl, 0
	# if $41.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $44.0 @s16 = 300
	.loc 1 19 0
	mov ax, 300
	# $43.0 @s16 = 300
	mov ax, 300
	# $45.0 @s16 = 300
	.loc 1 20 0
	mov ax, 300
	# $46.0 @s16 = 300
	mov ax, 300
	# $47.0 @s16 = mul @s16 300, 300
	mov r10w, 300
	imul r10w, 300
	mov ax, r10w
	# $48.0 @s16 = 24464
	mov dx, 24464
	# $49.0 @bool = neq @s16 $47.0, 24464
	cmp ax, 24464
	# if $49.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $52.0 @s32 = 2147483647
	.loc 1 22 0
	mov eax, 2147483647
	# $51.0 @s32 = 2147483647
	mov eax, 2147483647
	# $53.0 @s32 = 2147483647
	.loc 1 23 0
	mov eax, 2147483647
	# $54.0 @s32 = 1
	mov eax, 1
	# $55.0 @s32 = add @s32 2147483647, 1
	mov r10d, 2147483647
	add r10d, 1
	mov eax, r10d
	# $56.0 @s64 = cast @s32 $55.0
	movsxd rax, eax
	# $57.0 @s64 = -2147483648
	mov rdx, -2147483648
	# $58.0 @bool = neq @s64 $56.0, -2147483648
	cmp rax, -2147483648
	# if $58.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $61.0 @u64 = 18446744073709551615
	.loc 1 25 0
	mov rax, 18446744073709551615
	# $60.0 @u64 = 18446744073709551615
	mov rax, 18446744073709551615
	# $62.0 @u64 = 18446744073709551615
	.loc 1 26 0
	mov rax, 18446744073709551615
	# $63.0 @u64 = 1
	mov rax, 1
	# $64.0 @u64 = add @u64 18446744073709551615, 1
	mov r10, 18446744073709551615
	add r10, 1
	mov rax, r10
	# $65.0 @u64 = 0
	mov rdx, 0
	# $66.0 @bool = neq @u64 $64.0, 0
	cmp rax, 0
	# if $66.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $69.0 @s64 = -9223372036854775807
	.loc 1 28 0
	mov rax, -9223372036854775807
	# $70.0 @s64 = 1
	mov rax, 1
	# $71.0 @s64 = sub @s64 -9223372036854775807, 1
	mov r10, -9223372036854775807
	sub r10, 1
	mov rax, r10
	# $72.0 @bool = status overflow $71.0
	# if $72.0 then L26 else L27
	jo .LL26
	jmp .LL27
.LL27:
	# $68.0 @s64 = $71.0
	.loc 1 28 0
	# $73.0 @s64 = $68.0
	.loc 1 29 0
	mov rdx, rax
	# $74.0 @s64 = 1
	mov rsi, 1
	# $75.0 @s64 = sub @s64 $73.0, 1
	sub rdx, 1
	# $76.0 @s64 = 9223372036854775807
	mov rsi, 9223372036854775807
	# $77.0 @bool = neq @s64 $75.0, 9223372036854775807
	mov r11, 9223372036854775807
	cmp rdx, r11
	# if $77.0 then L28 else L29
	jne .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $79.0 @s64 = 0
	.loc 1 32 0
	mov rdx, 0
	# $80.0 @s64 = $68.0
	mov rdx, rax
	# $81.0 @s64 = sub @s64 0, $80.0
	mov r10, 0
	sub r10, rdx
	mov rdx, r10
	# $82.0 @s64 = $68.0
	# $83.0 @bool = neq @s64 $81.0, $82.0
	cmp rdx, rax
	# if $83.0 then L31 else L32
	jne .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $85.0 @u8 = $04.0
	.loc 1 35 0
	# $86.0 @u8 = 16
	mov al, 16
	# $87.0 @u8 = 16
	mov al, 16
	# $88.0 @u8 = mul @u8 16, 16
	mov al, 16
	mul BYTE PTR [rip + .Lint1]
	# $89.0 @u8 = add @u8 $85.0, $88.0
	add cl, al
	# $90.0 @u8 = 44
	mov al, 44
	# $91.0 @bool = neq @u8 $89.0, 44
	cmp cl, 44
	# if $91.0 then L34 else L35
	jne .LL34
	jmp .LL35
.LL35:
	# goto L36
	jmp .LL36
.LL36:
	# $93.0 @u32 = 5
	.loc 1 37 0
	mov eax, 5
	# arg @u32 5
	# $95.0 @u32 = call[arkoi] hash, 1
	mov edi, 5
	call "arkoi_hash"
	# $96.0 @u32 = 2684124393
	.loc 1 37 0
	mov ecx, 2684124393
	# $97.0 @bool = neq @u32 $95.0, 2684124393
	cmp eax, 2684124393
	# if $97.0 then L37 else L38
	jne .LL37
	jmp .LL38
.LL38:
	# $99.0 @s32 = 0
	.loc 1 39 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.12 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $100.0 @s32 = $01.12
	# ret $100.0
	leave
	ret
.LL37:
	# $98.0 @s32 = 12
	.loc 1 38 0
	mov eax, 12
	# $01.1 @s32 = 12
	mov eax, 12
	# $01.12 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL34:
	# $92.0 @s32 = 11
	.loc 1 36 0
	mov eax, 11
	# $01.2 @s32 = 11
	mov eax, 11
	# $01.12 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL31:
	# $84.0 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.3 @s32 = 10
	mov eax, 10
	# $01.12 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL28:
	# $78.0 @s32 = 9
	.loc 1 30 0
	mov eax, 9
	# $01.4 @s32 = 9
	mov eax, 9
	# $01.12 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL26:
	# stop "The difference doesn't fit into @s64"
	.loc 1 28 0
	lea rsi, QWORD PTR [rip + .Ltext2]
	mov rdx, 98
	jmp .Lstop
.LL23:
	# $67.0 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.5 @s32 = 8
	mov eax, 8
	# $01.12 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL20:
	# $59.0 @s32 = 7
	.loc 1 24 0
	mov eax, 7
	# $01.6 @s32 = 7
	mov eax, 7
	# $01.12 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL17:
	# $50.0 @s32 = 6
	.loc 1 21 0
	mov eax, 6
	# $01.7 @s32 = 6
	mov eax, 6
	# $01.12 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL14:
	# $42.0 @s32 = 5
	.loc 1 18 0
	mov eax, 5
	# $01.8 @s32 = 5
	mov eax, 5
	# $01.12 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL11:
	# $34.0 @s32 = 4
	.loc 1 15 0
	mov eax, 4
	# $01.9 @s32 = 4
	mov eax, 4
	# $01.12 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL8:
	# $26.0 @s32 = 3
	.loc 1 12 0
	mov eax, 3
	# $01.10 @s32 = 3
	mov eax, 3
	# $01.12 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL5:
	# $18.0 @s32 = 2
	.loc 1 9 0
	mov eax, 2
	# $01.11 @s32 = 2
	mov eax, 2
	# $01.12 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL2:
	# $11.0 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.13 @s32 = 1
	mov eax, 1
	# $01.12 @s32 = $01.13
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_hash"
.type "arkoi_hash", @function
"arkoi_hash":
	# $02.0 @u32 = $count.0
	mov ecx, edi
	# $04.0 @u32 = 2166136261
	.loc 1 43 0
	mov eax, 2166136261
	# $03.0 @u32 = 2166136261
	mov esi, 2166136261
	# $06.0 @u32 = 0
	.loc 1 44 0
	mov eax, 0
	# $05.0 @u32 = 0
	mov eax, 0
	# $05.1 @u32 = $05.0
	mov edx, eax
	# $03.1 @u32 = $03.0
	mov eax, esi
	# goto L42
	jmp .LL42
.LL42:
	# $07.0 @u32 = $05.1
	.loc 1 45 0
	mov esi, edx
	# $08.0 @u32 = $02.0
	mov edi, ecx
	# $09.0 @bool = lth @u32 $07.0, $08.0
	cmp esi, edi
	# if $09.0 then L43 else L44
	jb .LL43
	jmp .LL44
.LL44:
	# $19.0 @u32 = $03.1
	.loc 1 48 0
	# $01.0 @u32 = $19.0
	# $20.0 @u32 = $01.0
	# ret $20.0
	ret
.LL43:
	# $10.0 @u32 = $03.1
	.loc 1 46 0
	mov esi, eax
	# $11.0 @u32 = 16777619
	mov eax, 16777619
	# $12.0 @u32 = mul @u32 $10.0, 16777619
	mov r10, rax
	mov r11, rdx
	mov eax, esi
	mul DWORD PTR [rip + .Lint3]
	mov esi, eax
	mov rax, r10
	mov rdx, r11
	# $13.0 @u32 = $05.1
	mov eax, edx
	# $14.0 @u32 = add @u32 $12.0, $13.0
	mov r10d, esi
	add r10d, eax
	mov eax, r10d
	# $03.2 @u32 = $14.0
	mov esi, eax
	# $15.0 @u32 = $05.1
	.loc 1 47 0
	# $16.0 @u32 = 1
	mov eax, 1
	# $17.0 @u32 = add @u32 $15.0, 1
	add edx, 1
	# $18.0 @bool = status overflow $17.0
	# if $18.0 then L45 else L46
	jc .LL45
	jmp .LL46
.LL46:
	# $05.2 @u32 = $17.0
	.loc 1 47 0
	mov eax, edx
	# $05.1 @u32 = $05.2
	mov edx, eax
	# $03.1 @u32 = $03.2
	mov eax, esi
	# goto L42
	jmp .LL42
.LL45:
	# stop "The sum doesn't fit into @u32"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 91
	jmp .Lstop
.size "arkoi_hash", .-"arkoi_hash"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lint0: .long	16
	.Lint1: .long	16
	.Lint3: .long	16777619
.section .rodata
	.Ltext2: .string	"arkoi_language/e2e/programs/wrapping_calculations.ark:28:14: The difference doesn't fit into @s64\012"
	.Ltext4: .string	"arkoi_language/e2e/programs/wrapping_calculations.ark:47:17: The sum doesn't fit into @u32\012"
