.PHONY: all toolchain libuv hwloc openssl xmrig clean

all:
	./build.sh all

toolchain:
	./build.sh toolchain

libuv:
	./build.sh libuv

hwloc:
	./build.sh hwloc

openssl:
	./build.sh openssl

xmrig: libuv hwloc openssl
	./build.sh xmrig

clean:
	./build.sh clean
