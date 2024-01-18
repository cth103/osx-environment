#!/bin/bash -e

VERSION=9e

tar xzf $CBS_ARCHIVES/jpegsrc.v$VERSION.tar.gz
cd jpeg-$VERSION
./configure CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" --prefix=$CBS_ROOT --enable-static --disable-shared \
  --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
