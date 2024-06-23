#!/bin/bash -e

VERSION=4.0.3

tar xJf $CBS_ARCHIVES/libxml++-$VERSION.tar.xz
cd libxml++-$VERSION

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install
