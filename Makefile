flags := -f elf
ldflags := -m elf_i386 -T link.ld
NASMENV=-i include/
export NASMENV

.PHONY: clean run

all: boot.img

boot.img: main.elf
	objcopy -I elf32-i386 -O binary $^ main.bin 
	truncate -s %512 main.bin
	mv -f main.bin $@
	chmod 644 $@
	chmod 755 ptable.sh
	./ptable.sh
	
main.elf: main.o
	ld $(ldflags) $^ -o $@
	chmod 644 main.elf
	
main.o: main.asm
	nasm $(flags) $^ -o $@

clean: 
	rm -f *.o *.img *.elf

run: boot.img
		qemu-system-i386 -nographic -hda $^ -m 512