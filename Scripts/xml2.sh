#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libxml2-2.9.1.tar.gz
cd libxml2-2.9.1
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --without-python --with-zlib=$CBS_ROOT --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
