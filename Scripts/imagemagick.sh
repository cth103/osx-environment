#!/bin/bash -e

tar xJf $CBS_ARCHIVES/ImageMagick-7.0.10-31.tar.xz
cd ImageMagick-7.0.10-31

# We get a crash in omp_get_max_threads if we have OpenMP enabled
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" \
CPPFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" \
    CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS" \
    LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" \
    ./configure --without-x --prefix=$CBS_ROOT --disable-opencl --disable-dependency-tracking --disable-openmp --with-png=yes --with-tiff=yes
make $CBS_PARALLEL
make install
