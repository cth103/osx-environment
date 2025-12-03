#!/bin/bash -e

set -e

VERSION=8.17.0

tar xJf $CBS_ARCHIVES/curl-$VERSION.tar.xz
cd curl-$VERSION
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib -rpath $CBS_ROOT/lib" DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:$CBS_ROOT/lib \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE \
    --with-secure-transport --with-libssh --with-openssl --without-libpsl
make $CBS_PARALLEL
make install

