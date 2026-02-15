#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    setuid(0);
    setgid(0);
    if (argc > 2 && strcmp(argv[1], "-c") == 0) {
        char *args[4];
        args[0] = "/system/bin/sh";
        args[1] = "-c";
        args[2] = argv[2];
        args[3] = NULL;
        execv(args[0], args);
    } else {
        execl("/system/bin/sh", "/system/bin/sh", NULL);
    }
    return 0;
}
