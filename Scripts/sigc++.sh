#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libsigc++-2.4.1.tar.xz
cd libsigc++-2.4.1
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" \
    CXX=$CBS_CXX CXXFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking
make $CBS_PARALLEL
make install
