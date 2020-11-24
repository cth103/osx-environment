#!/bin/bash -e

VERSION=0.9.5

tar xJf $CBS_ARCHIVES/libssh-${VERSION}.tar.xz
mkdir -p libssh-build
cd libssh-build
CMAKE_OSX_ARCHITECTURES="$CBS_CLANG_ARCH" $CBS_CMAKE ../libssh-${VERSION} \
  -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK \
  -DOPENSSL_INCLUDE_DIR=$CBS_ROOT/include \
  -DOPENSSL_SSL_LIBRARY=$CBS_ROOT/lib/libssl.dylib -DOPENSSL_CRYPTO_LIBRARY=$CBS_ROOT/lib/libcrypto.dylib
make $CBS_PARALLEL
make install
