#!/bin/bash -e

set -e

VERSION=74_1

if [[ "$CBS_CLANG_ARCH" == "arm64" && "$CBS_BUILD_ARCH" == "x86_64" ]]; then
    cross_build="--with-cross-build=$CBS_BASE/Build/x86_64/11.0/icu/source"
elif [[ "$CBS_CLANG_ARCH" == "x86_64" && "$CBS_BUILD_ARCH" == "aarch64" ]]; then
    cross_build="--with-cross-build=$CBS_BASE/Build/arm64/11.0/icu/source"
fi

echo $CBS_BUILD_TRIPLE $CBS_HOST_TRIPLE
tar xJf $CBS_ARCHIVES/icu4c-$VERSION-src.tgz
cd icu/source
PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS" CXXFLAGS="$CBS_OSX_FLAGS" \
    CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib -headerpad_max_install_names" \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE $cross_build

make $CBS_PARALLEL
make install

