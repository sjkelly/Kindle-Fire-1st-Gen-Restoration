#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>
#include "headers/cutils/sockets.h"
#include "headers/sys/system_properties.h"

int socket_local_client(const char *name, int namespaceId, int type) {
    int s;
    struct sockaddr_un addr;
    if ((s = socket(AF_LOCAL, type, 0)) < 0) return -1;
    memset(&addr, 0, sizeof(addr));
    addr.sun_family = AF_LOCAL;
    snprintf(addr.sun_path, sizeof(addr.sun_path), "/dev/socket/%s", name);
    printf("[DEBUG] Connecting to socket: %s\n", addr.sun_path);
    if (connect(s, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
        perror("[DEBUG] connect failed");
        close(s);
        return -1;
    }
    return s;
}

int __system_property_get(const char *name, char *value) {
    if (strcmp(name, "ro.build.version.release") == 0) {
        strcpy(value, "2.3.4");
        return 5;
    }
    return 0;
}

int property_get(const char *key, char *value, const char *default_value) {
    if (default_value) strcpy(value, default_value);
    return 0;
}

int property_set(const char *key, const char *value) {
    return 0;
}
