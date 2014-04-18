#!/bin/bash -e

tar xJf $CBS_ARCHIVES/sord-0.12.0.tar.bz2
cd sord-0.12.0
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LINKFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
