AS	= as --32 -g
LD	= ld
LDFLAGS	= -m elf_i386 --oformat binary -T sh.ld
CC	= gcc
CFLAGS	= -m32 -march=i386 -O2 -I../include -fno-pic -fno-pie\
	  -fno-stack-protector -nostdlib -ffreestanding -fleading-underscore
OBJS	= crt0.o
LIBS = ../lib/lib.a
MNT_PT = ../mnt


.c.s:
	$(CC) $(CFLAGS) \
	-S -o $*.s $<
.s.o:
	$(AS) -c -o $*.o $<
.c.o:
	$(CC) $(CFLAGS) \
	-c -o $*.o $<

all: sh update disks

sh: $(OBJS) sh.o
	$(LD) $(LDFLAGS) $(OBJS) sh.o $(LIBS) -o sh

update: $(OBJS) update.o
	#$(LD) $(LDFLAGS) $(OBJS) update.o $(LIBS) -o update
	as --32 -o update.o update.s
	ld -m elf_i386 -T aout.ld -o update update.o
	chmod 755 update

disks: hda.img hdb.img

hda.img hdb.img:
	dd if=/dev/zero of=$@ bs=512 count=83300
	printf "o\nn\np\n1\n2048\n83299\nx\nb\n17\nr\nt\n81\nw\n" | fdisk -u=sectors -C 980 -H 5 -S 17 $@
	dd if=/dev/zero of=$@.part bs=512 count=83283
	mkfs.minix -1 -n 14 $@.part
	dd if=$@.part of=$@ bs=512 seek=17 conv=notrunc
	rm -f $@.part

mount: hdb.img
	mkdir -p $(MNT_PT)
	LOOP_DEV=$$(sudo losetup -fP --show hdb.img);\
	sudo mount $${LOOP_DEV}p1 $(MNT_PT)
	
umount: 
	@if mountpoint -q $(MNT_PT); then \
		LOOP_P1=$$(findmnt -n -o SOURCE --target $(MNT_PT)); \
		sudo umount $(MNT_PT); \
		sudo losetup -d "$${LOOP_P1%p*}"; \
	fi

install: all
	LOOP=$$(sudo losetup --show -fP hdb.img) && \
	sudo mount -t minix "$${LOOP}p1" ../mnt && \
	sudo mkdir -p ../mnt/dev ../mnt/bin ../mnt/etc && \
	sudo test -c ../mnt/dev/tty0 || sudo mknod ../mnt/dev/tty0 c 4 0 && \
	sudo cp sh ../mnt/bin/sh && sudo chmod +x ../mnt/bin/sh && \
	sudo cp update ../mnt/bin/update && sudo chmod +x ../mnt/bin/update && \
	sudo umount ../mnt && \
	sudo losetup -d "$$LOOP"

clean:
	rm -f *.o *.part sh update hda.img hdb.img
