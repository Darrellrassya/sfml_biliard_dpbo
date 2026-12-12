CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra
LDFLAGS  ?= -lsfml-graphics -lsfml-window -lsfml-system

SRC := $(wildcard src/*.cpp)
OBJ := $(patsubst src/%.cpp,build/%.o,$(SRC))

app: $(OBJ)
	$(CXX) $(OBJ) $(LDFLAGS) -o app

build/%.o: src/%.cpp | build
	$(CXX) $(CXXFLAGS) -Iinclude -c $< -o $@

build:
	mkdir -p build

run: app
	./app

clean:
	rm -rf build app

.PHONY: run clean
