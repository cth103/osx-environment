#!/bin/bash

set -e

tar xzf $CBS_ARCHIVES/libtool-2.4.2.tar.gz
cd libtool-2.4.2
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" \
  ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
