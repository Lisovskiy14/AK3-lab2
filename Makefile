SDK_PREFIX ?= arm-none-eabi-
CC = $(SDK_PREFIX)gcc
OBJCOPY = $(SDK_PREFIX)objcopy
QEMU = /home/nazar/opt/xPacks/qemu-arm/xpack-qemu-arm-7.2.0-1/bin/qemu-system-gnuarmeclipse

ASFLAGS = -x assembler-with-cpp -c -O0 -g3 -mcpu=cortex-m4 -mthumb -Wall
LDFLAGS = -mcpu=cortex-m4 -mthumb -Wall --specs=nosys.specs -nostdlib -lgcc -T./lscript.ld

all: firmware.elf

start.o: start.S
	$(CC) $(ASFLAGS) start.S -o start.o

lab2.o: lab2.S
	$(CC) $(ASFLAGS) lab2.S -o lab2.o

firmware.elf: start.o lab2.o
	$(CC) start.o lab2.o $(LDFLAGS) -o firmware.elf

qemu: firmware.elf
	$(OBJCOPY) -O binary -F elf32-littlearm firmware.elf firmware.bin
	$(QEMU) --board STM32F4-Discovery --mcu STM32F407VG --image firmware.bin -s -S -nographic

clean:
	rm -f *.o *.elf *.bin
