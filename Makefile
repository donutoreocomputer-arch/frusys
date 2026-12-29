AS = nasm
ASFLAGS = -f bin -l start.lst -o $(BIN)
SRC = boot/start.asm
BIN = start.bin
IMG = start.img

.PHONY: build image clean boot
build:
	$(AS) $(ASFLAGS) $(SRC)

image:
	cp $(BIN) $(IMG)
	truncate -s 1440k $(IMG)

clean:
	rm $(BIN) $(IMG) start.lst kernel.lst $(BIN2)

boot:
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG)

boot_debug:
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG) -s -S

everything:
	$(AS) $(ASFLAGS) $(SRC)
	cp $(BIN) $(IMG) start.lst
	truncate -s 1440k $(IMG)
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG)
