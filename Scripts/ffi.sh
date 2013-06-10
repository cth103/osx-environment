#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libffi-3.0.11.tar.gz
cd libffi-3.0.11
CC="$CBS_CC -isysroot $MACOSX_SDK" CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
