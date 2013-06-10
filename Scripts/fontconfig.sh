#!/bin/bash -e

tar xjf $CBS_ARCHIVES/fontconfig-2.10.91.tar.bz2
cd fontconfig-2.10.91
CC="$CBS_CC -isysroot $MACOSX_SDK" CFLAGS="-O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT --disable-docs
make $CBS_PARALLEL
make install
