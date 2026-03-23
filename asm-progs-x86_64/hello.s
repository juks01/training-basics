.section .note.GNU-stack,"",@progbits
.section .rodata
msg:
	.ascii        "Hello World!\n"
msglen = . - msg

.section .text
.globl main
main:

	mov $1, %rax
	mov $1, %rdi
	lea msg, %rsi
	mov $msglen, %rdx
	syscall


	mov $60, %rax
	mov $0, %rdi
	syscall
