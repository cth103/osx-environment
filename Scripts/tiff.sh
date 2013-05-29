#!/bin/bassh -e

tar xzf $CBS_ARCHIVES/tiff-4.0.3.tar.gz
cd tiff-4.0.3
CFLAGS="-I$CBS_ROOT/include" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
