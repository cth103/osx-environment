#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libiconv-1.14.tar.gz
cd libiconv-1.14
CFLAGS="-I$CBS_ROOT/include" CXXFLAGS="-I$CBS_ROOT/include" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
