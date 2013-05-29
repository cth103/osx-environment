#!/bin/bash
set -e

tar xzf $CBS_ARCHIVES/vtk-5.8.0.tar.gz
patch -p0 < $CBS_PATCHES/vtk-2-findfreetype.patch
patch -p0 < $CBS_PATCHES/vtk-3-compile-tools.patch
if [ "$CBS_BITS" == "64" ]; then
  cd VTK
  patch -p1 < $CBS_PATCHES/vtk-msys-mingw64.patch
  cd ..
fi

mkdir -p vtk-native-build
cd vtk-native-build
cmake ../VTK -DBUILD_TESTING=FALSE
make -j $CBS_PARALLEL CompileTools
cd ..

rm -rf vtk-build
mkdir -p vtk-build
cd vtk-build

cat > mingw.cmake <<EOF
# the name of the target operating system
SET(CMAKE_SYSTEM_NAME Windows)

# which compilers to use for C and C++
SET(CMAKE_C_COMPILER $CBS_CC)
SET(CMAKE_CXX_COMPILER $CBS_CXX)
SET(CMAKE_RC_COMPILER $CBS_WINDRES)

# here is the target environment located
SET(CMAKE_FIND_ROOT_PATH $CBS_MINGW_ROOT $CBS_ROOT)

# adjust the default behaviour of the FIND_XXX() commands:
# search headers and libraries in the target environment, search
# programs in the host environment
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
EOF

cmake ../VTK/ \
      -C$CBS_PATCHES/vtk-TryRunResults.cmake \
      -DCMAKE_TOOLCHAIN_FILE=$CBS_BUILD/vtk-build/mingw.cmake \
      -DCMAKE_INSTALL_PREFIX=$CBS_ROOT \
      -DBUILD_TESTING=FALSE \
      -DBUILD_SHARED_LIBS=TRUE \
      -DVTKCompileTools_DIR=$CBS_BUILD/vtk-native-build \
      -DVTK_USE_SYSTEM_EXPAT=TRUE \
      -DVTK_USE_SYSTEM_FREETYPE=TRUE \
      -DVTK_USE_SYSTEM_JPEG=TRUE \
      -DVTK_USE_SYSTEM_LIBXML2=TRUE \
      -DVTK_USE_SYSTEM_PNG=TRUE \
      -DVTK_USE_SYSTEM_TIFF=TRUE \
      -DVTK_USE_SYSTEM_ZLIB=TRUE

make $CBS_PARALLEL
make install
