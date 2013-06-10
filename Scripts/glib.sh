#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/glib-2.28.7.tar.bz2
cd glib-2.28.7
patch -p0 < $CBS_PATCHES/glib-iconv.patch
PATH=$PATH:$CBS_ROOT/bin CC="$CBS_CC -isysroot $MACOSX_SDK" CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  ./configure --disable-modular-tests --prefix=$CBS_ROOT --with-iconv=no
make $CBS_PARALLEL
make install
