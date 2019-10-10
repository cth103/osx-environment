#!/bin/bash -e

tar xjf $CBS_ARCHIVES/wxWidgets-3.0.4.tar.bz2
cd wxWidgets-3.0.4
patch -p1 < $CBS_PATCHES/wxwidgets-ru-advanced.patch
patch -p0 < $CBS_PATCHES/wxwidgets-osx-zorder.patch
patch -p0 < $CBS_PATCHES/wxwidgets-checkbox-colours.patch
mkdir build-optimised
cd build-optimised

CPPFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" \
  ../configure --prefix=$CBS_ROOT --disable-no_rtti --enable-exceptions --with-osx_cocoa --enable-prefseditor \
  --with-macosx-version-min=$CBS_MACOSX_VERSION --with-macosx-sdk=$CBS_MACOSX_SDK \
  --enable-universal-binary=$CBS_MACOSX_ARCH
make $CBS_PARALLEL
make install
