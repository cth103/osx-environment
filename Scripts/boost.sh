#!/bin/bash -e

tar xjf $CBS_ARCHIVES/boost_1_74_0.tar.bz2
cd boost_1_74_0
patch -p1 < $CBS_PATCHES/boost-macos-warning.patch
pushd tools/build
patch -p1 < $CBS_PATCHES/boost-arm64.patch
popd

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
  cxxflags="-std=c++14 $CBS_OSX_FLAGS" \
  linkflags="$CBS_OSX_FLAGS"
