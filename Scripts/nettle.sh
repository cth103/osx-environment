#!/bin/bash -e

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  assembler="--disable-assembler"
fi

tar xzf $CBS_ARCHIVES/nettle-3.6.tar.gz
cd nettle-3.6
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
   LDFLAGS="$CBS_OSX_FLAGS" \
   CC_FOR_BUILD="clang -Wno-implicit-function-declaration" \
  ./configure --prefix=$CBS_ROOT --enable-static --disable-shared $assembler \
  --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL && make install
