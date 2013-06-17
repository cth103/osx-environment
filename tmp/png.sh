#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libpng-1.5.13.tar.xz
cd libpng-1.5.13
CFLAGS="-O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
