## Makefile for building the SFML example
# - Detects Homebrew prefix on macOS
# - Uses pkg-config when available
# - Builds into bin/app

# Detect Homebrew prefix (macOS). If brew is not available, fall back to /opt/homebrew
HOMEBREW_PREFIX := $(shell brew --prefix 2>/dev/null || echo /opt/homebrew)

SFML_VERSION ?= 3.0.2
SFML_PATH ?= $(HOMEBREW_PREFIX)/Cellar/sfml/$(SFML_VERSION)

CXX ?= clang++
CXXFLAGS ?= -std=c++17 -g -Wall -Wextra

SRCS := $(shell find src -type f -name "*.cpp")
BIN_DIR := bin
TARGET := $(BIN_DIR)/app

# Try pkg-config first for SFML flags
PKG_CFLAGS := $(shell pkg-config --cflags sfml-graphics 2>/dev/null)
PKG_LIBS := $(shell pkg-config --libs sfml-graphics 2>/dev/null)

ifeq ($(strip $(PKG_CFLAGS)$(PKG_LIBS)),)
  # Fallback to manual include/link paths (Homebrew default location)
  SFML_INCLUDE := $(SFML_PATH)/include
  SFML_LIB := $(SFML_PATH)/lib
  LDFLAGS := -L$(SFML_LIB) -lsfml-graphics -lsfml-window -lsfml-system -lsfml-audio -lsfml-network
  CXXFLAGS += -I$(SFML_INCLUDE)
else
  CXXFLAGS += $(PKG_CFLAGS)
  LDFLAGS := $(PKG_LIBS)
endif

all: $(TARGET)

$(TARGET): $(SRCS)
	@mkdir -p $(BIN_DIR)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS)

run: $(TARGET)
	./$(TARGET)

clean:
	@rm -rf $(BIN_DIR) *.o

.PHONY: all clean run

