#!/bin/bash -e

# Since 2.83.1 glib requires macOS 10.13 (High Sierra)
# so don't go too far
VERSION=2.82.5

set -e

tar xJf $CBS_ARCHIVES/glib-$VERSION.tar.xz
cd glib-$VERSION

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    OBJCFLAGS="$CBS_OSX_FLAGS" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install

