ASM=riscv64-unknown-elf-gcc
LD=riscv64-unknown-elf-ld
AR=riscv64-unknown-elf-ar
QEMU=qemu-system-riscv64


LIBPATH=.
LIBSRC=$(wildcard $(LIBPATH)/*.s)
OBJECTS = $(LIBSRC:.s=.o)
LIB=libasm.a

all:$(LIB)

$(LIB): $(OBJECTS)
	$(AR) rcs $@ $^

%.o : %.s
	$(ASM) -g -mcmodel=medany -c $< -o $@

clean:
	$(RM) *.riscv *.o $(LIB) $(OBJECTS) *~
