#!/bin/bash -e

tar xzf $CBS_ARCHIVES/zlib-1.2.11.tar.gz
cd zlib-1.2.11
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
