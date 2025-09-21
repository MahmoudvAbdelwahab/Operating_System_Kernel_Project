TARGET=kernel.bin
ISO=iso/kernel.iso

all: $(TARGET)

$(TARGET): kernel/kernel.c
	x86_64-elf-gcc -ffreestanding -O2 -c kernel/kernel.c -o kernel.o
	x86_64-elf-ld -o $(TARGET) -Ttext 0x1000 kernel.o --oformat binary

iso: $(TARGET)
	mkdir -p iso/boot/grub
	cp $(TARGET) iso/boot/
	echo 'set timeout=0' > iso/boot/grub/grub.cfg
	echo 'set default=0' >> iso/boot/grub/grub.cfg
	echo 'menuentry "My Kernel" {' >> iso/boot/grub/grub.cfg
	echo '  multiboot /boot/$(TARGET)' >> iso/boot/grub/grub.cfg
	echo '  boot' >> iso/boot/grub/grub.cfg
	echo '}' >> iso/boot/grub/grub.cfg
	grub-mkrescue -o $(ISO) iso

run: iso
	qemu-system-x86_64 $(ISO)

clean:
	rm -rf *.bin kernel.o iso
