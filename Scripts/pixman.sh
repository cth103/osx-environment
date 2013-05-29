#!/bin/bash -e

tar xzf $CBS_ARCHIVES/pixman-0.28.0.tar.gz
cd pixman-0.28.0
PATH=$PATH:$CBS_ROOT/bin CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
