#!/bin/bash -e

set -e

#rm -rf jack2
#git clone git://github.com/jackaudio/jack2.git
#cd jack2
#CFLAGS="-I$CBS_ROOT/include" CXXFLAGS="-I$CBS_ROOT/include" ./waf configure --prefix=$CBS_ROOT build install

tar xjf $CBS_ARCHIVES/jack-audio-connection-kit-0.124.1.tar.gz
cd jack-audio-connection-kit-0.124.1
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    configure --prefix=$CBS_ROOT
patch -p0 < $CBS_PATCHES/jack.patch
patch -p0 < $CBS_PATCHES/jack-2.patch
make $CBS_PARALLEL
make install
