#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/openssl-1.0.2n.tar.gz
cd openssl-1.0.2n

if [ "$CBS_VARIANT" == "32" ]; then
  arch="darwin-i386-cc"
else
  arch="darwin64-x86_64-cc"
fi

CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./Configure --prefix=$CBS_ROOT $arch

make $CBS_PARALLEL
make install

