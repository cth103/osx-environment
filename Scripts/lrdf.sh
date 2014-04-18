#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/lrdf-0.5.0.tar.gz
cd LRDF-0.5.0
bash autogen.sh
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

