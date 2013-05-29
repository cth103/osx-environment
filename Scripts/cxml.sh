#!/bin/bash -e

tar xjf $CBS_ARCHIVES/libcxml-0.03.tar.bz2
cd libcxml-0.03
CXXFLAGS="-I$CBS_ROOT/include" LINKFLAGS="-L$CBS_ROOT/lib" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
