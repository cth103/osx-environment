#!/bin/bash -e

tar xjf $CBS_ARCHIVES/zlib-1.2.7.tar.bz2
cd zlib-1.2.7
CC="$CBS_CC -isysroot $MACOSX_SDK" ./configure --prefix=$CBS_ROOT
make CFLAGS="-I$CBS_ROOT/include" 
INCLUDE_PATH=$CBS_ROOT/include BINARY_PATH=$CBS_ROOT/bin LIBRARY_PATH=$CBS_ROOT/lib PREFIX=$CBS_ROOT make install SHARED_MODE=1
