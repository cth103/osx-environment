#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libsndfile-1.0.25.tar.gz
cd libsndfile-1.0.25
patch -p0 < $CBS_PATCHES/sndfile-unnecessary-include.patch
patch -p0 < $CBS_PATCHES/sndfile-disable-examples.patch
# From https://trac.macports.org/changeset/118290
patch -p0 < $CBS_PATCHES/sndfile-link.patch
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make V=1 $CBS_PARALLEL
make install
