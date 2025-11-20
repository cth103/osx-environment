#!/bin/bash -e
set -e

VERSION=3.6.0

tar xzf $CBS_ARCHIVES/openssl-$VERSION.tar.gz
cd openssl-$VERSION

if [ "$CBS_VARIANT" == "32" ]; then
  arch="darwin-i386-cc"
else
  arch="darwin64-$CBS_CLANG_ARCH"
fi

if [ "$CBS_CLANG_ARCH" == "x86_64" -a "$CBS_BUILD_ARCH" == "arm" ]; then
	export CFLAGS=""
fi

CC="$CBS_CC $CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./Configure --prefix=$CBS_ROOT $arch

make -j1
make install

