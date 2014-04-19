#!/bin/bash -e

set -e

tar xjf $CBS_ARCHIVES/rubberband-1.8.1.tar.bz2
cd rubberband-1.8.1
patch -p0 < $CBS_PATCHES/rubberband.patch
make $CBS_PARALLEL -f Makefile.osx static
make -f Makefile.osx install

