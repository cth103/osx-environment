#!/bin/bash -e

tar xjf $CBS_ARCHIVES/x264-git-0480cb05fa188d37ae87e8f4fd8f1aea3711f7ee.tar.bz2
cd x264
if [ "$CBS_VARIANT" == "32" ]; then
  host="--host=i386-apple-darwin"
elif [ "$CBS_CLANG_ARCH" == "x86_64" ]; then
  host="--host=x86_64-apple-darwin"
elif [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  host="--host=arm64-apple-darwin"
  asflags="$CBS_OSX_FLAGS"
fi
CFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include" LDFLAGS="$CBS_OSX_FLAGS" ASFLAGS=$asflags \
  ./configure --prefix=$CBS_ROOT --enable-static --disable-shared $host
make $CBS_PARALLEL
make install
