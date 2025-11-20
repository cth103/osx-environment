#!/bin/bash -e

extra_configure=""
extra_cppflags=""
extra_ldflags=""
if [ "$CBS_MACOSX_DEPLOYMENT" == "10.8" ]; then
  tar xjf $CBS_ARCHIVES/wxWidgets-3.0.5.tar.bz2
  cd wxWidgets-3.0.5
  patch -p0 < $CBS_PATCHES/wxwidgets-change-install-names_3.0.5.patch
  extra_configure="--disable-precomp-headers"
  extra_cppflags="$CBS_OSX_FLAGS -Wno-implicit-function-declaration"
  extra_ldflags="$CBS_OSX_FLAGS"
else
  VERSION=3.3.1
  tar xjf $CBS_ARCHIVES/wxWidgets-$VERSION.tar.bz2
  cd wxWidgets-$VERSION
  patch -p0 < $CBS_PATCHES/wxwidgets-host-suffix.patch
  # XCode 12.2's install_name_tool doesn't do the "right thing" when given a symlink;
  # it copies the file so the symlink is lost.  This screws up linking as the same
  # library is linked multiple times.  See:
  # http://mac-os-forge.2317878.n4.nabble.com/install-name-tool-problem-with-symlinks-on-Xcode-12-2-td406984.html
  patch -p0 < $CBS_PATCHES/wxwidgets-change-install-names.patch
fi

mkdir build-optimised
cd build-optimised

export PATH=$PATH:$CBS_BUILD_BIN
CPPFLAGS="-I$CBS_ROOT/include $extra_cppflags" LDFLAGS="-L$CBS_ROOT/lib $extra_ldflags -lz" \
  ../configure --prefix=$CBS_ROOT --disable-no_rtti --enable-exceptions --with-osx_cocoa --enable-prefseditor \
  --with-macosx-version-min=$CBS_MACOSX_DEPLOYMENT --with-macosx-sdk=$CBS_MACOSX_SDK \
  --enable-macosx-arch=$CBS_CLANG_ARCH --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE \
  $extra_configure
make $CBS_PARALLEL
make -C ../locale allmo
make install
