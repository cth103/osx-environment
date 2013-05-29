#!/bin/bash -e

name=ffmpeg-20130215-git-4a6fa79

7z -y x $CBS_ARCHIVES/$name-win$CBS_BITS-dev.7z
7z -y x $CBS_ARCHIVES/$name-win$CBS_BITS-shared.7z

mkdir -p $CBS_ROOT/include $CBS_ROOT/lib $CBS_ROOT/bin $CBS_ROOT/licenses $CBS_ROOT/lib/pkgconfig

cp -r $name-win$CBS_BITS-dev/include/* $CBS_ROOT/include
cp -r $name-win$CBS_BITS-dev/lib/* $CBS_ROOT/lib
cp -r $name-win$CBS_BITS-dev/licenses/* $CBS_ROOT/licenses
cp $name-win$CBS_BITS-shared/bin/* $CBS_ROOT/bin

mkdir -p $CBS_ROOT/lib/pkgconfig
cd $CBS_ROOT/lib/pkgconfig


