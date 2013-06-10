#!/bin/bash -e

tar xzf $CBS_ARCHIVES/ImageMagick-6.7.7-0.tar.gz
cd ImageMagick-6.7.7-0
CFLAGS="-I$CBS_ROOT/include -isysroot $MACOSX_SDK" LDFLAGS="-L$CBS_ROOT/lib -isysroot $MACOSX_SDK" \
  ./configure --without-x --prefix=$CBS_ROOT --disable-opencl
make $CBS_PARALLEL
make install
