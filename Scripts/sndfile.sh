#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libsndfile-1.0.25.tar.gz
cd libsndfile-1.0.25
patch -p0 < $CBS_PATCHES/sndfile-unnecessary-include.patch
CC="$CBS_CC -isysroot $MACOSX_SDK" ./configure CFLAGS="-I$CBS_ROOT/include" --prefix=$CBS_ROOT --disable-external-libs
make $CBS_PARALLEL
make install
