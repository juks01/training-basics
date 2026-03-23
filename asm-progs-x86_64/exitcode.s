.section .note.GNU-stack,"",@progbits

.section .text

.globl main
main:
	/* exit command to 64bit long reg. */
        mov $60, %rax
	/* exit code (77) to reg.dest.idx */
 	mov $77, %rdi
	/* Invoke syscall to proceed orders */
	syscall
