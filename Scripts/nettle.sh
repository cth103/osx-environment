#!/bin/bash -e

VERSION=3.10.2

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  assembler="--disable-assembler"
fi

tar xzf $CBS_ARCHIVES/nettle-$VERSION.tar.gz
cd nettle-$VERSION
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
   LDFLAGS="$CBS_OSX_FLAGS" \
   CC_FOR_BUILD="clang -Wno-implicit-function-declaration" \
  ./configure --prefix=$CBS_ROOT --enable-static --disable-shared $assembler \
  --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL && make install
