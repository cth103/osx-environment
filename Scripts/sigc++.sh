#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libsigc++-2.3.1.tar.xz
cd libsigc++-2.3.1
CXXFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
