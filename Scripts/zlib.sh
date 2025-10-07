#!/bin/bash -e

VERSION=1.3.1

tar xJf $CBS_ARCHIVES/zlib-$VERSION.tar.xz
cd zlib-$VERSION
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
