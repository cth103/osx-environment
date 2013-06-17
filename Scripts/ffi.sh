#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libffi-3.0.11.tar.gz
cd libffi-3.0.11
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --disable-dependency-tracking
make $CBS_PARALLEL
make install
