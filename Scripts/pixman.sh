#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/pixman-0.32.2.tar.gz
cd pixman-0.32.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --disable-dependency-tracking
make $CBS_PARALLEL
make install

