#define __LIBRARY__
#include <unistd.h>

int errno;

_syscall3(int, read, int, fd, char *, buf, off_t, count)
_syscall3(int, write, int, fd, const char *, buf, off_t, count)

void main(void)
{
    char buf[128];
    int n;

    write(1, "Sly C Shell ready. Type something:\n", 35);
    for (;;) {
        n = read(0, buf, sizeof(buf));
        if (n > 0) {
            write(1, "Echo: ", 6);
            write(1, buf, n);
        }
    }
}
