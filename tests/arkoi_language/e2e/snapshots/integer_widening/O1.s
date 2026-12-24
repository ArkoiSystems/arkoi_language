.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/integer_widening.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# arg @u32 1
	# $04.0 @s64 = call[arkoi] unsigned_to_signed, 1
	.loc 1 3 0
	mov edi, 1
	call "arkoi_unsigned_to_signed"
	# $06.0 @bool = neq @s64 $04.0, 1
	.loc 1 3 0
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
	# arg @u32 4294967295
	# $10.0 @s64 = call[arkoi] unsigned_to_signed, 1
	.loc 1 5 0
	mov edi, 4294967295
	call "arkoi_unsigned_to_signed"
	# $12.0 @bool = neq @s64 $10.0, 4294967295
	.loc 1 5 0
	mov r11, 4294967295
	cmp rax, r11
	setne al
	# if $12.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# arg @u32 4294967295
	# $16.0 @s64 = call[arkoi] unsigned_to_signed, 1
	.loc 1 7 0
	mov edi, 4294967295
	call "arkoi_unsigned_to_signed"
	# $18.0 @bool = lth @s64 $16.0, 0
	.loc 1 7 0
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
	# arg @u32 4294967295
	# $22.0 @u64 = call[arkoi] unsigned_to_unsigned, 1
	.loc 1 9 0
	mov edi, 4294967295
	call "arkoi_unsigned_to_unsigned"
	# $24.0 @bool = neq @u64 $22.0, 4294967295
	.loc 1 9 0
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
	# arg @s32 -1
	# $28.0 @s64 = call[arkoi] signed_to_signed, 1
	.loc 1 13 0
	mov edi, -1
	call "arkoi_signed_to_signed"
	# $30.0 @bool = neq @s64 $28.0, -1
	.loc 1 13 0
	cmp rax, -1
	setne al
	# if $30.0 then L14 else L15
	test al, al
	jnz .LL14
	jmp .LL15
.LL15:
	# goto L16
	jmp .LL16
.LL16:
	# arg @s32 2147483647
	# $34.0 @u64 = call[arkoi] signed_to_unsigned, 1
	.loc 1 15 0
	mov edi, 2147483647
	call "arkoi_signed_to_unsigned"
	# $36.0 @bool = neq @u64 $34.0, 2147483647
	.loc 1 15 0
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
	# arg @s32 1
	# $40.0 @u64 = call[arkoi] signed_to_unsigned, 1
	.loc 1 17 0
	mov edi, 1
	call "arkoi_signed_to_unsigned"
	# $42.0 @bool = neq @u64 $40.0, 1
	.loc 1 17 0
	cmp rax, 1
	setne al
	# if $42.0 then L20 else L21
	test al, al
	jnz .LL20
	jmp .LL21
.LL21:
	# $01.0 @s32 = 0
	.loc 1 20 0
	mov eax, 0
	# $01.7 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.7
	leave
	ret
.LL20:
	# $01.1 @s32 = 7
	.loc 1 18 0
	mov eax, 7
	# $01.7 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL17:
	# $01.2 @s32 = 6
	.loc 1 16 0
	mov eax, 6
	# $01.7 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL14:
	# $01.3 @s32 = 5
	.loc 1 14 0
	mov eax, 5
	# $01.7 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL11:
	# $01.4 @s32 = 4
	.loc 1 10 0
	mov eax, 4
	# $01.7 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL8:
	# $01.5 @s32 = 3
	.loc 1 8 0
	mov eax, 3
	# $01.7 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL5:
	# $01.6 @s32 = 2
	.loc 1 6 0
	mov eax, 2
	# $01.7 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL2:
	# $01.8 @s32 = 1
	.loc 1 4 0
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
	# $05.0 @s64 = cast @u32 $02.0
	.loc 1 23 0
	mov r10d, eax
	mov rax, r10
	# ret $05.0
	ret
.size "arkoi_unsigned_to_signed", .-"arkoi_unsigned_to_signed"

.global "arkoi_unsigned_to_unsigned"
.type "arkoi_unsigned_to_unsigned", @function
"arkoi_unsigned_to_unsigned":
	# $02.0 @u32 = $value.0
	mov eax, edi
	# $05.0 @u64 = cast @u32 $02.0
	.loc 1 27 0
	mov r10d, eax
	mov rax, r10
	# ret $05.0
	ret
.size "arkoi_unsigned_to_unsigned", .-"arkoi_unsigned_to_unsigned"

.global "arkoi_signed_to_signed"
.type "arkoi_signed_to_signed", @function
"arkoi_signed_to_signed":
	# $02.0 @s32 = $value.0
	mov eax, edi
	# $05.0 @s64 = cast @s32 $02.0
	.loc 1 31 0
	movsxd rax, eax
	# ret $05.0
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
	# $05.0 @bool = lth @s32 $02.0, 0
	cmp eax, 0
	setl al
	# if $05.0 then L31 else L32
	test al, al
	jnz .LL31
	jmp .LL32
.LL32:
	# $06.0 @u64 = cast @s32 $04.0
	.loc 1 35 0
	movsxd rax, ecx
	# ret $06.0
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
