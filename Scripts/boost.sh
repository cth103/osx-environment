#!/bin/bash -e

if [ "$CBS_MACOSX_DEPLOYMENT" == "10.8" ]; then
	# 1.84.0 causes DoM to crash on Mavericks (10.9): see #3018
	VERSION=1_74_0
else
	VERSION=1_89_0
fi

tar xjf $CBS_ARCHIVES/boost_$VERSION.tar.bz2
cd boost_$VERSION

CXX="clang -stdlib=libc++ -lc++" ./bootstrap.sh --without-icu --without-libraries=python,mpi,fiber,coroutine,container

if [ "$CBS_CLANG_ARCH" == "arm64" ]; then
  b2_flags="architecture=arm abi=aapcs"
fi

./b2 --prefix=$CBS_ROOT $CBS_PARALLEL install threading=multi \
  --without-python --without-mpi --without-fiber --without-coroutine --without-container \
  toolset=clang-darwin $b2_flags \
  cflags="$CBS_OSX_FLAGS" \
  cxxflags="-std=c++14 $CBS_OSX_FLAGS" \
  linkflags="$CBS_OSX_FLAGS -Wl,-headerpad_max_install_names"
