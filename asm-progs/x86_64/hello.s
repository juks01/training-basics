/* To disable some weird Ubuntu warning */
.section .note.GNU-stack,"",@progbits

/* Set read only data of message and it's length */
.section .rodata
msg:
	.ascii        "Hello World!\n"
msglen = . - msg

/* Start text(?) section */
.section .text

/* define function as globally callable */
.globl main
main:

	/* write command to 64bit long reg. */
	mov $1, %rax
	/*  */
	mov $1, %rdi
	/* load msg data to register */
	lea msg, %rsi
	/* move msg length to register */
	mov $msglen, %rdx
	/* Invoke syscall to proceed orders */
	syscall


        /* exit command to 64bit long reg. */
        mov $60, %rax
        /* exit code (0) to reg.dest.idx */
	mov $0, %rdi
	/* Invoke syscall to proceed orders */
	syscall
