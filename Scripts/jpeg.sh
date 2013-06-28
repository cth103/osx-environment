#!/bin/bash -e

tar xzf $CBS_ARCHIVES/jpegsrc.v8d.tar.gz
cd jpeg-8d
./configure CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" --prefix=$CBS_ROOT --enable-static --disable-shared
make $CBS_PARALLEL
make install
