#!/bin/bash -e

tar xjf $CBS_ARCHIVES/boost_1_74_0.tar.bz2
cd boost_1_74_0
patch -p1 < $CBS_PATCHES/boost-macos-warning.patch
./bootstrap.sh --without-icu --without-libraries=context --without-libraries=python --without-libraries=mpi 
echo "using darwin : : g++ : <cxxflags>\"-isysroot $CBS_MACOSX_SDK\" <linkflags>\"-isysroot $CBS_MACOSX_SDK\" : ;" > user-config.jam

if [ "$CBS_MACOSX_ARCH" == "i386" ]; then
  am=32
else
  am=64
fi

./b2 --prefix=$CBS_ROOT $CBS_PARALLEL --user-config=user-config.jam \
    architecture=x86 address-model=$am pch=off \
    install

