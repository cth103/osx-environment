#!/bin/bash -e
set -e

VERSION=1.51.0

tar xJf $CBS_ARCHIVES/pango-$VERSION.tar.xz
cd pango-$VERSION

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  cat > cross_file.txt <<EOF
[host_machine]
system = 'darwin'
cpu_family = 'aarch64'
cpu = 'arm'
endian = 'little'
[binaries]
pkgconfig = 'pkg-config'
EOF
  cross_file="--cross-file cross_file.txt"
fi

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS -std=c++11" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $cross_file --prefix=$CBS_ROOT -Dfontconfig=enabled
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install

