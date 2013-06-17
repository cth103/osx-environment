#!/bin/bash -e

set -e

mkdir -p glib-2.28.7/src
cd glib-2.28.7
base=`pwd`
cd src

# i386
tar xjf $CBS_ARCHIVES/glib-2.28.7.tar.bz2
mv glib-2.28.7 i386
cd i386
patch -p0 < $CBS_PATCHES/glib-iconv.patch
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="-isysroot $MACOSX_SDK -arch i386" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="-isysroot $MACOSX_SDK -arch i386 -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$base/i386 --with-iconv=no --disable-dependency-tracking
make $CBS_PARALLEL
make install
cd ..

# x86_64
tar xjf $CBS_ARCHIVES/glib-2.28.7.tar.bz2
mv glib-2.28.7 x86_64
cd x86_64
patch -p0 < $CBS_PATCHES/glib-iconv.patch
PATH=$PATH:$CBS_ROOT/bin CC=$CBS_CC CFLAGS="-isysroot $MACOSX_SDK -arch x86_64" CPPFLAGS="-I$CBS_ROOT/include -L$CBS_ROOT/lib" \
    LDFLAGS="-isysroot $MACOSX_SDK -arch x86_64 -L$CBS_ROOT/lib" \
    ./configure --disable-modular-tests --prefix=$base/x86_64 --with-iconv=no --disable-dependency-tracking
make $CBS_PARALLEL
make install
cd ..

# Don't bother with the contents of etc
# Use the 64-bit bin/ directory so that other libraries (e.g. glibmm)
# can run the binaries
cp -r $base/x86_64/bin/* $CBS_ROOT/bin

# Hope that include/ and lib/pkgconfig/ is the same for both archs
mkdir -p $CBS_ROOT/include
cp -r $base/i386/include/* $CBS_ROOT/include
mkdir -p $CBS_ROOT/lib/pkgconfig
for f in $base/i386/lib/pkgconfig/*; do
  # Fix install prefix
  sed -i .backup "s/\/glib-2.28.7\/i386//" $f
  sed -i .backup "s/\/Build//" $f
  cp $f $CBS_ROOT/lib/pkgconfig
done

# recreate lib symlinks
for f in `find $base/i386 -name "*.dylib" -type l`; do
  g=`basename $f`
  rm -f $CBS_ROOT/lib/$g
  ln -s $(readlink $f) $CBS_ROOT/lib/$g
done

# lipo libs together
for f in `find $base/i386 -name "*.dylib" -type f`; do
  g=`basename $f`
  echo "lipo -create $base/i386/lib/$g $base/x86_64/lib/$g -output $CBS_ROOT/lib/$g"
  lipo -create $base/i386/lib/$g $base/x86_64/lib/$g -output $CBS_ROOT/lib/$g
  lipo -info $CBS_ROOT/lib/$g
done

# hack together glibconfig.h
glibconfig=$CBS_ROOT/lib/glib-2.0/include/glibconfig.h
mkdir -p `dirname $glibconfig`
echo "#if defined(__i386__)" > $glibconfig
cat $base/i386/lib/glib-2.0/include/glibconfig.h >> $glibconfig
echo "#elif defined(__x86_64__)" >> $glibconfig
cat $base/x86_64/lib/glib-2.0/include/glibconfig.h >> $glibconfig
echo "#endif" >> $glibconfig





