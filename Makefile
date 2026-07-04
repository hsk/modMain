
all: main.exe

main.exe: src/main.cpp src/modA/modA.hpp src/modB/modB.hpp
	g++ src/main.cpp -o main.exe

run: all
	./main.exe

ini src/modA/modA.hpp src/modB/modB.hpp:
	git submodule init
	git submodule update
update:
	git submodule update --remote --merge
clean:
	rm -f main.exe

.PHONY: all clean
