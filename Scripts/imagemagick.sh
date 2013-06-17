#!/bin/bash -e

tar xzf $CBS_ARCHIVES/ImageMagick-6.7.7-0.tar.gz
cd ImageMagick-6.7.7-0
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" \
    LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" \
    ./configure --without-x --prefix=$CBS_ROOT --disable-opencl --disable-dependency-tracking
make $CBS_PARALLEL
make install
