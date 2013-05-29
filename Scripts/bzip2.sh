#!/bin/bash -e

tar xzf $CBS_ARCHIVES/bzip2-1.0.6.tar.gz
cd bzip2-1.0.6
make CC=$CBS_CC AR=$CBS_AR RANLIB=$CBS_RANLIB $CBS_PARALLEL
make install PREFIX=$CBS_ROOT 
