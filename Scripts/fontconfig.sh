#!/bin/bash -e

VERSION=2.15.0

tar xjf $CBS_ARCHIVES/fontconfig-$VERSION.tar.xz
cd fontconfig-$VERSION
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  LDFLAGS="$CBS_OSX_FLAGS" \
  ac_cv_func_mkostemp="no" \
  ./configure --prefix=$CBS_ROOT --disable-docs --disable-dependency-tracking --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
