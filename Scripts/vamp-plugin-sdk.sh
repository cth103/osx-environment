#!/bin/bash -e

set -e

tar xJf $CBS_ARCHIVES/vamp-plugin-sdk-2.5.tar.gz
cd vamp-plugin-sdk-2.5
make $CBS_PARALLEL -f build/Makefile.osx sdk
cp *.dylib $CBS_ROOT/lib
cp -r vamp-sdk $CBS_ROOT/include
cp -r vamp-hostsdk $CBS_ROOT/include
cp -r vamp $CBS_ROOT/include
sed "s,%PREFIX%,$CBS_ROOT," pkgconfig/vamp-sdk.pc.in > $CBS_ROOT/lib/pkgconfig/vamp-sdk.pc
sed "s,%PREFIX%,$CBS_ROOT," pkgconfig/vamp-hostsdk.pc.in > $CBS_ROOT/lib/pkgconfig/vamp-hostsdk.pc
make install

