#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libssh-0.5.2.tar.gz
mkdir -p libssh-build
cd libssh-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" cmake ../libssh-0.5.2 -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
  -DZLIB_INCLUDE_DIR=$CBS_MACOSX_SDK_INCLUDE \
  -DOPENSSL_INCLUDE_DIR=$CBS_MACOSX_SDK_INCLUDE
make $CBS_PARALLEL
make install
