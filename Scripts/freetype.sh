#!/bin/bash -e

tar xzf $CBS_ARCHIVES/freetype-2.4.10.tar.gz
cd freetype-2.4.10
CC="$CBS_CC -isysroot $MACOSX_SDK" CFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" ./configure --enable-shared --with-sysroot=$CBS_ROOT --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
