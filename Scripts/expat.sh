#!/bin/bash -e

tar xJf $CBS_ARCHIVES/expat-2.2.10.tar.xz
cd expat-2.2.10
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
