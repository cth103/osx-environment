#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libxml++-2.34.2.tar.xz
cd libxml++-2.34.2
CXXFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
