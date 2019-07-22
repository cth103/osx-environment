#!/bin/bash -e

tar xJf $CBS_ARCHIVES/libssh-0.7.4.tar.xz
mkdir -p libssh-build
cd libssh-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" $CBS_CMAKE ../libssh-0.7.4 -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK
make $CBS_PARALLEL
make install
