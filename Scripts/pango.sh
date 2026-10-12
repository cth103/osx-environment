#!/bin/bash -e
set -e

VERSION=1.56.4

tar xJf $CBS_ARCHIVES/pango-$VERSION.tar.xz
cd pango-$VERSION

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS -std=c++11" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT -Dfontconfig=enabled -Dbuild-testsuite=false
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install

