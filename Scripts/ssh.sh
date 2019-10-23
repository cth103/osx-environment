#!/bin/bash -e

VERSION=0.7.4

tar xJf $CBS_ARCHIVES/libssh-${VERSION}.tar.xz
mkdir -p libssh-build
cd libssh-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" $CBS_CMAKE ../libssh-${VERSION} -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK
make $CBS_PARALLEL
make install
