#!/bin/bash -e

tar xjf $CBS_ARCHIVES/fontconfig-2.10.91.tar.bz2
cd fontconfig-2.10.91
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  LDFLAGS="$CBS_OSX_FLAGS" \
  ./configure --prefix=$CBS_ROOT --disable-docs --disable-dependency-tracking
make $CBS_PARALLEL
make install
