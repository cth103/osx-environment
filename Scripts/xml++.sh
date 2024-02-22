#!/bin/bash -e

VERSION=4.0.3

tar xJf $CBS_ARCHIVES/libxml++-$VERSION.tar.xz
cd libxml++-$VERSION

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  cat > cross_file.txt <<EOF
[host_machine]
system = 'darwin'
cpu_family = 'aarch64'
cpu = 'arm'
endian = 'little'
[binaries]
pkgconfig = 'pkg-config'
cmake = 'cmake'
EOF
  cross_file="--cross-file cross_file.txt"
fi

PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $cross_file --prefix=$CBS_ROOT
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install
