.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/integer_widening.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @u32 = 1
	.loc 1 3 0
	mov eax, 1
	# arg @u32 1
	# $04.0 @s64 = call[arkoi] unsigned_to_signed, 1
	mov edi, 1
	call "arkoi_unsigned_to_signed"
	# $05.0 @s64 = 1
	.loc 1 3 0
	mov rcx, 1
	# $06.0 @bool = neq @s64 $04.0, 1
	cmp rax, 1
	setne al
	# if $06.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $08.0 @u32 = 4294967295
	.loc 1 5 0
	mov eax, 4294967295
	# arg @u32 4294967295
	# $10.0 @s64 = call[arkoi] unsigned_to_signed, 1
	mov edi, 4294967295
	call "arkoi_unsigned_to_signed"
	mov rcx, rax
	# $11.0 @s64 = 4294967295
	.loc 1 5 0
	mov rax, 4294967295
	# $12.0 @bool = neq @s64 $10.0, 4294967295
	mov r11, 4294967295
	cmp rcx, r11
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $14.0 @u32 = 4294967295
	.loc 1 7 0
	mov eax, 4294967295
	# arg @u32 4294967295
	# $16.0 @s64 = call[arkoi] unsigned_to_signed, 1
	mov edi, 4294967295
	call "arkoi_unsigned_to_signed"
	# $17.0 @s64 = 0
	.loc 1 7 0
	mov rcx, 0
	# $18.0 @bool = lth @s64 $16.0, 0
	cmp rax, 0
	setl al
	# if $18.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# goto L10
	jmp .LL10
.LL10:
	# $20.0 @u32 = 4294967295
	.loc 1 9 0
	mov eax, 4294967295
	# arg @u32 4294967295
	# $22.0 @u64 = call[arkoi] unsigned_to_unsigned, 1
	mov edi, 4294967295
	call "arkoi_unsigned_to_unsigned"
	# $23.0 @u64 = 4294967295
	.loc 1 9 0
	mov rcx, 4294967295
	# $24.0 @bool = neq @u64 $22.0, 4294967295
	mov r11, 4294967295
	cmp rax, r11
	setne al
	# if $24.0 then L11 else L12
	test al, al
	jnz .LL11
	jmp .LL12
.LL12:
	# goto L13
	jmp .LL13
.LL13:
	# $26.0 @s32 = -1
	.loc 1 13 0
	mov eax, -1
	# arg @s32 -1
	# $28.0 @s64 = call[arkoi] signed_to_signed, 1
	mov edi, -1
	call "arkoi_signed_to_signed"
	mov rcx, rax
	# $29.0 @s64 = -1
	.loc 1 13 0
	mov rax, -1
	# $30.0 @bool = neq @s64 $28.0, -1
	cmp rcx, -1
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# $32.0 @s32 = 2147483647
	.loc 1 15 0
	mov eax, 2147483647
	# arg @s32 2147483647
	# $34.0 @u64 = call[arkoi] signed_to_unsigned, 1
	mov edi, 2147483647
	call "arkoi_signed_to_unsigned"
	# $35.0 @u64 = 2147483647
	.loc 1 15 0
	mov rcx, 2147483647
	# $36.0 @bool = neq @u64 $34.0, 2147483647
	cmp rax, 2147483647
	setne al
	# if $36.0 then L17 else L18
	test al, al
	jnz .LL17
	jmp .LL18
.LL18:
	# goto L19
	jmp .LL19
.LL19:
	# $38.0 @s32 = 1
	.loc 1 17 0
	mov eax, 1
	# arg @s32 1
	# $40.0 @u64 = call[arkoi] signed_to_unsigned, 1
	mov edi, 1
	call "arkoi_signed_to_unsigned"
	# $41.0 @u64 = 1
	.loc 1 17 0
	mov rcx, 1
	# $42.0 @bool = neq @u64 $40.0, 1
	cmp rax, 1
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# $44.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $45.0 @s32 = $01.7
	# ret $45.0
	leave
	ret
.LL20:
	# $43.0 @s32 = 7
	.loc 1 18 0
	mov eax, 7
	# $01.1 @s32 = 7
	mov eax, 7
	# $01.7 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL17:
	# $37.0 @s32 = 6
	.loc 1 16 0
	mov eax, 6
	# $01.2 @s32 = 6
	mov eax, 6
	# $01.7 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL14:
	# $31.0 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $01.3 @s32 = 5
	mov eax, 5
	# $01.7 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL11:
	# $25.0 @s32 = 4
	.loc 1 10 0
	mov eax, 4
	# $01.4 @s32 = 4
	mov eax, 4
	# $01.7 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL8:
	# $19.0 @s32 = 3
	.loc 1 8 0
	mov eax, 3
	# $01.5 @s32 = 3
	mov eax, 3
	# $01.7 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL5:
	# $13.0 @s32 = 2
	.loc 1 6 0
	mov eax, 2
	# $01.6 @s32 = 2
	mov eax, 2
	# $01.7 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL2:
	# $07.0 @s32 = 1
	.loc 1 4 0
	mov eax, 1
	# $01.8 @s32 = 1
	mov eax, 1
	# $01.7 @s32 = $01.8
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_unsigned_to_signed"
.type "arkoi_unsigned_to_signed", @function
"arkoi_unsigned_to_signed":
	# $02.0 @u32 = $value.0
	mov eax, edi
	# $04.0 @u32 = $02.0
	.loc 1 23 0
	# $05.0 @s64 = cast @u32 $04.0
	mov r10d, eax
	mov rax, r10
	# $03.0 @s64 = $05.0
	# $06.0 @s64 = $03.0
	.loc 1 24 0
	# $01.0 @s64 = $06.0
	# $07.0 @s64 = $01.0
	# ret $07.0
	ret
.size "arkoi_unsigned_to_signed", .-"arkoi_unsigned_to_signed"

.global "arkoi_unsigned_to_unsigned"
.type "arkoi_unsigned_to_unsigned", @function
"arkoi_unsigned_to_unsigned":
	# $02.0 @u32 = $value.0
	mov eax, edi
	# $04.0 @u32 = $02.0
	.loc 1 27 0
	# $05.0 @u64 = cast @u32 $04.0
	mov r10d, eax
	mov rax, r10
	# $03.0 @u64 = $05.0
	# $06.0 @u64 = $03.0
	.loc 1 28 0
	# $01.0 @u64 = $06.0
	# $07.0 @u64 = $01.0
	# ret $07.0
	ret
.size "arkoi_unsigned_to_unsigned", .-"arkoi_unsigned_to_unsigned"

.global "arkoi_signed_to_signed"
.type "arkoi_signed_to_signed", @function
"arkoi_signed_to_signed":
	# $02.0 @s32 = $value.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 31 0
	# $05.0 @s64 = cast @s32 $04.0
	movsxd rax, eax
	# $03.0 @s64 = $05.0
	# $06.0 @s64 = $03.0
	.loc 1 32 0
	# $01.0 @s64 = $06.0
	# $07.0 @s64 = $01.0
	# ret $07.0
	ret
.size "arkoi_signed_to_signed", .-"arkoi_signed_to_signed"

.global "arkoi_signed_to_unsigned"
.type "arkoi_signed_to_unsigned", @function
"arkoi_signed_to_unsigned":
	# $02.0 @s32 = $value.0
	mov eax, edi
	# $04.0 @s32 = $02.0
	.loc 1 35 0
	mov ecx, eax
	# $05.0 @bool = lth @s32 $04.0, 0
	cmp ecx, 0
	setl al
	# if $05.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $06.0 @u64 = cast @s32 $04.0
	.loc 1 35 0
	movsxd rax, ecx
	# $03.0 @u64 = $06.0
	# $07.0 @u64 = $03.0
	.loc 1 36 0
	# $01.0 @u64 = $07.0
	# $08.0 @u64 = $01.0
	# ret $08.0
	ret
.LL31:
	# stop "The value doesn't fit into @u64"
	.loc 1 35 0
	lea rsi, QWORD PTR [rip + .Ltext0]
	mov rdx, 88
	jmp .Lstop
.size "arkoi_signed_to_unsigned", .-"arkoi_signed_to_unsigned"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
.section .rodata
	.Ltext0: .string	"arkoi_language/e2e/programs/integer_widening.ark:35:19: The value doesn't fit into @u64\012"
