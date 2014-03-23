#!/bin/bash -e

tar xzf $CBS_ARCHIVES/xmlsec1-1.2.19.tar.gz
cd xmlsec1-1.2.19
PKG_CONFIG_PATH=/usr/lib/pkgconfig CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" PATH=$CBS_ROOT/bin:$PATH ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
