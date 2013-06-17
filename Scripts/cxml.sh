#!/bin/bash -e

tar xjf $CBS_ARCHIVES/libcxml-0.03.tar.bz2
cd libcxml-0.03
CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LINKFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
