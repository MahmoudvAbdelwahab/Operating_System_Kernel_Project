# Operating_System_Kernel_Project

Minimal x86_64 OS Kernel Project (for learning).

Features:
- Prints "Hello, Kernel!" at boot
- Bootable via GRUB
- Runs in QEMU for testing

Requirements:
- GCC cross-compiler for x86_64 (x86_64-elf-gcc)
- GRUB 2 tools (grub-mkrescue)
- QEMU

Build & Run:
1. Build ISO:
   ```bash
   make iso
   ```
2. Run in QEMU:
   ```bash
   make run
   ```
