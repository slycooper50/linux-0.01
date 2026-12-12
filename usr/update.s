.globl _start
.text
_start:
    movl $5, %eax          # sys_open("/dev/tty0", O_RDWR=2, 0)
    movl $tty, %ebx
    movl $2, %ecx
    xorl %edx, %edx
    int  $0x80

    movl %eax, %ebx        # fd returned by open (0)
    movl $4, %eax          # sys_write
    movl $msg, %ecx
    movl $len, %edx
    int  $0x80

    movl $1, %eax          # sys_exit(0)
    xorl %ebx, %ebx
    int  $0x80

.data
tty:
    .ascii "/dev/tty0\0"
msg:
    .ascii "Hello from /bin/update!\r\n"
    len = . - msg
