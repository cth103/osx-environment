#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/rtaudio-4.1.2.tar.gz
cd rtaudio-4.1.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install

