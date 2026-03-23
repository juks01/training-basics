.globl _start
_start:

        mov w8, #93     // exit syscall is #93
        mov x0, #0      // #0 = return 0
        svc #0          // invoke syscall

