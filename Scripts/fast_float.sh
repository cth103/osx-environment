#!/bin/bash -e

VERSION=8.1.0

tar xzf $CBS_ARCHIVES/fast_float-$VERSION.tar.gz
cd fast_float-$VERSION
CMAKE_OSX_ARCHITECTURES="$CBS_CLANG_ARCH" \
CXX="clang -stdlib=libc++ -lc++" \
  cmake . \
  -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
  -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK
make $CBS_PARALLEL
make install
