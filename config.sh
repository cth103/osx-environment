# Parameter to pass to make for parallel builds
# (set the number to the number of cores on your machine)
export CBS_PARALLEL="-j8"
export CBS_MACOSX_VERSION=10.6
export CBS_MACOSX_SDK_PREFIX=/carl/osx-environment/SDK
export CBS_MACOSX_SDK_INCLUDE=$CBS_MACOSX_SDK_PREFIX/MacOS.$CBS_MACOSX_VERSION.sdk/usr/include
export CBS_CMAKE="/Applications/CMake.app/Contents/bin/cmake"
