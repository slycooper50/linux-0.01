.code32
.globl _start
_start:
    popl %eax
    pushl %eax
    call main
    pushl $0
    call _exit
