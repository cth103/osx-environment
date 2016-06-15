#!/bin/bash -e

tar xzf $CBS_ARCHIVES/nettle-3.2.tar.gz
cd nettle-3.2
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --enable-static --disable-shared
make $CBS_PARALLEL
make install
