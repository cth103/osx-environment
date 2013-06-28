#!/bin/bash -e

tar xjf $CBS_ARCHIVES/wxWidgets-2.9.4.tar.bz2
cd wxWidgets-2.9.4
mkdir build-optimised
cd build-optimised

CPPFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" \
  ../configure --prefix=$CBS_ROOT --disable-no_rtti --enable-exceptions --with-osx_cocoa \
  --with-macosx-version-min=$CBS_MACOSX_VERSION --with-macosx-sdk=$CBS_MACOSX_SDK \
  --enable-universal-binary=$CBS_MACOSX_ARCH
make $CBS_PARALLEL
make install
