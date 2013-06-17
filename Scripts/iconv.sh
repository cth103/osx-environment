#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libiconv-1.14.tar.gz
cd libiconv-1.14
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
