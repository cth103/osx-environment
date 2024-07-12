#!/bin/bash -e

VERSION=1.11.0

tar xJf $CBS_ARCHIVES/libssh2-${VERSION}.tar.xz
cd libssh2-${VERSION}
CFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
