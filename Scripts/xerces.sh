#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/xerces-c-3.2.2.tar.bz2
cd xerces-c-3.2.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXXFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

