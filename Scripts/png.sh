#!/bin/bash -e
set -e

VERSION=1.6.40

tar xJf $CBS_ARCHIVES/libpng-$VERSION.tar.xz
cd libpng-$VERSION
CPPFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --enable-static --disable-shared \
  --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
