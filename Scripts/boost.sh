#!/bin/bash -e

tar xjf $CBS_ARCHIVES/boost_1_52_0.tar.bz2
cd boost_1_52_0
./bootstrap.sh --without-icu
./b2 --prefix=$CBS_ROOT $CBS_PARALLEL install

