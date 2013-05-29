#!/bin/bash -e

tar xzf $CBS_ARCHIVES/ImageMagick-6.7.7-0.tar.gz
cd ImageMagick-6.7.7-0
CFLAGS="-I$CBS_ROOT/include" LDFLAGS="-L$CBS_ROOT/lib" \
  ./configure --without-x --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
