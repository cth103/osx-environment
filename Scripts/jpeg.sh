#!/bin/bash -e

tar xzf $CBS_ARCHIVES/jpegsrc.v8d.tar.gz
cd jpeg-8d
./configure CFLAGS="-I$CBS_ROOT/include" --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
