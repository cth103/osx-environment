#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/cairo-1.16.0.tar.xz
cd cairo-1.16.0
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -Wno-enum-conversion" CPPFLAGS="-I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install

