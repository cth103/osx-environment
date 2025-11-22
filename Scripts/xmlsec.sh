#!/bin/bash -e

VERSION=1.3.9

set -e

tar xzf $CBS_ARCHIVES/xmlsec1-$VERSION.tar.gz
cd xmlsec1-$VERSION
PKG_CONFIG_PATH=$CBS_ROOT/lib/pkgconfig CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" PATH=$CBS_ROOT/bin:$PATH \
  ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE \
  --with-openssl=$CBS_ROOT \
  --with-libxml=$CBS_ROOT \
  --with-libxslt=$CBS_ROOT \
  --disable-crypto-dl
make $CBS_PARALLEL
make install
