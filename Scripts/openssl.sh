#!/bin/bash -e

tar xzf $CBS_ARCHIVES/openssl-1.0.1c.tar.gz
cd openssl-1.0.1c
CC="$CBS_CC -isysroot $MACOSX_SDK" ./Configure shared --prefix=$CBS_ROOT -I$CBS_ROOT/include -L$CBS_ROOT/lib darwin64-x86_64-cc
make $CBS_PARALLEL
make install

