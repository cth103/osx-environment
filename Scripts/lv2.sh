#!/bin/bash -e

tar xJf $CBS_ARCHIVES/lv2-1.8.0.tar.bz2
cd lv2-1.8.0
CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LINKFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
