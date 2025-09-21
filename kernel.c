#include "kernel.h"

void kernel_main() {
    const char *msg = "Hello, Kernel!";
    char *video_memory = (char *)0xb8000;
    for (int i = 0; msg[i] != '\0'; i++) {
        video_memory[i*2] = msg[i];
        video_memory[i*2+1] = 0x07; // light grey on black
    }
    while (1) {}
}
