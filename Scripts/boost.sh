#!/bin/bash -e

if [ "$CBS_MACOSX_DEPLOYMENT" == "10.8" ]; then
	# 1.84.0 causes DoM to crash on Mavericks (10.9): see #3018
	VERSION=1_74_0
else
	VERSION=1_84_0
fi

tar xjf $CBS_ARCHIVES/boost_$VERSION.tar.bz2
cd boost_$VERSION

CXX="clang -stdlib=libc++ -lc++" ./bootstrap.sh --without-icu --without-libraries=context,python,mpi,fiber,coroutine,container

if [ "$CBS_CLANG_ARCH" == "x86_64" ]; then
  short_arch=x86
  long_arch=x86_64
else
  short_arch=arm
  long_arch=arm64
fi

cat <<EOF > user-config.jam
using darwin :
: clang++ 
: <address-model>$short_arch
  <architecture>$long_arch
  <toolset>clang
;
EOF

./b2 --prefix=$CBS_ROOT $CBS_PARALLEL --user-config=user-config.jam install threading=multi \
  cflags="$CBS_OSX_FLAGS" \
  cxxflags="-std=c++14 $CBS_OSX_FLAGS" \
  linkflags="$CBS_OSX_FLAGS"
