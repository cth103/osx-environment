#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libsndfile-1.0.25.tar.gz
cd libsndfile-1.0.25
patch -p0 < $CBS_PATCHES/sndfile-unnecessary-include.patch
patch -p0 < $CBS_PATCHES/sndfile-disable-examples.patch
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-external-libs --disable-dependency-tracking
make $CBS_PARALLEL
make install
