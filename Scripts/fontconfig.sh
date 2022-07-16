#!/bin/bash -e

tar xjf $CBS_ARCHIVES/fontconfig-2.13.96.tar.xz
cd fontconfig-2.13.96
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  LDFLAGS="$CBS_OSX_FLAGS" \
  ./configure --prefix=$CBS_ROOT --disable-docs --disable-dependency-tracking --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
