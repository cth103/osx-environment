#!/bin/bash -e

# cairomm-1.4.2 requires sigc++ 2.x
tar xJf $CBS_ARCHIVES/libsigc++-2.10.6.tar.xz
cd libsigc++-2.10.6

cross=""
if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
    cat > cross_file.txt <<EOF
[host_machine]
system = 'darwin'
cpu_family = 'aarch64'
cpu = 'arm'
endian = 'little'
[binaries]
cmake = 'cmake'
EOF
    cross="--cross-file cross_file.txt"
fi


PATH=$PATH:$CBS_BUILD_BIN CC=$CBS_CC CXX=$CBS_CXX CFLAGS="$CBS_OSX_FLAGS" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    CXXFLAGS="$CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    $MESON setup builddir $cross --prefix=$CBS_ROOT
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir
PATH=$PATH:$CBS_BUILD_BIN $CBS_BUILD_BIN/ninja -C builddir install
