#!/bin/bash -e

tar xjf $CBS_ARCHIVES/glib-2.28.7.tar.bz2
cd glib-2.28.7
PATH=$PATH:$CBS_ROOT/bin CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" ./configure --disable-modular-tests --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
