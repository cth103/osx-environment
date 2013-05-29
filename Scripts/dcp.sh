#!/bin/bash -e

tar xjf $CBS_ARCHIVES/libdcp-0.51.tar.bz2
cd libdcp-0.51
CXXFLAGS="-I$CBS_ROOT/include" LINKFLAGS="-L$CBS_ROOT/lib" ./waf configure --prefix=$CBS_ROOT --osx
./waf $CBS_PARALLEL
./waf install
