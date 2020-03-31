# This is being built static, for the same reasons as discussed in
# zip.sh

tar xzf $CBS_ARCHIVES/nanomsg-1.1.5.tar.gz
mkdir nanomsg-build
cd nanomsg-build
CMAKE_OSX_ARCHITECTURES="$CBS_MACOSX_ARCH" $CBS_CMAKE ../nanomsg-1.1.5 \
    -DCMAKE_INSTALL_PREFIX=$CBS_ROOT -DCMAKE_OSX_SYSROOT=$CBS_MACOSX_SDK \
    -DBUILD_SHARED_LIBS=FALSE
make $CBS_PARALLEL
make install



