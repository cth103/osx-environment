#!/bin/bash -e

tar xJf $CBS_ARCHIVES/sratom-0.4.4.tar.bz2
cd sratom-0.4.4
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LINKFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
