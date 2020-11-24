#!/bin/bash -e

tar xzf $CBS_ARCHIVES/gettext-0.20.1.tar.gz
cd gettext-0.20.1
CC=$CBS_CC CFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include" \
    CXXFLAGS="$CBS_OSX_FLAGS -O2 -I$CBS_ROOT/include" \
    LDFLAGS="$CBS_OSX_FLAGS" \
    am_cv_func_iconv_works=yes \
    gl_cv_func_memchr_works=yes \
    ac_cv_func_strnlen_working=yes \
    ./configure --prefix=$CBS_ROOT --build=$CBS_BUILD_TRIPLE --host=$CBS_HOST_TRIPLE
make $CBS_PARALLEL
make install
