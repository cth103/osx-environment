#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libpng-1.5.13.tar.xz
cd libpng-1.5.13
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --enable-static --disable-shared
make $CBS_PARALLEL
make install
