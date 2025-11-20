#!/bin/bash -e

VERSION=2.5.4

set -e

tar xzf $CBS_ARCHIVES/libtool-$VERSION.tar.gz
cd libtool-$VERSION
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" \
  ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
