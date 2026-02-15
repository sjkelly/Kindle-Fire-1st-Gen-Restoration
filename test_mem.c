#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <string.h>

int main() {
    char target[] = "ORIGINAL_STRING";
    int fd = open("/proc/self/mem", O_RDWR);
    if (fd < 0) {
        perror("open");
        return 1;
    }
    printf("Before: %s\n", target);
    if (lseek(fd, (unsigned long)target, SEEK_SET) == (off_t)-1) {
        perror("lseek");
        return 1;
    }
    if (write(fd, "MODIFIED_STRING", 15) < 0) {
        perror("write");
        return 1;
    }
    printf("After: %s\n", target);
    close(fd);
    return 0;
}
