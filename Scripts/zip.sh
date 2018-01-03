#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/libzip-1.4.0.tar.xz
mkdir -p libzip-build
cd libzip-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" cmake ../libzip-1.4.0 -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK
make $CBS_PARALLEL
make install

