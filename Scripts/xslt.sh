#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libxslt-1.1.28.tar.gz
cd libxslt-1.1.28
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
