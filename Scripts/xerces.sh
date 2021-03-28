#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/xerces-c-3.2.3.tar.xz
cd xerces-c-3.2.3
patch -p0 < $CBS_PATCHES/xerces-cross-compile.patch

PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXXFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install

