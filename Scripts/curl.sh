#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/curl-7.32.0.tar.bz2
cd curl-7.32.0
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE --with-darwinssl
make $CBS_PARALLEL
make install

