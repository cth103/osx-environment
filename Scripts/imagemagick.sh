#!/bin/bash -e

tar xzf $CBS_ARCHIVES/ImageMagick-6.7.7-0.tar.gz
cd ImageMagick-6.7.7-0

# We get a crash in omp_get_max_threads if we have OpenMP enabled
CFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS -I$CBS_MACOSX_SDK/usr/X11/include" \
CPPFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS -I$CBS_MACOSX_SDK/usr/X11/include" \
    CXXFLAGS="-I$CBS_ROOT/include $CBS_OSX_FLAGS -I$CBS_MACOSX_SDK/usr/X11/include" \
    LDFLAGS="-L$CBS_ROOT/lib $CBS_OSX_FLAGS" \
    ./configure --without-x --prefix=$CBS_ROOT --disable-opencl --disable-dependency-tracking --disable-openmp
make $CBS_PARALLEL
make install
