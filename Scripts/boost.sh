#!/bin/bash -e

tar xjf $CBS_ARCHIVES/boost_1_52_0.tar.bz2
cd boost_1_52_0
./bootstrap.sh --without-icu
echo "using darwin : : g++ : <cxxflags>\"-isysroot $MACOSX_SDK\" : ;" > user-config.jam
./b2 --prefix=$CBS_ROOT $CBS_PARALLEL --user-config=user-config.jam install

