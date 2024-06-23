#!/bin/bash -e
set -e

VERSION=1.6.40

tar xJf $CBS_ARCHIVES/libpng-$VERSION.tar.xz
cd libpng-$VERSION

if [ "$CBS_CONFIGURE_ARCH" == "x86_64" ]; then
	# Apparently needed becauase there isn't a prefixed gcc to match --host
	export CFLAGS="-arch x86_64";
fi

CPPFLAGS="-O2 $CBS_OSX_FLAGS -I$CBS_ROOT/include -L$CBS_ROOT/lib" \
  LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT --enable-static --disable-shared \
  --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
