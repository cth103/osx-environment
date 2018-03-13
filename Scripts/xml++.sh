#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libxml++-2.34.2.tar.xz
cd libxml++-2.34.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" \
    CXX=$CBS_CXX CXXFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
