#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/cairo-1.12.16.tar.xz
cd cairo-1.12.16
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --disable-dependency-tracking
make $CBS_PARALLEL
make install

