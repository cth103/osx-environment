#!/bin/bash -e

VERSION=1.1.43

set -e

tar xzf $CBS_ARCHIVES/libxslt-$VERSION.tar.xz
cd libxslt-$VERSION
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --without-python --with-libxml-src=$CBS_BUILD/libxml2-2.15.1 \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
