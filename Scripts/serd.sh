#!/bin/bash -e

tar xJf $CBS_ARCHIVES/serd-0.18.2.tar.bz2
cd serd-0.18.2
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LINKFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" ./waf configure --prefix=$CBS_ROOT
./waf $CBS_PARALLEL
./waf install
