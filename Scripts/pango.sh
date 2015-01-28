#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/pango-1.36.3.tar.xz
cd pango-1.36.3
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --disable-dependency-tracking --with-included-modules=yes
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install

