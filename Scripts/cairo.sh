#!/bin/bash -e

tar xJf $CBS_ARCHIVES/cairo-1.12.8.tar.xz
cd cairo-1.12.8
PATH=$PATH:$CBS_ROOT/bin CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  ./configure --prefix=$CBS_ROOT --enable-xlib=no --without-x
make $CBS_PARALLEL
make install
