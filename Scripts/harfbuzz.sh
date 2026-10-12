#!/bin/bash -e
set -e

VERSION=12.2.0

tar xJf $CBS_ARCHIVES/harfbuzz-$VERSION.tar.xz
cd harfbuzz-$VERSION

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT -Dcoretext=enabled
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install
