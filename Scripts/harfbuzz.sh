#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/harfbuzz-0.9.42.tar.bz2
cd harfbuzz-0.9.42
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXXFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --disable-dependency-tracking
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install

