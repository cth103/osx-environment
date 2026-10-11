#!/bin/bash -e

set -e

VERSION=1.5.0

tar xJf $CBS_ARCHIVES/flac-$VERSION.tar.xz
mkdir -p flac-build
cd flac-build
CMAKE_OSX_ARCHITECTURES="$CBS_CLANG_ARCH" cmake ../flac-$VERSION -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
  -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK \
  -DBUILD_TESTS=OFF
make $CBS_PARALLEL
make install

