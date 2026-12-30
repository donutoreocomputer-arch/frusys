AS = nasm
ASFLAGS = -f bin
SRC = boot/sector.asm
SRC2 = core/main.asm
BIN = sector.bin
BIN2 = main.bin
IMG = frusys.img

.PHONY: build image clean boot everything all
all: everything

build:
	$(AS) $(ASFLAGS) -o $(BIN) $(SRC)
	$(AS) $(ASFLAGS) -o $(BIN2) $(SRC2)

image:
	touch $(IMG)
	cat $(BIN) $(BIN2) > $(IMG)
	truncate -s 1440k $(IMG)

clean:
	rm $(BIN) $(IMG) $(BIN2)

boot:
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG)

boot_debug:
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG) -s -S

everything:
	$(AS) $(ASFLAGS) -o $(BIN) $(SRC)
	$(AS) $(ASFLAGS) -o $(BIN2) $(SRC2)
	touch $(IMG)
	cat $(BIN) $(BIN2) > $(IMG)
	truncate -s 1440k $(IMG)
	qemu-system-i386 -drive if=ide,format=raw,file=$(IMG)
