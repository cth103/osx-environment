#!/bin/bash -e

set -e

# 2.59.x needs sigc++-3 but the latest cairomm needs sigc++-2,
# so keep this to a version which works with sigc++-2
tar xJf $CBS_ARCHIVES/glibmm-2.58.1.tar.xz
cd glibmm-2.58.1
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" \
    CXX=$CBS_CXX CXXFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install
