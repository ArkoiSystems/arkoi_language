.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/inferred_types.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $03.0 @s32 = 2147483000
	.loc 1 4 0
	mov eax, 2147483000
	# $02.0 @s32 = 2147483000
	mov eax, 2147483000
	# $05.0 @s32 = 2147483000
	.loc 1 5 0
	mov eax, 2147483000
	# $06.0 @s32 = 600
	mov eax, 600
	# $07.0 @s32 = add @s32 2147483000, 600
	mov r10d, 2147483000
	add r10d, 600
	mov eax, r10d
	# $08.0 @bool = status overflow $07.0
	# if $08.0 then L2 else L3
	jo .LL2
	jmp .LL3
.LL3:
	# $04.0 @s32 = $07.0
	.loc 1 5 0
	mov edx, eax
	# $09.0 @s32 = $04.0
	.loc 1 6 0
	mov eax, edx
	# $10.0 @s32 = 2147483600
	mov ecx, 2147483600
	# $11.0 @bool = neq @s32 $09.0, 2147483600
	cmp eax, 2147483600
	# if $11.0 then L4 else L5
	jne .LL4
	jmp .LL5
.LL5:
	# goto L6
	jmp .LL6
.LL6:
	# $14.0 @f64 = 16777217
	.loc 1 10 0
	movsd xmm8, QWORD PTR [rip + .Lfloat0]
	# $13.0 @f64 = 16777217
	movsd xmm8, QWORD PTR [rip + .Lfloat1]
	# $15.0 @f64 = 16777217
	.loc 1 11 0
	movsd xmm8, QWORD PTR [rip + .Lfloat2]
	# $16.0 @f64 = 16777216
	movsd xmm8, QWORD PTR [rip + .Lfloat3]
	# $17.0 @f64 = sub @f64 16777217, 16777216
	movsd xmm10, QWORD PTR [rip + .Lfloat4]
	subsd xmm10, QWORD PTR [rip + .Lfloat5]
	movsd xmm9, xmm10
	# $18.0 @f64 = 1
	movsd xmm8, QWORD PTR [rip + .Lfloat6]
	# $19.0 @bool = neq @f64 $17.0, 1
	ucomisd xmm9, QWORD PTR [rip + .Lfloat7]
	# if $19.0 then L7 else L8
	jp .LL7
	jne .LL7
	jmp .LL8
.LL8:
	# goto L9
	jmp .LL9
.LL9:
	# $22.0 @u64 = 18446744073709551615
	.loc 1 15 0
	mov rax, 18446744073709551615
	# $23.0 @u64 = cast @u64 18446744073709551615
	mov rax, 18446744073709551615
	# $21.0 @u64 = $23.0
	# $24.0 @u64 = $21.0
	.loc 1 16 0
	# $25.0 @u64 = 18446744073709551615
	mov rcx, 18446744073709551615
	# $26.0 @bool = neq @u64 $24.0, 18446744073709551615
	cmp rax, 18446744073709551615
	# if $26.0 then L10 else L11
	jne .LL10
	jmp .LL11
.LL11:
	# goto L12
	jmp .LL12
.LL12:
	# $29.0 @u8 = 200
	.loc 1 18 0
	mov al, 200
	# $30.0 @u8 = cast @u8 200
	mov cl, 200
	# $31.0 @u8 = 55
	mov al, 55
	# $32.0 @u8 = cast @u8 55
	mov al, 55
	# $33.0 @u8 = add @u8 $30.0, $32.0
	mov r10b, cl
	add r10b, al
	mov al, r10b
	# $34.0 @bool = status overflow $33.0
	# if $34.0 then L13 else L14
	jc .LL13
	jmp .LL14
.LL14:
	# $28.0 @u8 = $33.0
	.loc 1 18 0
	# $35.0 @u8 = $28.0
	.loc 1 19 0
	# $36.0 @u8 = 255
	mov cl, 255
	# $37.0 @bool = neq @u8 $35.0, 255
	cmp al, 255
	# if $37.0 then L15 else L16
	jne .LL15
	jmp .LL16
.LL16:
	# goto L17
	jmp .LL17
.LL17:
	# $40.0 @u8 = 65
	.loc 1 23 0
	mov al, 65
	# $39.0 @u8 = 65
	mov al, 65
	# $41.0 @u8 = 65
	.loc 1 24 0
	mov al, 65
	# $42.0 @u8 = 1
	mov al, 1
	# $43.0 @u8 = add @u8 65, 1
	mov r10b, 65
	add r10b, 1
	mov cl, r10b
	# $44.0 @bool = status overflow $43.0
	# if $44.0 then L21 else L22
	jc .LL21
	jmp .LL22
.LL22:
	# $45.0 @u8 = 66
	.loc 1 24 0
	mov al, 66
	# $46.0 @bool = neq @u8 $43.0, 66
	cmp cl, 66
	# if $46.0 then L18 else L19
	jne .LL18
	jmp .LL19
.LL19:
	# goto L20
	jmp .LL20
.LL20:
	# $49.0 @s32 = $04.0
	.loc 1 26 0
	mov eax, edx
	# $50.0 @s32 = 2147483000
	mov ecx, 2147483000
	# $51.0 @bool = gth @s32 $49.0, 2147483000
	cmp eax, 2147483000
	setg al
	# $48.0 @bool = $51.0
	# $52.0 @bool = $48.0
	.loc 1 27 0
	# $53.0 @bool = equ @bool $52.0, 0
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
	lea rax, QWORD PTR [rip + .Ltext8]
	# $55.0 @*u8 = $56.0
	# $57.0 @*u8 = $55.0
	.loc 1 30 0
	# arg @*u8 $57.0
	# $59.0 @*u8 = call[arkoi] keep, 1
	mov rdi, rax
	call "arkoi_keep"
	# $61.0 @u16 = 10
	.loc 1 33 0
	mov ax, 10
	# $62.0 @u16 = cast @u16 10
	mov ax, 10
	# arg @u16 $62.0
	# $64.0 @u16 = call[arkoi] halve, 1
	mov di, ax
	call "arkoi_halve"
	# $60.0 @u16 = $64.0
	.loc 1 33 0
	# $65.0 @u16 = $60.0
	.loc 1 34 0
	mov cx, ax
	# $66.0 @u16 = 5
	mov ax, 5
	# $67.0 @bool = neq @u16 $65.0, 5
	cmp cx, 5
	# if $67.0 then L26 else L27
	jne .LL26
	jmp .LL27
.LL27:
	# $70.0 @s32 = 0
	.loc 1 38 0
	mov eax, 0
	# $69.0 @s32 = 0
	mov eax, 0
	# $69.1 @s32 = $69.0
	mov edx, eax
	# goto L29
	jmp .LL29
.LL29:
	# $71.0 @s32 = $69.1
	.loc 1 39 0
	mov eax, edx
	# $72.0 @s32 = 10
	mov ecx, 10
	# $73.0 @bool = lth @s32 $71.0, 10
	cmp eax, 10
	# if $73.0 then L30 else L31
	jl .LL30
	jmp .LL31
.LL31:
	# $78.0 @s32 = $69.1
	.loc 1 41 0
	mov ecx, edx
	# $79.0 @s32 = 10
	mov eax, 10
	# $80.0 @bool = neq @s32 $78.0, 10
	cmp ecx, 10
	# if $80.0 then L34 else L35
	jne .LL34
	jmp .LL35
.LL35:
	# $82.0 @s32 = 0
	.loc 1 44 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.8 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $83.0 @s32 = $01.8
	# ret $83.0
	leave
	ret
.LL34:
	# $81.0 @s32 = 8
	.loc 1 42 0
	mov eax, 8
	# $01.1 @s32 = 8
	mov eax, 8
	# $01.8 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL30:
	# $74.0 @s32 = $69.1
	.loc 1 40 0
	mov ecx, edx
	# $75.0 @s32 = 1
	mov eax, 1
	# $76.0 @s32 = add @s32 $74.0, 1
	mov r10d, ecx
	add r10d, 1
	mov eax, r10d
	# $77.0 @bool = status overflow $76.0
	# if $77.0 then L32 else L33
	jo .LL32
	jmp .LL33
.LL33:
	# $69.2 @s32 = $76.0
	.loc 1 40 0
	# $69.1 @s32 = $69.2
	mov edx, eax
	# goto L29
	jmp .LL29
.LL32:
	# stop "The sum doesn't fit into @s32"
	.loc 1 40 0
	lea rsi, QWORD PTR [rip + .Ltext9]
	mov rdx, 84
	jmp .Lstop
.LL26:
	# $68.0 @s32 = 7
	.loc 1 35 0
	mov eax, 7
	# $01.2 @s32 = 7
	mov eax, 7
	# $01.8 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL23:
	# $54.0 @s32 = 6
	.loc 1 28 0
	mov eax, 6
	# $01.3 @s32 = 6
	mov eax, 6
	# $01.8 @s32 = $01.3
	# goto L1
	jmp .LL1
.LL18:
	# $47.0 @s32 = 5
	.loc 1 25 0
	mov eax, 5
	# $01.4 @s32 = 5
	mov eax, 5
	# $01.8 @s32 = $01.4
	# goto L1
	jmp .LL1
.LL21:
	# stop "The sum doesn't fit into @u8"
	.loc 1 24 0
	lea rsi, QWORD PTR [rip + .Ltext10]
	mov rdx, 82
	jmp .Lstop
.LL15:
	# $38.0 @s32 = 4
	.loc 1 20 0
	mov eax, 4
	# $01.5 @s32 = 4
	mov eax, 4
	# $01.8 @s32 = $01.5
	# goto L1
	jmp .LL1
.LL13:
	# stop "The sum doesn't fit into @u8"
	.loc 1 18 0
	lea rsi, QWORD PTR [rip + .Ltext11]
	mov rdx, 83
	jmp .Lstop
.LL10:
	# $27.0 @s32 = 3
	.loc 1 17 0
	mov eax, 3
	# $01.6 @s32 = 3
	mov eax, 3
	# $01.8 @s32 = $01.6
	# goto L1
	jmp .LL1
.LL7:
	# $20.0 @s32 = 2
	.loc 1 12 0
	mov eax, 2
	# $01.7 @s32 = 2
	mov eax, 2
	# $01.8 @s32 = $01.7
	# goto L1
	jmp .LL1
.LL4:
	# $12.0 @s32 = 1
	.loc 1 7 0
	mov eax, 1
	# $01.9 @s32 = 1
	mov eax, 1
	# $01.8 @s32 = $01.9
	# goto L1
	jmp .LL1
.LL2:
	# stop "The sum doesn't fit into @s32"
	.loc 1 5 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	mov rdx, 83
	jmp .Lstop
.size "main", .-"main"

.global "arkoi_halve"
.type "arkoi_halve", @function
"arkoi_halve":
	# $02.0 @u16 = $value.0
	mov ax, di
	# $03.0 @u16 = $02.0
	.loc 1 47 0
	mov cx, ax
	# $04.0 @u16 = 2
	mov ax, 2
	# $05.0 @bool = equ @u16 2, 0
	mov r10w, 2
	cmp r10w, 0
	# if $05.0 then L39 else L40
	je .LL39
	jmp .LL40
.LL40:
	# $06.0 @u16 = div @u16 $03.0, 2
	.loc 1 47 0
	mov r11, rdx
	mov ax, cx
	xor dx, dx
	div WORD PTR [rip + .Lint13]
	mov rdx, r11
	# $01.0 @u16 = $06.0
	# $07.0 @u16 = $01.0
	# ret $07.0
	ret
.LL39:
	# stop "Division by zero"
	.loc 1 47 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	mov rdx, 71
	jmp .Lstop
.size "arkoi_halve", .-"arkoi_halve"

.global "arkoi_keep"
.type "arkoi_keep", @function
"arkoi_keep":
	# $02.0 @*u8 = $text.0
	mov rax, rdi
	# $03.0 @*u8 = $02.0
	.loc 1 50 0
	# $01.0 @*u8 = $03.0
	# $04.0 @*u8 = $01.0
	# ret $04.0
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
	.Lfloat1: .double	16777217
	.Lfloat2: .double	16777217
	.Lfloat3: .double	16777216
	.Lfloat4: .double	16777217
	.Lfloat5: .double	16777216
	.Lfloat6: .double	1
	.Lfloat7: .double	1
	.Lint13: .long	2
.section .rodata
	.Ltext8: .string	"auto"
	.Ltext9: .string	"arkoi_language/e2e/programs/inferred_types.ark:40:17: The sum doesn't fit into @s32\012"
	.Ltext10: .string	"arkoi_language/e2e/programs/inferred_types.ark:24:8: The sum doesn't fit into @u8\012"
	.Ltext11: .string	"arkoi_language/e2e/programs/inferred_types.ark:18:19: The sum doesn't fit into @u8\012"
	.Ltext12: .string	"arkoi_language/e2e/programs/inferred_types.ark:5:17: The sum doesn't fit into @s32\012"
	.Ltext14: .string	"arkoi_language/e2e/programs/inferred_types.ark:47:12: Division by zero\012"
