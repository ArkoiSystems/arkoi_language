.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/texts.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	enter 0, 0
	# $02.0 @s32 = call[arkoi] mixed_arguments, 0
	.loc 1 2 0
	call "arkoi_mixed_arguments"
	mov ecx, eax
	# $03.0 @s32 = 0
	.loc 1 2 0
	mov eax, 0
	# $04.0 @bool = neq @s32 $02.0, 0
	cmp ecx, 0
	setne al
	# if $04.0 then L2 else L3
	test al, al
	jnz .LL2
	jmp .LL3
.LL3:
	# goto L4
	jmp .LL4
.LL4:
	# $06.0 @s32 = call[arkoi] returned_texts, 0
	.loc 1 4 0
	call "arkoi_returned_texts"
	mov ecx, eax
	# $07.0 @s32 = 0
	.loc 1 4 0
	mov eax, 0
	# $08.0 @bool = neq @s32 $06.0, 0
	cmp ecx, 0
	setne al
	# if $08.0 then L5 else L6
	test al, al
	jnz .LL5
	jmp .LL6
.LL6:
	# goto L7
	jmp .LL7
.LL7:
	# $10.0 @s32 = call[arkoi] many_texts, 0
	.loc 1 6 0
	call "arkoi_many_texts"
	# $11.0 @s32 = 0
	.loc 1 6 0
	mov ecx, 0
	# $12.0 @bool = neq @s32 $10.0, 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# $14.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# $15.0 @s32 = $01.3
	# ret $15.0
	leave
	ret
.LL8:
	# $13.0 @s32 = call[arkoi] many_texts, 0
	.loc 1 7 0
	call "arkoi_many_texts"
	# $01.1 @s32 = $13.0
	.loc 1 7 0
	# $01.3 @s32 = $01.1
	# goto L1
	jmp .LL1
.LL5:
	# $09.0 @s32 = call[arkoi] returned_texts, 0
	.loc 1 5 0
	call "arkoi_returned_texts"
	# $01.2 @s32 = $09.0
	.loc 1 5 0
	# $01.3 @s32 = $01.2
	# goto L1
	jmp .LL1
.LL2:
	# $05.0 @s32 = call[arkoi] mixed_arguments, 0
	.loc 1 3 0
	call "arkoi_mixed_arguments"
	# $01.4 @s32 = $05.0
	.loc 1 3 0
	# $01.3 @s32 = $01.4
	# goto L1
	jmp .LL1
.size "main", .-"main"

.global "arkoi_mixed_arguments"
.type "arkoi_mixed_arguments", @function
"arkoi_mixed_arguments":
	enter 0, 0
	# $02.0 @*u8 = "first"
	.loc 1 12 0
	lea rcx, QWORD PTR [rip + .Ltext0]
	# $03.0 @s32 = 42
	mov eax, 42
	# $04.0 @*u8 = "third"
	lea rax, QWORD PTR [rip + .Ltext1]
	# arg @*u8 $02.0
	# arg @s32 42
	# arg @*u8 $04.0
	# $08.0 @s32 = call[arkoi] second, 3
	mov rdi, rcx
	mov esi, 42
	mov rdx, rax
	call "arkoi_second"
	mov ecx, eax
	# $09.0 @s32 = 42
	.loc 1 12 0
	mov eax, 42
	# $10.0 @bool = neq @s32 $08.0, 42
	cmp ecx, 42
	setne al
	# if $10.0 then L13 else L14
	test al, al
	jnz .LL13
	jmp .LL14
.LL14:
	# goto L15
	jmp .LL15
.LL15:
	# $12.0 @*u8 = "a"
	.loc 1 14 0
	lea rdi, QWORD PTR [rip + .Ltext2]
	# $13.0 @*u8 = "b"
	lea rsi, QWORD PTR [rip + .Ltext3]
	# $14.0 @*u8 = "c"
	lea rdx, QWORD PTR [rip + .Ltext4]
	# $15.0 @*u8 = "d"
	lea rcx, QWORD PTR [rip + .Ltext5]
	# $16.0 @*u8 = "e"
	lea r8, QWORD PTR [rip + .Ltext6]
	# $17.0 @*u8 = "f"
	lea r9, QWORD PTR [rip + .Ltext7]
	# $18.0 @s32 = 42
	mov eax, 42
	# $19.0 @*u8 = "h"
	lea rax, QWORD PTR [rip + .Ltext8]
	# arg @*u8 $12.0
	# arg @*u8 $13.0
	# arg @*u8 $14.0
	# arg @*u8 $15.0
	# arg @*u8 $16.0
	# arg @*u8 $17.0
	# arg @s32 42
	# arg @*u8 $19.0
	# $28.0 @s32 = call[arkoi] seventh, 8
	sub rsp, 16
	mov DWORD PTR [rsp], 42
	mov QWORD PTR [rsp + 8], rax
	call "arkoi_seventh"
	add rsp, 16
	mov ecx, eax
	# $29.0 @s32 = 42
	.loc 1 14 0
	mov eax, 42
	# $30.0 @bool = neq @s32 $28.0, 42
	cmp ecx, 42
	setne al
	# if $30.0 then L16 else L17
	test al, al
	jnz .LL16
	jmp .LL17
.LL17:
	# goto L18
	jmp .LL18
.LL18:
	# $33.0 @*u8 = "Hello world"
	.loc 1 16 0
	lea rax, QWORD PTR [rip + .Ltext9]
	# $32.0 @*u8 = $33.0
	# $34.0 @*u8 = $32.0
	.loc 1 17 0
	mov rcx, rax
	# $35.0 @s32 = 42
	mov edx, 42
	# $36.0 @*u8 = $32.0
	# arg @*u8 $34.0
	# arg @s32 42
	# arg @*u8 $36.0
	# $40.0 @s32 = call[arkoi] second, 3
	mov rdi, rcx
	mov esi, 42
	mov rdx, rax
	call "arkoi_second"
	# $41.0 @s32 = 42
	.loc 1 17 0
	mov ecx, 42
	# $42.0 @bool = neq @s32 $40.0, 42
	cmp eax, 42
	setne al
	# if $42.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $44.0 @s32 = 0
	.loc 1 19 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# $45.0 @s32 = $01.3
	# ret $45.0
	leave
	ret
.LL19:
	# $43.0 @s32 = 3
	.loc 1 18 0
	mov eax, 3
	# $01.1 @s32 = 3
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL16:
	# $31.0 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.2 @s32 = 2
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL13:
	# $11.0 @s32 = 1
	.loc 1 13 0
	mov eax, 1
	# $01.4 @s32 = 1
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L12
	jmp .LL12
.size "arkoi_mixed_arguments", .-"arkoi_mixed_arguments"

.global "arkoi_second"
.type "arkoi_second", @function
"arkoi_second":
	# $02.0 @*u8 = $first.0
	mov rax, rdi
	# $03.0 @s32 = $value.0
	mov ecx, esi
	# $04.0 @*u8 = $third.0
	mov rax, rdx
	# $05.0 @s32 = $03.0
	.loc 1 22 0
	mov eax, ecx
	# $01.0 @s32 = $05.0
	# $06.0 @s32 = $01.0
	# ret $06.0
	ret
.size "arkoi_second", .-"arkoi_second"

.global "arkoi_seventh"
.type "arkoi_seventh", @function
"arkoi_seventh":
	enter 0, 0
	# $02.0 @*u8 = $a.0
	mov rax, rdi
	# $03.0 @*u8 = $b.0
	mov rax, rsi
	# $04.0 @*u8 = $c.0
	mov rax, rdx
	# $05.0 @*u8 = $d.0
	mov rax, rcx
	# $06.0 @*u8 = $e.0
	mov rax, r8
	# $07.0 @*u8 = $f.0
	mov rax, r9
	# $08.0 @s32 = $value.0
	mov eax, DWORD PTR [rbp + 16]
	# $09.0 @*u8 = $h.0
	mov rcx, QWORD PTR [rbp + 24]
	# $10.0 @s32 = $08.0
	.loc 1 25 0
	# $01.0 @s32 = $10.0
	# $11.0 @s32 = $01.0
	# ret $11.0
	leave
	ret
.size "arkoi_seventh", .-"arkoi_seventh"

.global "arkoi_returned_texts"
.type "arkoi_returned_texts", @function
"arkoi_returned_texts":
	enter 8, 0
	push rbx
	# $03.0 @bool = 1
	.loc 1 29 0
	mov al, 1
	# arg @bool 1
	# $05.0 @*u8 = call[arkoi] choose, 1
	mov dil, 1
	call "arkoi_choose"
	# $02.0 @*u8 = $05.0
	.loc 1 29 0
	# $06.0 @bool = 0
	.loc 1 30 0
	mov al, 0
	# arg @bool 0
	# $08.0 @*u8 = call[arkoi] choose, 1
	mov dil, 0
	call "arkoi_choose"
	# $02.1 @*u8 = $08.0
	.loc 1 30 0
	mov rbx, rax
	# $09.0 @bool = 1
	.loc 1 31 0
	mov al, 1
	# arg @bool 1
	# $11.0 @*u8 = call[arkoi] choose, 1
	mov dil, 1
	call "arkoi_choose"
	# $12.0 @s32 = 42
	.loc 1 31 0
	mov ecx, 42
	# $13.0 @*u8 = $02.1
	mov rcx, rbx
	# arg @*u8 $11.0
	# arg @s32 42
	# arg @*u8 $13.0
	# $17.0 @s32 = call[arkoi] second, 3
	mov rdi, rax
	mov esi, 42
	mov rdx, rcx
	call "arkoi_second"
	# $18.0 @s32 = 42
	.loc 1 31 0
	mov ecx, 42
	# $19.0 @bool = neq @s32 $17.0, 42
	cmp eax, 42
	setne al
	# if $19.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $21.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L27
	jmp .LL27
.LL27:
	# $22.0 @s32 = $01.1
	# ret $22.0
	pop rbx
	leave
	ret
.LL28:
	# $20.0 @s32 = 4
	.loc 1 32 0
	mov eax, 4
	# $01.2 @s32 = 4
	mov eax, 4
	# $01.1 @s32 = $01.2
	# goto L27
	jmp .LL27
.size "arkoi_returned_texts", .-"arkoi_returned_texts"

.global "arkoi_choose"
.type "arkoi_choose", @function
"arkoi_choose":
	# $02.0 @bool = $first.0
	mov al, dil
	# $03.0 @bool = $02.0
	.loc 1 36 0
	# if $03.0 then L33 else L34
	test al, al
	jnz .LL33
	jmp .LL34
.LL34:
	# $05.0 @*u8 = "Hello world"
	.loc 1 38 0
	lea rax, QWORD PTR [rip + .Ltext9]
	# $01.0 @*u8 = $05.0
	# $01.1 @*u8 = $01.0
	# goto L32
	jmp .LL32
.LL32:
	# $06.0 @*u8 = $01.1
	# ret $06.0
	ret
.LL33:
	# $04.0 @*u8 = "Grüße, \"Welt\"\t\\"
	.loc 1 37 0
	lea rax, QWORD PTR [rip + .Ltext10]
	# $01.2 @*u8 = $04.0
	# $01.1 @*u8 = $01.2
	# goto L32
	jmp .LL32
.size "arkoi_choose", .-"arkoi_choose"

.global "arkoi_many_texts"
.type "arkoi_many_texts", @function
"arkoi_many_texts":
	enter 88, 0
	push rbx
	push r12
	push r13
	push r14
	push r15
	# $03.0 @*u8 = "a"
	.loc 1 42 0
	lea rax, QWORD PTR [rip + .Ltext2]
	# $02.0 @*u8 = $03.0
	mov QWORD PTR [rbp - 8], rax
	# $05.0 @*u8 = "b"
	.loc 1 43 0
	lea rax, QWORD PTR [rip + .Ltext3]
	# $04.0 @*u8 = $05.0
	mov QWORD PTR [rbp - 16], rax
	# $07.0 @*u8 = "c"
	.loc 1 44 0
	lea rax, QWORD PTR [rip + .Ltext4]
	# $06.0 @*u8 = $07.0
	mov QWORD PTR [rbp - 24], rax
	# $09.0 @*u8 = "d"
	.loc 1 45 0
	lea rax, QWORD PTR [rip + .Ltext5]
	# $08.0 @*u8 = $09.0
	mov QWORD PTR [rbp - 32], rax
	# $11.0 @*u8 = "e"
	.loc 1 46 0
	lea rax, QWORD PTR [rip + .Ltext6]
	# $10.0 @*u8 = $11.0
	mov QWORD PTR [rbp - 40], rax
	# $13.0 @*u8 = "f"
	.loc 1 47 0
	lea rax, QWORD PTR [rip + .Ltext7]
	# $12.0 @*u8 = $13.0
	mov rdi, rax
	# $15.0 @*u8 = "g"
	.loc 1 48 0
	lea rax, QWORD PTR [rip + .Ltext11]
	# $14.0 @*u8 = $15.0
	# $17.0 @*u8 = "h"
	.loc 1 49 0
	lea rcx, QWORD PTR [rip + .Ltext8]
	# $16.0 @*u8 = $17.0
	mov r12, rcx
	# $19.0 @*u8 = "i"
	.loc 1 50 0
	lea rcx, QWORD PTR [rip + .Ltext12]
	# $18.0 @*u8 = $19.0
	mov rbx, rcx
	# $21.0 @*u8 = "j"
	.loc 1 51 0
	lea rcx, QWORD PTR [rip + .Ltext13]
	# $20.0 @*u8 = $21.0
	mov r13, rcx
	# $23.0 @*u8 = "k"
	.loc 1 52 0
	lea rcx, QWORD PTR [rip + .Ltext14]
	# $22.0 @*u8 = $23.0
	mov r14, rcx
	# $25.0 @*u8 = "l"
	.loc 1 53 0
	lea rcx, QWORD PTR [rip + .Ltext15]
	# $24.0 @*u8 = $25.0
	mov QWORD PTR [rbp - 48], rcx
	# $27.0 @*u8 = "m"
	.loc 1 54 0
	lea rcx, QWORD PTR [rip + .Ltext16]
	# $26.0 @*u8 = $27.0
	mov r15, rcx
	# $29.0 @*u8 = "n"
	.loc 1 55 0
	lea rcx, QWORD PTR [rip + .Ltext17]
	# $28.0 @*u8 = $29.0
	mov QWORD PTR [rbp - 56], rcx
	# $31.0 @*u8 = "o"
	.loc 1 56 0
	lea rcx, QWORD PTR [rip + .Ltext18]
	# $30.0 @*u8 = $31.0
	mov QWORD PTR [rbp - 64], rcx
	# $33.0 @*u8 = "p"
	.loc 1 57 0
	lea rcx, QWORD PTR [rip + .Ltext19]
	# $32.0 @*u8 = $33.0
	mov QWORD PTR [rbp - 72], rcx
	# $34.0 @*u8 = $02.0
	.loc 1 58 0
	mov rcx, QWORD PTR [rbp - 8]
	# $35.0 @*u8 = $04.0
	mov rsi, QWORD PTR [rbp - 16]
	# $36.0 @*u8 = $06.0
	mov rdx, QWORD PTR [rbp - 24]
	# $37.0 @*u8 = $08.0
	mov r8, QWORD PTR [rbp - 32]
	# $38.0 @*u8 = $10.0
	mov r10, QWORD PTR [rbp - 40]
	mov QWORD PTR [rbp - 80], r10
	# $39.0 @*u8 = $12.0
	mov r9, rdi
	# $40.0 @s32 = 42
	mov edi, 42
	# $41.0 @*u8 = $14.0
	# arg @*u8 $34.0
	# arg @*u8 $35.0
	# arg @*u8 $36.0
	# arg @*u8 $37.0
	# arg @*u8 $38.0
	# arg @*u8 $39.0
	# arg @s32 42
	# arg @*u8 $41.0
	# $50.0 @s32 = call[arkoi] seventh, 8
	sub rsp, 16
	mov rdi, rcx
	mov rcx, r8
	mov r8, QWORD PTR [rbp - 80]
	mov DWORD PTR [rsp], 42
	mov QWORD PTR [rsp + 8], rax
	call "arkoi_seventh"
	add rsp, 16
	mov ecx, eax
	# $51.0 @s32 = 42
	.loc 1 58 0
	mov eax, 42
	# $52.0 @bool = neq @s32 $50.0, 42
	cmp ecx, 42
	setne al
	# if $52.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# $54.0 @*u8 = $16.0
	.loc 1 60 0
	mov rsi, r12
	# $55.0 @*u8 = $18.0
	mov rax, rbx
	# $56.0 @*u8 = $20.0
	mov rdx, r13
	# $57.0 @*u8 = $22.0
	mov rcx, r14
	# $58.0 @*u8 = $24.0
	mov r8, QWORD PTR [rbp - 48]
	# $59.0 @*u8 = $26.0
	mov r9, r15
	# $60.0 @s32 = 42
	mov edi, 42
	# $61.0 @*u8 = $28.0
	mov r10, QWORD PTR [rbp - 56]
	mov QWORD PTR [rbp - 88], r10
	# arg @*u8 $54.0
	# arg @*u8 $55.0
	# arg @*u8 $56.0
	# arg @*u8 $57.0
	# arg @*u8 $58.0
	# arg @*u8 $59.0
	# arg @s32 42
	# arg @*u8 $61.0
	# $70.0 @s32 = call[arkoi] seventh, 8
	sub rsp, 16
	mov rdi, rsi
	mov rsi, rax
	mov DWORD PTR [rsp], 42
	mov r10, QWORD PTR [rbp - 88]
	mov QWORD PTR [rsp + 8], r10
	call "arkoi_seventh"
	add rsp, 16
	mov ecx, eax
	# $71.0 @s32 = 42
	.loc 1 60 0
	mov eax, 42
	# $72.0 @bool = neq @s32 $70.0, 42
	cmp ecx, 42
	setne al
	# if $72.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# $74.0 @*u8 = $30.0
	.loc 1 62 0
	mov rdi, QWORD PTR [rbp - 64]
	# $75.0 @*u8 = $32.0
	mov rsi, QWORD PTR [rbp - 72]
	# $76.0 @*u8 = $02.0
	mov rdx, QWORD PTR [rbp - 8]
	# $77.0 @*u8 = $04.0
	mov rcx, QWORD PTR [rbp - 16]
	# $78.0 @*u8 = $06.0
	mov r8, QWORD PTR [rbp - 24]
	# $79.0 @*u8 = $08.0
	mov r9, QWORD PTR [rbp - 32]
	# $80.0 @s32 = 42
	mov eax, 42
	# $81.0 @*u8 = $10.0
	mov rax, QWORD PTR [rbp - 40]
	# arg @*u8 $74.0
	# arg @*u8 $75.0
	# arg @*u8 $76.0
	# arg @*u8 $77.0
	# arg @*u8 $78.0
	# arg @*u8 $79.0
	# arg @s32 42
	# arg @*u8 $81.0
	# $90.0 @s32 = call[arkoi] seventh, 8
	sub rsp, 16
	mov DWORD PTR [rsp], 42
	mov QWORD PTR [rsp + 8], rax
	call "arkoi_seventh"
	add rsp, 16
	# $91.0 @s32 = 42
	.loc 1 62 0
	mov ecx, 42
	# $92.0 @bool = neq @s32 $90.0, 42
	cmp eax, 42
	setne al
	# if $92.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $94.0 @s32 = 0
	.loc 1 64 0
	mov eax, 0
	# $01.0 @s32 = 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L37
	jmp .LL37
.LL37:
	# $95.0 @s32 = $01.3
	# ret $95.0
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL44:
	# $93.0 @s32 = 7
	.loc 1 63 0
	mov eax, 7
	# $01.1 @s32 = 7
	mov eax, 7
	# $01.3 @s32 = $01.1
	# goto L37
	jmp .LL37
.LL41:
	# $73.0 @s32 = 6
	.loc 1 61 0
	mov eax, 6
	# $01.2 @s32 = 6
	mov eax, 6
	# $01.3 @s32 = $01.2
	# goto L37
	jmp .LL37
.LL38:
	# $53.0 @s32 = 5
	.loc 1 59 0
	mov eax, 5
	# $01.4 @s32 = 5
	mov eax, 5
	# $01.3 @s32 = $01.4
	# goto L37
	jmp .LL37
.size "arkoi_many_texts", .-"arkoi_many_texts"

.section .data
.section .rodata
	.Ltext0: .string	"first"
	.Ltext1: .string	"third"
	.Ltext2: .string	"a"
	.Ltext3: .string	"b"
	.Ltext4: .string	"c"
	.Ltext5: .string	"d"
	.Ltext6: .string	"e"
	.Ltext7: .string	"f"
	.Ltext8: .string	"h"
	.Ltext9: .string	"Hello world"
	.Ltext10: .string	"Gr\303\274\303\237e, \"Welt\"\011\\"
	.Ltext11: .string	"g"
	.Ltext12: .string	"i"
	.Ltext13: .string	"j"
	.Ltext14: .string	"k"
	.Ltext15: .string	"l"
	.Ltext16: .string	"m"
	.Ltext17: .string	"n"
	.Ltext18: .string	"o"
	.Ltext19: .string	"p"
