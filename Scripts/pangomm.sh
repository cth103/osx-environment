#!/bin/bash -e
set -e

VERSION=2.50.2

tar xJf $CBS_ARCHIVES/pangomm-$VERSION.tar.xz
cd pangomm-$VERSION

sed -i '' "9i\\
  dirs: \'$CBS_ROOT/lib\',
" tools/extra_defs_gen/meson.build

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $CBS_CROSS_FILE --prefix=$CBS_ROOT
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install

