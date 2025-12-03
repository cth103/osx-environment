#!/bin/bash -e

# 0.42.2 will not build on arm because the assembly is somehow
# incompatible with llvm; see
# https://gitlab.freedesktop.org/pixman/pixman/-/commit/67490a8bc12647a78d92f62f0af50cd7f4146ca1?merge_request_iid=71

VERSION=0.40.0

set -e

tar xzf $CBS_ARCHIVES/pixman-$VERSION.tar.gz
cd pixman-$VERSION
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -Wno-incompatible-function-pointer-types" \
	CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$CBS_ROOT --disable-dependency-tracking \
    --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install

