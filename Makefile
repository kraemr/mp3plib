CXX := clang++
CXXFLAGS := -Wall -Wextra -O2 -std=c++17 -fPIC
LDFLAGS := -shared

SRC_DIR := src
OBJ_DIR := build
BIN := $(OBJ_DIR)/mp3pcli.out
LIB := $(OBJ_DIR)/mp3plib.so

SRCS_ALL := $(wildcard $(SRC_DIR)/*.cpp)
SRCS_NOCLI := $(filter-out $(SRC_DIR)/cli.cpp, $(SRCS_ALL))

OBJS_ALL := $(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(SRCS_ALL))
OBJS_NOCLI := $(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(SRCS_NOCLI))

# Default target → build shared library
all: $(LIB)

# Build Test binary with cli.cpp
Test: $(BIN)

$(BIN): $(OBJS_ALL)
	@mkdir -p $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Build shared library without cli.cpp
$(LIB): $(OBJS_NOCLI)
	@mkdir -p $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) $(LDFLAGS) -o $@ $^

# Compile rule
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
	@mkdir -p $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Clean
clean:
	rm -rf $(OBJ_DIR)

.PHONY: all clean Test
