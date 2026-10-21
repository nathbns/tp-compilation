ASM=riscv64-unknown-elf-gcc
LD=riscv64-unknown-elf-ld
AR=riscv64-unknown-elf-ar
QEMU=qemu-system-riscv64

LIBPATH=./libasm
LIB=libasm.a

MAIN=test_print2

all: run

run: $(MAIN).riscv
	$(QEMU) -machine virt -nographic -bios none -kernel $^

$(MAIN).riscv: $(MAIN).o $(LIBPATH)/libasm.a
	$(LD) -T $(LIBPATH)/ilm.ld -L$(LIBPATH) -o $@ $< -u _start --whole-archive -lasm 

%.o : %.c
	riscv64-unknown-elf-gcc -g -mcmodel=medany -c $< -o $@

$(LIBPATH)/libasm.a:
	make -C $(LIBPATH)

clean:
	$(RM) *.riscv *.o $(LIB) $(OBJECTS) *~
	make -C $(LIBPATH) clean
