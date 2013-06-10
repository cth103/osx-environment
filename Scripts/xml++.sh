#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libxml++-2.34.2.tar.xz
cd libxml++-2.34.2
CC="$CBS_CC -isysroot $MACOSX_SDK" CXX="$CBS_CXX -isysroot $MACOSX_SDK" CXXFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
