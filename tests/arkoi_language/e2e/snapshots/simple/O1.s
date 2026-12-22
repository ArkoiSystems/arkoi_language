.intel_syntax noprefix
.file 1 "arkoi_language/e2e/programs/simple.ark"

.section .note.GNU-stack, "", @progbits
.section .text
.global "main"
.type "main", @function
"main":
	# ret 0
	mov eax, 0
	ret
.size "main", .-"main"

.section .data
