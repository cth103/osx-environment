#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/glibmm-2.34.1.tar.xz
cd glibmm-2.34.1
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" \
    CXX=$CBS_CXX CXXFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install
