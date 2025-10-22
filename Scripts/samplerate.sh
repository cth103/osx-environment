#!/bin/bash -e
set -e

VERSION=0.2.2

tar xJf $CBS_ARCHIVES/libsamplerate-$VERSION.tar.xz
cd libsamplerate-$VERSION
patch -p1 < $CBS_PATCHES/samplerate.patch
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
awk '/^SUBDIRS/{gsub(/examples/, "")};{print}' < Makefile > Makefile.tmp
mv Makefile.tmp Makefile
make $CBS_PARALLEL
make install

