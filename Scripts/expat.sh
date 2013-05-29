#!/bin/bash -e

tar xzf $CBS_ARCHIVES/expat-2.1.0.tar.gz
cd expat-2.1.0
CFLAGS="-O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
