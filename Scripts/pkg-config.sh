#!/bin/bash -e

set -e

tar xzf $CBS_ARCHIVES/pkg-config-0.29.2.tar.gz
cd pkg-config-0.29.2
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -Wno-int-conversion" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib -Wno-int-conversion" \
    LDFLAGS="$CBS_OSX_FLAGS -L$CBS_ROOT/lib" \
    ./configure --prefix=$CBS_ROOT --with-internal-glib
make $CBS_PARALLEL
make install

