#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/libogg-1.3.1.tar.gz
cd libogg-1.3.1
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install

