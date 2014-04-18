#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/gdk-pixbuf-2.28.2.tar.xz
cd gdk-pixbuf-2.28.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --with-iconv=no --disable-dependency-tracking
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install

