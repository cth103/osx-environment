#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/aubio-0.4.1.tar.bz2
cd aubio-0.4.1
if [ "$CBS_VARIANT" == "32" ]; then
  patch -p0 < $CBS_PATCHES/aubio-32.patch
else
  patch -p0 < $CBS_PATCHES/aubio-64.patch
fi
./waf configure --prefix=$CBS_ROOT build install

