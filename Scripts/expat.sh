#!/bin/bash -e

tar xzf $CBS_ARCHIVES/expat-2.1.0.tar.gz
cd expat-2.1.0
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
