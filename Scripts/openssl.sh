#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/openssl-1.1.1h.tar.gz
cd openssl-1.1.1h
patch -p1 < $CBS_PATCHES/openssl-arm64.patch

if [ "$CBS_VARIANT" == "32" ]; then
  arch="darwin-i386-cc"
else
  arch="darwin64-$CBS_CLANG_ARCH-cc"
fi

CC="$CBS_CC $CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./Configure --prefix=$CBS_ROOT $arch

make -j1
make install

