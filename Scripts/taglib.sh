#!/bin/bash -e

tar xzf $CBS_ARCHIVES/taglib-1.9.1.tar.gz
cd taglib-1.9.1
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" cmake . -DCMAKE_INSTALL_PREFIX=$CBS_ROOT
make $CBS_PARALLEL
make install
