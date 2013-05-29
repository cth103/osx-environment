#!/bin/bash -e

tar xJf $CBS_ARCHIVES/atk-2.0.1.tar.xz
cd atk-2.0.1
PATH=$PATH:$CBS_ROOT/bin CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --prefix=$CBS_ROOT
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install
