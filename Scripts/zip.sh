#!/bin/bash -e

# I'm building this static, as the shared libraries cmake spits out
# have their dependencies listed as @rpath/thing.dylib which confuses
# the DCP-o-matic build scripts.  I tried to make fucking cmake do 
# the same as everybody else and list deps with absolute paths but
# I failed.

set -e

VERSION=1.10.1

tar xJf $CBS_ARCHIVES/libzip-$VERSION.tar.xz
cd libzip-$VERSION
patch -p1 < $CBS_PATCHES/libzip.patch
cd ..
mkdir -p libzip-build
cd libzip-build
CMAKE_OSX_ARCHITECTURES="$CBS_CLANG_ARCH" $CBS_CMAKE ../libzip-$VERSION \
   -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK -DBUILD_SHARED_LIBS=FALSE
make $CBS_PARALLEL
make install


