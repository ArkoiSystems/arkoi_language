.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/inferred_types.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $07.0 @s32 = add @s32 2147483000, 600
	.loc 1 5 0
	mov r10d, 2147483000
	add r10d, 600
	mov edx, r10d
	# $08.0 @bool = status overflow $07.0
	# if $08.0 then L2 else L3
	jo .LL2
	jmp .LL3
.LL3:
	# $11.0 @bool = neq @s32 $07.0, 2147483600
	.loc 1 6 0
	cmp edx, 2147483600
	# if $11.0 then L4 else L5
	jne .LL4
	jmp .LL5
.LL5:
	# goto L6
	jmp .LL6
.LL6:
	# $17.0 @f64 = sub @f64 16777217, 16777216
	.loc 1 11 0
	movsd xmm10, QWORD PTR [rip + .Lfloat0]
	subsd xmm10, QWORD PTR [rip + .Lfloat1]
	movsd xmm8, xmm10
	# $19.0 @bool = neq @f64 $17.0, 1
	ucomisd xmm8, QWORD PTR [rip + .Lfloat2]
	# if $19.0 then L7 else L8
	jp .LL7
	jne .LL7
	jmp .LL8
.LL8:
	# goto L9
	jmp .LL9
.LL9:
	# $26.0 @bool = neq @u64 18446744073709551615, 18446744073709551615
	.loc 1 16 0
	mov r10, 18446744073709551615
	cmp r10, 18446744073709551615
	# if $26.0 then L10 else L11
	jne .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $33.0 @u8 = add @u8 200, 55
	.loc 1 18 0
	mov r10b, 200
	add r10b, 55
	mov al, r10b
	# $34.0 @bool = status overflow $33.0
	# if $34.0 then L13 else L14
	jc .LL13
	jmp .LL14
.LL14:
	# $37.0 @bool = neq @u8 $33.0, 255
	.loc 1 19 0
	cmp al, 255
	# if $37.0 then L15 else L16
	jne .LL15
	jmp .LL16
.LL16:
	# goto L17
	jmp .LL17
.LL17:
	# $43.0 @u8 = add @u8 65, 1
	.loc 1 24 0
	mov r10b, 65
	add r10b, 1
	mov al, r10b
	# $44.0 @bool = status overflow $43.0
	# if $44.0 then L21 else L22
	jc .LL21
	jmp .LL22
.LL22:
	# $46.0 @bool = neq @u8 $43.0, 66
	.loc 1 24 0
	cmp al, 66
	# if $46.0 then L18 else L19
	jne .LL18
	jmp .LL19
.LL19:
	# goto L20
	jmp .LL20
.LL20:
	# $51.0 @bool = gth @s32 $07.0, 2147483000
	.loc 1 26 0
	cmp edx, 2147483000
	setg al
	# $53.0 @bool = equ @bool $51.0, 0
	.loc 1 27 0
	cmp al, 0
	# if $53.0 then L23 else L24
	je .LL23
	jmp .LL24
.LL24:
	# goto L25
	jmp .LL25
.LL25:
	# $56.0 @*u8 = "auto"
	.loc 1 29 0
	lea rax, QWORD PTR [rip + .Ltext3]
	# arg @*u8 $56.0
	# $59.0 @*u8 = call[arkoi] keep, 1
	.loc 1 30 0
	mov rdi, rax
	call "arkoi_keep"
	# arg @u32 10
	# $64.0 @u16 = call[arkoi] halve, 1
	.loc 1 33 0
	mov di, 10
	call "arkoi_halve"
	# $67.0 @bool = neq @u16 $64.0, 5
	.loc 1 34 0
	cmp ax, 5
	# if $67.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# $69.0 @s32 = 0
	.loc 1 38 0
	mov eax, 0
	# $69.1 @s32 = $69.0
	# goto L29
	jmp .LL29
.LL29:
	# $73.0 @bool = lth @s32 $69.1, 10
	.loc 1 39 0
	cmp eax, 10
	# if $73.0 then L30 else L31
	jl .LL30
	jmp .LL31
.LL31:
	# $80.0 @bool = neq @s32 $69.1, 10
	.loc 1 41 0
	cmp eax, 10
	# if $80.0 then L34 else L35
	jne .LL34
	jmp .LL35
.LL35:
	# $01.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.8
	leave
	ret
.LL34:
	# $01.1 @s32 = 8
	.loc 1 42 0
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL30:
	# $76.0 @s32 = add @s32 $69.1, 1
	.loc 1 40 0
	add eax, 1
	# $77.0 @bool = status overflow $76.0
	# if $77.0 then L32 else L33
	jo .LL32
	jmp .LL33
.LL33:
	# $69.2 @s32 = $76.0
	.loc 1 40 0
	# $69.1 @s32 = $69.2
	# goto L29
	jmp .LL29
.LL32:
	# stop "The sum doesn't fit into @s32"
	.loc 1 40 0
	lea rsi, QWORD PTR [rip + .Ltext4]
	mov rdx, 84
	jmp .Lstop
.LL26:
	# $01.2 @s32 = 7
	.loc 1 35 0
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $01.3 @s32 = 6
	.loc 1 28 0
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL18:
	# $01.4 @s32 = 5
	.loc 1 25 0
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL21:
	# stop "The sum doesn't fit into @u8"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext5]
	mov rdx, 82
	jmp .Lstop
.LL15:
	# $01.5 @s32 = 4
	.loc 1 20 0
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL13:
	# stop "The sum doesn't fit into @u8"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext6]
	mov rdx, 83
	jmp .Lstop
.LL10:
	# $01.6 @s32 = 3
	.loc 1 17 0
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL7:
	# $01.7 @s32 = 2
	.loc 1 12 0
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL4:
	# $01.9 @s32 = 1
	.loc 1 7 0
	mov eax, 1
	# $01.8 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# stop "The sum doesn't fit into @s32"
	.loc 1 5 0
	lea rsi, QWORD PTR [rip + .Ltext7]
	mov rdx, 83
	jmp .Lstop
.size "main", .-"main"

.global "arkoi_halve"
.type "arkoi_halve", @function
"arkoi_halve":
	# $02.0 @u16 = $value.0
	mov cx, di
	# $05.0 @bool = equ @u16 2, 0
	.loc 1 47 0
	mov r10w, 2
	cmp r10w, 0
	# if $05.0 then L39 else L40
	je .LL39
	jmp .LL40
.LL40:
	# $06.0 @u16 = div @u16 $02.0, 2
	.loc 1 47 0
	mov r11, rdx
	mov ax, cx
	xor dx, dx
	div WORD PTR [rip + .Lint8]
	mov rdx, r11
	# ret $06.0
	ret
.LL39:
	# stop "Division by zero"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 71
	jmp .Lstop
.size "arkoi_halve", .-"arkoi_halve"

.global "arkoi_keep"
.type "arkoi_keep", @function
"arkoi_keep":
	# $02.0 @*u8 = $text.0
	mov rax, rdi
	# ret $02.0
	ret
.size "arkoi_keep", .-"arkoi_keep"

.Lstop:
	mov rdi, 2
	mov rax, 1
	syscall
	mov rdi, 101
	and rsp, -16
	call "exit"

.section .data
	.Lfloat0: .double	16777217
	.Lfloat1: .double	16777216
	.Lfloat2: .double	1
	.Lint8: .long	2
.section .rodata
	.Ltext3: .string	"auto"
	.Ltext4: .string	"arkoi_language/e2e/programs/inferred_types.ark:40:17: The sum doesn't fit into @s32\012"
	.Ltext5: .string	"arkoi_language/e2e/programs/inferred_types.ark:24:8: The sum doesn't fit into @u8\012"
	.Ltext6: .string	"arkoi_language/e2e/programs/inferred_types.ark:18:19: The sum doesn't fit into @u8\012"
	.Ltext7: .string	"arkoi_language/e2e/programs/inferred_types.ark:5:17: The sum doesn't fit into @s32\012"
	.Ltext9: .string	"arkoi_language/e2e/programs/inferred_types.ark:47:12: Division by zero\012"
