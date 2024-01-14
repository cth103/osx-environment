#!/bin/bash -e

VERSION=3.4.4

tar xzf $CBS_ARCHIVES/libffi-$VERSION.tar.gz
cd libffi-$VERSION

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  host="aarch64-apple-darwin"
else
  host=$CBS_HOST_TRIPLE
fi

CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS" \
  ./configure --prefix=$CBS_ROOT --disable-dependency-tracking --disable-debug --build=$CBS_BUILD_TRIPLE --host=$host
make $CBS_PARALLEL
make install
