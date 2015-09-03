#!/bin/bash -e

tar xJf $CBS_ARCHIVES/soxr-0.1.1-Source.tar.xz
mkdir -p soxr-build
cd soxr-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" cmake ../soxr-0.1.1-Source -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
  -DBUILD_TESTS=OFF
make $CBS_PARALLEL
make install
