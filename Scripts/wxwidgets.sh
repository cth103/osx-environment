#!/bin/bash -e

tar xjf $CBS_ARCHIVES/wxWidgets-2.9.4.tar.bz2
cd wxWidgets-2.9.4
mkdir build-optimised
cd build-optimised

CPPFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" \
  ../configure --prefix=$CBS_ROOT --disable-no_rtti --enable-exceptions --with-osx_cocoa \
  --with-macosx-version-min=$MACOSX_DEPLOYMENT_TARGET --with-macosx-sdk=$MACOSX_SDK \
  --enable-universal-binary=i386,x86_64
make $CBS_PARALLEL
make install
