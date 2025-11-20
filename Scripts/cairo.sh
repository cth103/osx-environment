#!/bin/bash -e

VERSION=1.18.4

set -e

tar xJf $CBS_ARCHIVES/cairo-$VERSION.tar.xz
cd cairo-$VERSION
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -Wno-enum-conversion" CPPFLAGS="-I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT -Dfontconfig=enabled -Dfreetype=enabled
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install

