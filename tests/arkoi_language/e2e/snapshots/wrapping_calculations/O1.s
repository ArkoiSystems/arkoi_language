.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/wrapping_calculations.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $07.0 @u8 = add @u8 200, 100
	.loc 1 4 0
	mov r10b, 200
	add r10b, 100
	mov cl, r10b
	# $10.0 @bool = neq @u8 $07.0, 44
	.loc 1 5 0
	cmp cl, 44
	# if $10.0 then L2 else L3
	jne .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $14.0 @u8 = add @u8 200, 100
	.loc 1 8 0
	mov r10b, 200
	add r10b, 100
	mov al, r10b
	# $15.0 @s32 = cast @u8 $14.0
	movzx eax, al
	# $17.0 @bool = neq @s32 $15.0, 44
	cmp eax, 44
	# if $17.0 then L5 else L6
	jne .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $23.0 @s8 = add @s8 127, 1
	.loc 1 11 0
	mov r10b, 127
	add r10b, 1
	mov al, r10b
	# $25.0 @bool = neq @s8 $23.0, -128
	cmp al, -128
	# if $25.0 then L8 else L9
	jne .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $31.0 @u8 = sub @u8 0, 1
	.loc 1 14 0
	mov r10b, 0
	sub r10b, 1
	mov al, r10b
	# $33.0 @bool = neq @u8 $31.0, 255
	cmp al, 255
	# if $33.0 then L11 else L12
	jne .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $39.0 @u8 = mul @u8 16, 16
	.loc 1 17 0
	mov al, 16
	mul BYTE PTR [rip + .Lint0]
	# $41.0 @bool = neq @u8 $39.0, 0
	cmp al, 0
	# if $41.0 then L14 else L15
	jne .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $47.0 @s16 = mul @s16 300, 300
	.loc 1 20 0
	mov r10w, 300
	imul r10w, 300
	mov ax, r10w
	# $49.0 @bool = neq @s16 $47.0, 24464
	cmp ax, 24464
	# if $49.0 then L17 else L18
	jne .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $55.0 @s32 = add @s32 2147483647, 1
	.loc 1 23 0
	mov r10d, 2147483647
	add r10d, 1
	mov eax, r10d
	# $56.0 @s64 = cast @s32 $55.0
	movsxd rax, eax
	# $58.0 @bool = neq @s64 $56.0, -2147483648
	cmp rax, -2147483648
	# if $58.0 then L20 else L21
	jne .LL20
	jmp .LL21
.LL21:
	# goto L22
	jmp .LL22
.LL22:
	# $64.0 @u64 = add @u64 18446744073709551615, 1
	.loc 1 26 0
	mov r10, 18446744073709551615
	add r10, 1
	mov rax, r10
	# $66.0 @bool = neq @u64 $64.0, 0
	cmp rax, 0
	# if $66.0 then L23 else L24
	jne .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $71.0 @s64 = sub @s64 -9223372036854775807, 1
	.loc 1 28 0
	mov r10, -9223372036854775807
	sub r10, 1
	mov rdx, r10
	# $72.0 @bool = status overflow $71.0
	# if $72.0 then L26 else L27
	jo .LL26
	jmp .LL27
.LL27:
	# $75.0 @s64 = sub @s64 $71.0, 1
	.loc 1 29 0
	mov r10, rdx
	sub r10, 1
	mov rax, r10
	# $77.0 @bool = neq @s64 $75.0, 9223372036854775807
	mov r11, 9223372036854775807
	cmp rax, r11
	# if $77.0 then L28 else L29
	jne .LL28
	jmp .LL29
.LL29:
	# goto L30
	jmp .LL30
.LL30:
	# $81.0 @s64 = sub @s64 0, $71.0
	.loc 1 32 0
	mov r10, 0
	sub r10, rdx
	mov rax, r10
	# $83.0 @bool = neq @s64 $81.0, $71.0
	cmp rax, rdx
	# if $83.0 then L31 else L32
	jne .LL31
	jmp .LL32
.LL32:
	# goto L33
	jmp .LL33
.LL33:
	# $88.0 @u8 = mul @u8 16, 16
	.loc 1 35 0
	mov al, 16
	mul BYTE PTR [rip + .Lint1]
	# $89.0 @u8 = add @u8 $07.0, $88.0
	mov r10b, cl
	add r10b, al
	mov al, r10b
	# $91.0 @bool = neq @u8 $89.0, 44
	cmp al, 44
	# if $91.0 then L34 else L35
	jne .LL34
	jmp .LL35
.LL35:
	# goto L36
	jmp .LL36
.LL36:
	# arg @u32 5
	# $95.0 @u32 = call[arkoi] hash, 1
	.loc 1 37 0
	mov edi, 5
	call "arkoi_hash"
	# $97.0 @bool = neq @u32 $95.0, 2684124393
	.loc 1 37 0
	cmp eax, 2684124393
	# if $97.0 then L37 else L38
	jne .LL37
	jmp .LL38
.LL38:
	# $01.0 @s32 = 0
	.loc 1 39 0
	mov eax, 0
	# $01.12 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.12
	leave
	ret
.LL37:
	# $01.1 @s32 = 12
	.loc 1 38 0
	mov eax, 12
	# $01.12 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL34:
	# $01.2 @s32 = 11
	.loc 1 36 0
	mov eax, 11
	# $01.12 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL31:
	# $01.3 @s32 = 10
	.loc 1 33 0
	mov eax, 10
	# $01.12 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL28:
	# $01.4 @s32 = 9
	.loc 1 30 0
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
	# $01.5 @s32 = 8
	.loc 1 27 0
	mov eax, 8
	# $01.12 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL20:
	# $01.6 @s32 = 7
	.loc 1 24 0
	mov eax, 7
	# $01.12 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL17:
	# $01.7 @s32 = 6
	.loc 1 21 0
	mov eax, 6
	# $01.12 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL14:
	# $01.8 @s32 = 5
	.loc 1 18 0
	mov eax, 5
	# $01.12 @s32 = $01.8
	# goto L1
	jmp .LL1
.LL11:
	# $01.9 @s32 = 4
	.loc 1 15 0
	mov eax, 4
	# $01.12 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL8:
	# $01.10 @s32 = 3
	.loc 1 12 0
	mov eax, 3
	# $01.12 @s32 = $01.10
	# goto L1
	jmp .LL1
.LL5:
	# $01.11 @s32 = 2
	.loc 1 9 0
	mov eax, 2
	# $01.12 @s32 = $01.11
	# goto L1
	jmp .LL1
.LL2:
	# $01.13 @s32 = 1
	.loc 1 6 0
	mov eax, 1
	# $01.12 @s32 = $01.13
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_hash"
.type "arkoi_hash", @function
"arkoi_hash":
	# $02.0 @u32 = $count.0
	mov esi, edi
	# $03.0 @u32 = 2166136261
	.loc 1 43 0
	mov edx, 2166136261
	# $05.0 @u32 = 0
	.loc 1 44 0
	mov eax, 0
	# $05.1 @u32 = $05.0
	mov ecx, eax
	# $03.1 @u32 = $03.0
	# goto L42
	jmp .LL42
.LL42:
	# $09.0 @bool = lth @u32 $05.1, $02.0
	.loc 1 45 0
	cmp ecx, esi
	# if $09.0 then L43 else L44
	jb .LL43
	jmp .LL44
.LL44:
	# ret $03.1
	mov eax, edx
	ret
.LL43:
	# $12.0 @u32 = mul @u32 $03.1, 16777619
	.loc 1 46 0
	mov r11, rdx
	mov eax, edx
	mul DWORD PTR [rip + .Lint3]
	mov rdx, r11
	# $14.0 @u32 = add @u32 $12.0, $05.1
	add eax, ecx
	# $03.2 @u32 = $14.0
	mov edx, eax
	# $17.0 @u32 = add @u32 $05.1, 1
	.loc 1 47 0
	add ecx, 1
	# $18.0 @bool = status overflow $17.0
	# if $18.0 then L45 else L46
	jc .LL45
	jmp .LL46
.LL46:
	# $05.2 @u32 = $17.0
	.loc 1 47 0
	mov eax, ecx
	# $05.1 @u32 = $05.2
	mov ecx, eax
	# $03.1 @u32 = $03.2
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
