#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/flac-1.3.0.tar.xz
cd flac-1.3.0
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXX=$CBS_CXX CXXFLAGS="$CBS_OSX_FLAGS" \
    CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

