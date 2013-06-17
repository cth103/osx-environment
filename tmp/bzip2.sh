#!/bin/bash -e

tar xzf $CBS_ARCHIVES/bzip2-1.0.6.tar.gz
cd bzip2-1.0.6

make CC=$CBS_CC CFLAGS="-isysroot $MACOSX_SDK -arch i386 -arch x86_64" LDFLAGS="-arch i386 -arch x86_64" AR=$CBS_AR RANLIB=$CBS_RANLIB \
    -f Makefile-libbz2_so $CBS_PARALLEL

make install PREFIX=$CBS_ROOT -f Makefile-libbz2_so
