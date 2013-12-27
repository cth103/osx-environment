#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/glib-2.34.2.tar.xz
cd glib-2.34.2
patch -p1 < $CBS_PATCHES/glib-avail-len.patch
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --with-iconv=no --disable-dependency-tracking
make $CBS_PARALLEL
make install

