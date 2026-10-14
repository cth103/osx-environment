export CBS_CURL=curl
# Parameter to pass to make for parallel builds
# (set the number to the number of cores on your machine)
export CBS_PARALLEL="-j4"
# SDK to build against (not necessarily the minimum deployment version)
export CBS_MACOSX_SDK_VERSION=11.0
export CBS_MACOSX_SDK_PREFIX=/Users/ci/SDK
export CBS_CMAKE="cmake"
export CBS_BUILD_ARCH=x86_64
export CBS_VARIANTS="arm64"

