#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libxslt-1.1.28.tar.gz
cd libxslt-1.1.28
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --without-python --with-libxml-src=$CBS_BUILD/libxml2-2.9.1 \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
