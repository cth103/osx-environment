#!/bin/bash -e

tar xzf $CBS_ARCHIVES/gettext-0.18.1.1.tar.gz
cd gettext-0.18.1.1
patch -p0 < $CBS_PATCHES/gettext.patch
patch -p0 < $CBS_PATCHES/gettext2.patch
patch -p0 < $CBS_PATCHES/gettext3.patch
patch -p0 < $CBS_PATCHES/gettext-macosx.patch
patch -p0 < $CBS_PATCHES/gettext-10.6-fix.patch
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    am_cv_func_iconv_works=yes \
    gl_cv_func_memchr_works=yes \
    ac_cv_func_strnlen_working=yes \
    ./configure --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install
