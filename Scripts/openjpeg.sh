#!/bin/bash -e

tar xzf $CBS_ARCHIVES/openjpeg-1.5.0.tar.gz
patch -p1 < $CBS_PATCHES/openjpeg-opt.patch
cd openjpeg-1.5.0
patch -p1 < $CBS_PATCHES/openjpeg-bug1.patch
patch -p1 < $CBS_PATCHES/openjpeg-exceptions.patch
CLAGS="-O3 -I$CBS_ROOT/include LDFLAGS="-L$CBS_ROOT/lib \
   ./configure --prefix=$CBS_ROOT --disable-lcms1 --disable-lcms2 --disable-tiff
sed -i "s/applications//g" Makefile
make $CBS_PARALLEL
make install
