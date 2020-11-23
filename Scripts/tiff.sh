#!/bin/bassh -e

tar xzf $CBS_ARCHIVES/tiff-4.0.10.tar.gz
cd tiff-4.0.10
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    ./configure --prefix=$CBS_ROOT --enable-static --disable-shared \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
