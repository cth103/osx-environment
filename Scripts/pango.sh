#!/bin/bash -e

tar xzf $CBS_ARCHIVES/pango-1.28.4.tar.gz
cd pango-1.28.4
PATH=$PATH:$CBS_ROOT/bin CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  ./configure --prefix=$CBS_ROOT

PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install
