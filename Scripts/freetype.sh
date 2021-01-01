#!/bin/bash -e

tar xJf $CBS_ARCHIVES/freetype-2.10.4.tar.xz
cd freetype-2.10.4
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" \
    ./configure --enable-shared --with-sysroot=$CBS_ROOT --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
