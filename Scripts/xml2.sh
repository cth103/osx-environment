#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libxml2-2.9.1.tar.gz
cd libxml2-2.9.1
CC="$CBS_CC -isysroot $MACOSX_SDK" CFLAGS="-O2 -I$CBS_ROOT/include" ./configure --without-python --with-zlib=$CBS_ROOT --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
