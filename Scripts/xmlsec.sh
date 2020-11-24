#!/bin/bash -e

tar xzf $CBS_ARCHIVES/xmlsec1-1.2.31.tar.gz
cd xmlsec1-1.2.31
PKG_CONFIG_PATH=$CBS_ROOT/lib/pkgconfig CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" PATH=$CBS_ROOT/bin:$PATH \
  ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE --with-openssl=$CBS_ROOT --disable-crypto-dl
make $CBS_PARALLEL
make install
