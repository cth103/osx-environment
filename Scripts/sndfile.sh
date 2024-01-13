#!/bin/bash -e

VERSION=1.2.2

tar xJf $CBS_ARCHIVES/libsndfile-$VERSION.tar.xz
cd libsndfile-$VERSION
# From https://trac.macports.org/changeset/118290
patch -p0 < $CBS_PATCHES/sndfile-link.patch
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make V=1 $CBS_PARALLEL
make install
