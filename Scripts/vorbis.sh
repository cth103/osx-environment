#!/bin/bash -e
set -e

VERSION=1.3.7

tar xJf $CBS_ARCHIVES/libvorbis-$VERSION.tar.xz
cd libvorbis-$VERSION
# Remove use of -force_cpusubtype_ALL which is only relevent for PowerPC
patch -p1 < $CBS_PATCHES/libvorbis.patch
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install

