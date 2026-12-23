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
	# $06.0 @s32 = call[arkoi] returned_texts, 0
	.loc 1 4 0
	call "arkoi_returned_texts"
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
	# $10.0 @s32 = call[arkoi] many_texts, 0
	.loc 1 6 0
	call "arkoi_many_texts"
	# $12.0 @bool = neq @s32 $10.0, 0
	.loc 1 6 0
	cmp eax, 0
	setne al
	# if $12.0 then L8 else L9
	test al, al
	jnz .LL8
	jmp .LL9
.LL9:
	# $01.0 @s32 = 0
	.loc 1 8 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L1
	jmp .LL1
.LL1:
	# ret $01.3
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
	lea rax, QWORD PTR [rip + .Ltext0]
	# $04.0 @*u8 = "third"
	lea rcx, QWORD PTR [rip + .Ltext1]
	# arg @*u8 $02.0
	# arg @s32 42
	# arg @*u8 $04.0
	# $08.0 @s32 = call[arkoi] second, 3
	mov rdi, rax
	mov esi, 42
	mov rdx, rcx
	call "arkoi_second"
	# $10.0 @bool = neq @s32 $08.0, 42
	.loc 1 12 0
	cmp eax, 42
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
	# $30.0 @bool = neq @s32 $28.0, 42
	.loc 1 14 0
	cmp eax, 42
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
	# arg @*u8 $33.0
	# arg @s32 42
	# arg @*u8 $33.0
	# $40.0 @s32 = call[arkoi] second, 3
	.loc 1 17 0
	mov rdi, rax
	mov esi, 42
	mov rdx, rax
	call "arkoi_second"
	# $42.0 @bool = neq @s32 $40.0, 42
	.loc 1 17 0
	cmp eax, 42
	setne al
	# if $42.0 then L19 else L20
	test al, al
	jnz .LL19
	jmp .LL20
.LL20:
	# $01.0 @s32 = 0
	.loc 1 19 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L12
	jmp .LL12
.LL12:
	# ret $01.3
	leave
	ret
.LL19:
	# $01.1 @s32 = 3
	.loc 1 18 0
	mov eax, 3
	# $01.3 @s32 = $01.1
	# goto L12
	jmp .LL12
.LL16:
	# $01.2 @s32 = 2
	.loc 1 15 0
	mov eax, 2
	# $01.3 @s32 = $01.2
	# goto L12
	jmp .LL12
.LL13:
	# $01.4 @s32 = 1
	.loc 1 13 0
	mov eax, 1
	# $01.3 @s32 = $01.4
	# goto L12
	jmp .LL12
.size "arkoi_mixed_arguments", .-"arkoi_mixed_arguments"

.global "arkoi_second"
.type "arkoi_second", @function
"arkoi_second":
	# $03.0 @s32 = $value.0
	mov eax, esi
	# ret $03.0
	ret
.size "arkoi_second", .-"arkoi_second"

.global "arkoi_seventh"
.type "arkoi_seventh", @function
"arkoi_seventh":
	enter 0, 0
	# $08.0 @s32 = $value.0
	mov eax, DWORD PTR [rbp + 16]
	# ret $08.0
	leave
	ret
.size "arkoi_seventh", .-"arkoi_seventh"

.global "arkoi_returned_texts"
.type "arkoi_returned_texts", @function
"arkoi_returned_texts":
	enter 8, 0
	push rbx
	# arg @bool 1
	# $05.0 @*u8 = call[arkoi] choose, 1
	.loc 1 29 0
	mov dil, 1
	call "arkoi_choose"
	# arg @bool 0
	# $08.0 @*u8 = call[arkoi] choose, 1
	.loc 1 30 0
	mov dil, 0
	call "arkoi_choose"
	mov rbx, rax
	# arg @bool 1
	# $11.0 @*u8 = call[arkoi] choose, 1
	.loc 1 31 0
	mov dil, 1
	call "arkoi_choose"
	# arg @*u8 $11.0
	# arg @s32 42
	# arg @*u8 $08.0
	# $17.0 @s32 = call[arkoi] second, 3
	.loc 1 31 0
	mov rdi, rax
	mov esi, 42
	mov rdx, rbx
	call "arkoi_second"
	# $19.0 @bool = neq @s32 $17.0, 42
	.loc 1 31 0
	cmp eax, 42
	setne al
	# if $19.0 then L28 else L29
	test al, al
	jnz .LL28
	jmp .LL29
.LL29:
	# $01.0 @s32 = 0
	.loc 1 33 0
	mov eax, 0
	# $01.1 @s32 = $01.0
	# goto L27
	jmp .LL27
.LL27:
	# ret $01.1
	pop rbx
	leave
	ret
.LL28:
	# $01.2 @s32 = 4
	.loc 1 32 0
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
	# if $02.0 then L33 else L34
	.loc 1 36 0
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
	# ret $01.1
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
	lea rdx, QWORD PTR [rip + .Ltext2]
	# $02.0 @*u8 = $03.0
	mov QWORD PTR [rbp - 8], rdx
	# $05.0 @*u8 = "b"
	.loc 1 43 0
	lea rcx, QWORD PTR [rip + .Ltext3]
	# $04.0 @*u8 = $05.0
	mov QWORD PTR [rbp - 16], rcx
	# $07.0 @*u8 = "c"
	.loc 1 44 0
	lea rax, QWORD PTR [rip + .Ltext4]
	# $06.0 @*u8 = $07.0
	mov QWORD PTR [rbp - 24], rax
	# $09.0 @*u8 = "d"
	.loc 1 45 0
	lea r8, QWORD PTR [rip + .Ltext5]
	# $08.0 @*u8 = $09.0
	mov QWORD PTR [rbp - 32], r8
	# $11.0 @*u8 = "e"
	.loc 1 46 0
	lea r9, QWORD PTR [rip + .Ltext6]
	# $10.0 @*u8 = $11.0
	mov QWORD PTR [rbp - 40], r9
	# $13.0 @*u8 = "f"
	.loc 1 47 0
	lea r10, QWORD PTR [rip + .Ltext7]
	mov QWORD PTR [rbp - 48], r10
	# $15.0 @*u8 = "g"
	.loc 1 48 0
	lea r10, QWORD PTR [rip + .Ltext11]
	mov QWORD PTR [rbp - 56], r10
	# $17.0 @*u8 = "h"
	.loc 1 49 0
	lea rsi, QWORD PTR [rip + .Ltext8]
	# $16.0 @*u8 = $17.0
	mov rbx, rsi
	# $19.0 @*u8 = "i"
	.loc 1 50 0
	lea rsi, QWORD PTR [rip + .Ltext12]
	# $18.0 @*u8 = $19.0
	mov r12, rsi
	# $21.0 @*u8 = "j"
	.loc 1 51 0
	lea rsi, QWORD PTR [rip + .Ltext13]
	# $20.0 @*u8 = $21.0
	mov r13, rsi
	# $23.0 @*u8 = "k"
	.loc 1 52 0
	lea rsi, QWORD PTR [rip + .Ltext14]
	# $22.0 @*u8 = $23.0
	mov QWORD PTR [rbp - 64], rsi
	# $25.0 @*u8 = "l"
	.loc 1 53 0
	lea rsi, QWORD PTR [rip + .Ltext15]
	# $24.0 @*u8 = $25.0
	mov QWORD PTR [rbp - 72], rsi
	# $27.0 @*u8 = "m"
	.loc 1 54 0
	lea rsi, QWORD PTR [rip + .Ltext16]
	# $26.0 @*u8 = $27.0
	mov QWORD PTR [rbp - 80], rsi
	# $29.0 @*u8 = "n"
	.loc 1 55 0
	lea rsi, QWORD PTR [rip + .Ltext17]
	# $28.0 @*u8 = $29.0
	mov QWORD PTR [rbp - 88], rsi
	# $31.0 @*u8 = "o"
	.loc 1 56 0
	lea rsi, QWORD PTR [rip + .Ltext18]
	# $30.0 @*u8 = $31.0
	mov r15, rsi
	# $33.0 @*u8 = "p"
	.loc 1 57 0
	lea rsi, QWORD PTR [rip + .Ltext19]
	# $32.0 @*u8 = $33.0
	mov r14, rsi
	# arg @*u8 $03.0
	# arg @*u8 $05.0
	# arg @*u8 $07.0
	# arg @*u8 $09.0
	# arg @*u8 $11.0
	# arg @*u8 $13.0
	# arg @s32 42
	# arg @*u8 $15.0
	# $50.0 @s32 = call[arkoi] seventh, 8
	.loc 1 58 0
	sub rsp, 16
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, rax
	mov rcx, r8
	mov r8, r9
	mov r9, QWORD PTR [rbp - 48]
	mov DWORD PTR [rsp], 42
	mov r10, QWORD PTR [rbp - 56]
	mov QWORD PTR [rsp + 8], r10
	call "arkoi_seventh"
	add rsp, 16
	# $52.0 @bool = neq @s32 $50.0, 42
	.loc 1 58 0
	cmp eax, 42
	setne al
	# if $52.0 then L38 else L39
	test al, al
	jnz .LL38
	jmp .LL39
.LL39:
	# goto L40
	jmp .LL40
.LL40:
	# arg @*u8 $16.0
	# arg @*u8 $18.0
	# arg @*u8 $20.0
	# arg @*u8 $22.0
	# arg @*u8 $24.0
	# arg @*u8 $26.0
	# arg @s32 42
	# arg @*u8 $28.0
	# $70.0 @s32 = call[arkoi] seventh, 8
	.loc 1 60 0
	sub rsp, 16
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	mov rcx, QWORD PTR [rbp - 64]
	mov r8, QWORD PTR [rbp - 72]
	mov r9, QWORD PTR [rbp - 80]
	mov DWORD PTR [rsp], 42
	mov r10, QWORD PTR [rbp - 88]
	mov QWORD PTR [rsp + 8], r10
	call "arkoi_seventh"
	add rsp, 16
	# $72.0 @bool = neq @s32 $70.0, 42
	.loc 1 60 0
	cmp eax, 42
	setne al
	# if $72.0 then L41 else L42
	test al, al
	jnz .LL41
	jmp .LL42
.LL42:
	# goto L43
	jmp .LL43
.LL43:
	# arg @*u8 $30.0
	# arg @*u8 $32.0
	# arg @*u8 $02.0
	# arg @*u8 $04.0
	# arg @*u8 $06.0
	# arg @*u8 $08.0
	# arg @s32 42
	# arg @*u8 $10.0
	# $90.0 @s32 = call[arkoi] seventh, 8
	.loc 1 62 0
	sub rsp, 16
	mov rdi, r15
	mov rsi, r14
	mov rdx, QWORD PTR [rbp - 8]
	mov rcx, QWORD PTR [rbp - 16]
	mov r8, QWORD PTR [rbp - 24]
	mov r9, QWORD PTR [rbp - 32]
	mov DWORD PTR [rsp], 42
	mov r10, QWORD PTR [rbp - 40]
	mov QWORD PTR [rsp + 8], r10
	call "arkoi_seventh"
	add rsp, 16
	# $92.0 @bool = neq @s32 $90.0, 42
	.loc 1 62 0
	cmp eax, 42
	setne al
	# if $92.0 then L44 else L45
	test al, al
	jnz .LL44
	jmp .LL45
.LL45:
	# $01.0 @s32 = 0
	.loc 1 64 0
	mov eax, 0
	# $01.3 @s32 = $01.0
	# goto L37
	jmp .LL37
.LL37:
	# ret $01.3
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret
.LL44:
	# $01.1 @s32 = 7
	.loc 1 63 0
	mov eax, 7
	# $01.3 @s32 = $01.1
	# goto L37
	jmp .LL37
.LL41:
	# $01.2 @s32 = 6
	.loc 1 61 0
	mov eax, 6
	# $01.3 @s32 = $01.2
	# goto L37
	jmp .LL37
.LL38:
	# $01.4 @s32 = 5
	.loc 1 59 0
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
