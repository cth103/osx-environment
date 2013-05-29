#!/bin/bash -e

git clone $CBS_REPOS/ffmpeg
cd ffmpeg
git submodule init
git submodule update
cd ffmpeg

./configure \
  --extra-cflags="-I$CBS_ROOT/include" --extra-ldflags="-L$CBS_ROOT/lib" \
  --enable-bzlib --enable-zlib \
  --enable-shared --enable-postproc --enable-gpl --disable-libopenjpeg --disable-indevs --disable-outdevs \
  --prefix=$CBS_ROOT
make $CBS_PARALLEL
make install

