#!/bin/bash -e

set -e

VERSION=74_1

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
    cross_build="--with-cross-build=$CBS_BASE/Build/x86_64/10.10/icu/source"
fi

tar xJf $CBS_ARCHIVES/icu4c-$VERSION-src.tgz
cd icu/source
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXXFLAGS="$CBS_OSX_FLAGS" \
    CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib -headerpad_max_install_names" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE $cross_build

make $CBS_PARALLEL
make install

