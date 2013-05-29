#!/bin/bash -e

tar xJf $CBS_ARCHIVES/glibmm-2.28.2.tar.xz
cd glibmm-2.28.2
CXXFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
