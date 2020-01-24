#!/bin/bash -e

tar xjf $CBS_ARCHIVES/boost_1_72_0.tar.bz2
cd boost_1_72_0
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

