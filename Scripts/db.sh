#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/db-5.3.21.tar.gz
cd db-5.3.21/
patch src/dbinc/atomic.h < $CBS_PATCHES/db.patch
cd build_unix
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ../dist/configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

