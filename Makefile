ASM = nasm
LD = ld

ASMFLAGS = -f elf64
LDFLAGS = -shared

SRCS = $(wildcard src/*.asm)
OBJS = $(patsubst src/%.asm, build/%.o, $(SRCS))

OUT = build/libasmgfx.so

all: $(OUT)

$(OUT): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^

build/%.o: src/%.asm
	mkdir -p build
	$(ASM) $(ASMFLAGS) $< -o $@

clean:
	rm -rf build

.PHONY: all clean
