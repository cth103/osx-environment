#!/bin/bash -e

tar xjf $CBS_ARCHIVES/x264-snapshot-*.tar.bz2
cd x264-snapshot-*
if [ "$CBS_VARIANT" == "32" ]; then
  host="--host=i386-apple-darwin"
fi
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --enable-static --disable-shared $host
make $CBS_PARALLEL
make install
