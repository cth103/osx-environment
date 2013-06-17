#!/bin/bash -e

tar xJf $CBS_ARCHIVES/gdk-pixbuf-2.24.1.tar.xz
cd gdk-pixbuf-2.24.1
CFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib $CBS_OSX_FLAGS" LDFLAGS="$CBS_OSX_FLAGS" ./configure --prefix=$CBS_ROOT
PATH=$PATH:$CBS_ROOT/bin make $CBS_PARALLEL
make install
