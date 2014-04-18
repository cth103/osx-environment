#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/libgnomecanvas-2.30.3.tar.bz2
cd libgnomecanvas-2.30.3
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

