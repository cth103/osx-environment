#!/bin/bash -e

tar xzf $CBS_ARCHIVES/libssh-0.5.2.tar.gz
mkdir -p libssh-build
cd libssh-build
CC="$CBS_CC -isysroot $MACOSX_SDK" cmake ../libssh-0.5.2 -DCMAKE_INSTALL_PREFIX=$CBS_ROOT
make $CBS_PARALLEL
make install
