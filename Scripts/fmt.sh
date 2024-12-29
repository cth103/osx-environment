#!/bin/bash -e

VERSION=11.0.2

tar xzf $CBS_ARCHIVES/fmt-$VERSION.tar.gz
cd fmt-$VERSION
CMAKE_OSX_ARCHITECTURES="$CBS_CLANG_ARCH" \
CXX="clang -stdlib=libc++ -lc++" \
  cmake . \
  -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
  -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK
make $CBS_PARALLEL
make install
