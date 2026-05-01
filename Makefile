CC      := gcc
CXX     := g++
CFLAGS  := -O3 -march=native -Wall -Wextra -std=c17
CXXFLAGS := -O3 -march=native -Wall -Wextra -std=c++20

CFLAGS_DBG  := -g -fsanitize=address,undefined -std=c17
CXXFLAGS_DBG := -g -fsanitize=address,undefined -std=c++20

C_SRCS   := $(wildcard src/c/*.c)
CPP_SRCS := $(wildcard src/cpp/*.cpp)

C_BINS   := $(patsubst src/c/%.c, bin/%, $(C_SRCS))
CPP_BINS := $(patsubst src/cpp/%.cpp, bin/%, $(CPP_SRCS))

C_DBG_BINS   := $(patsubst src/c/%.c, bin/debug/%, $(C_SRCS))
CPP_DBG_BINS := $(patsubst src/cpp/%.cpp, bin/debug/%, $(CPP_SRCS))

.PHONY: all clean help

all: $(C_BINS) $(CPP_BINS)

bin/%: src/c/%.c | bin/
	$(CC) $(CFLAGS) $< -o $@ -lm

bin/%: src/cpp/%.cpp | bin/
	$(CXX) $(CXXFLAGS) $< -o $@

bin/debug/%: src/c/%.c | bin/debug/
	$(CC) $(CFLAGS_DBG) $< -o $@ -lm

bin/debug/%: src/cpp/%.cpp | bin/debug/
	$(CXX) $(CXXFLAGS_DBG) $< -o $@

bin/:
	mkdir -p bin

bin/debug/:
	mkdir -p bin/debug

clean:
	rm -rf bin/

help:
	@echo "Sankhya C/C++ build system"
	@echo ""
	@echo "Usage:"
	@echo "  make <name>          Build src/c/<name>.c or src/cpp/<name>.cpp -> bin/<name>"
	@echo "  make debug/<name>    Build with -g -fsanitize=address,undefined -> bin/debug/<name>"
	@echo "  make all             Build all sources in src/c/ and src/cpp/"
	@echo "  make clean           Remove bin/"
	@echo "  make help            Print this help"
	@echo ""
	@echo "Release flags:  $(CFLAGS)"
	@echo "Debug flags:    $(CFLAGS_DBG)"
	@echo ""
	@echo "C sources:"
	@for f in $(C_SRCS); do echo "  $$f"; done
	@echo "C++ sources:"
	@for f in $(CPP_SRCS); do echo "  $$f"; done
