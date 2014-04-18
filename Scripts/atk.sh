#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/atk-2.12.0.tar.xz
cd atk-2.12.0
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --with-iconv=no --disable-dependency-tracking
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install

