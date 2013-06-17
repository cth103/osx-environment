#!/bin/bash -e

tar xzf $CBS_ARCHIVES/openssl-1.0.1c.tar.gz
mv openssl-1.0.1c openssl_i386
cd openssl_i386
CCFLAGS="-isysroot $MACOS_SDK" ./Configure shared --prefix=$CBS_ROOT -I$CBS_ROOT/include -L$CBS_ROOT/lib darwin64-i386-cc
make $CBS_PARALLEL
cd ..

tar xzf $CBS_ARCHIVES/openssl-1.0.1c.tar.gz
mv openssl-1.0.1c openssl_x86_64
cd openssl_x86_64
CCFLAGS="-isysroot $MACOS_SDK" ./Configure shared --prefix=$CBS_ROOT -I$CBS_ROOT/include -L$CBS_ROOT/lib darwin64-x86_64-cc
make $CBS_PARALLEL
make install
cd ..

lipo -create openssl_i386/libcrypto.1.0.0.dylib openssl_x86_64/libcrypto.1.0.0.dylib -output libcrypto.1.0.0.dylib
lipo -create openssl_i386/libssl.1.0.0.dylib openssl_x86_64/libssl.1.0.0.dylib -output libssl.1.0.0.dylib
cp libcrypto.1.0.0.dylib libssl.1.0.0.dylib $CBS_ROOT/lib/


