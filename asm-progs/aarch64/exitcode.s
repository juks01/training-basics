
.globl main
main:

        mov w8, #93     // exit syscall is #93
        mov x0, #77     // #77 = return 77
        svc #0          // invoke syscall

