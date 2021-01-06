#!/bin/bash -e

tar xjf $CBS_ARCHIVES/wxWidgets-3.0.4.tar.bz2
cd wxWidgets-3.0.4
patch -p1 < $CBS_PATCHES/wxwidgets-ru-advanced.patch
patch -p0 < $CBS_PATCHES/wxwidgets-osx-zorder.patch
patch -p0 < $CBS_PATCHES/wxwidgets-checkbox-colours.patch
patch -p0 < $CBS_PATCHES/wxwidgets-host-suffix.patch
# XCode 12.2's install_name_tool doesn't do the "right thing" when given a symlink;
# it copies the file so the symlink is lost.  This screws up linking as the same
# library is linked multiple times.  See:
# http://mac-os-forge.2317878.n4.nabble.com/install-name-tool-problem-with-symlinks-on-Xcode-12-2-td406984.html
patch -p0 < $CBS_PATCHES/wxwidgets-change-install-names.patch
mkdir build-optimised
cd build-optimised

CPPFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" \
  ../configure --prefix=$CBS_ROOT --disable-no_rtti --enable-exceptions --with-osx_cocoa --enable-prefseditor \
  --with-macosx-version-min=$CBS_MACOSX_DEPLOYMENT --with-macosx-sdk=$CBS_MACOSX_SDK \
  --enable-universal-binary=$CBS_CLANG_ARCH --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
