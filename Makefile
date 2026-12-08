CC = mos-nes-nrom-clang
CFLAGS = -Oz -flto -ffunction-sections -fdata-sections -Isrc
LDFLAGS = -flto -Wl,--gc-sections -Wl,--print-memory-usage -lneslib -lnesdoug
TARGET = nes-tdd-demo.nes

SRCS = $(wildcard src/*.c src/*.s)
HEADERS = $(wildcard src/*.h)

MESEN ?= $(HOME)/.local/opt/mesen2/Mesen
MESEN_PRELOAD ?= /usr/lib64/libstdc++.so.6

TESTS = tests/hello.lua tests/font.lua tests/hello_again.lua tests/sprite.lua tests/movement.lua tests/movement.lua

all: $(TARGET)

$(TARGET): $(SRCS) $(HEADERS)
	@command -v $(CC) >/dev/null || { echo "$(CC) not found: install llvm-mos (PATH or CC=<path>), or use 'make podman'"; exit 1; }
	$(CC) $(CFLAGS) $(SRCS) -o $(TARGET) $(LDFLAGS)
	@echo "[SUCCESS] Built $(TARGET) for NES NROM"

podman:
	podman build -t llvm-mos-demo -f Containerfile .
	podman run --rm -v "$(CURDIR)":/src:Z llvm-mos-demo make

clean:
	rm -f $(TARGET) $(TARGET:.nes=.elf) $(TARGET:.nes=.nes.elf) $(TARGET:.nes=.mlb)
	rm -rf tests/out

test:
	@test -f $(TARGET) || { echo "build $(TARGET) first"; exit 1; }
	@! find src -type f -newer $(TARGET) | grep -q . || { echo "$(TARGET) is older than its sources: rebuild (make podman)"; exit 1; }
	mkdir -p tests/out
	@for t in $(TESTS); do \
		echo "== $$t"; \
		ROOT=$(CURDIR) LD_PRELOAD=$(MESEN_PRELOAD) timeout 300 $(MESEN) --testRunner \
			--nes.port1.type=NesController --debug.scriptWindow.allowIoOsAccess=true \
			$(TARGET) $$t; rc=$$?; \
		if [ $$rc -eq 1 ]; then echo "RED: $$t has failing checks"; exit 1; \
		elif [ $$rc -ne 0 ]; then echo "BROKEN: $$t (runner exit $$rc), not a red"; exit 2; fi; \
	done

.PHONY: all podman test clean
