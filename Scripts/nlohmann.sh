#!/bin/bash -e
set -e

VERSION=3.12.0

mkdir -p $CBS_ROOT/include/nlohmann
cp $CBS_ARCHIVES/json.hpp-3.12.0 $CBS_ROOT/include/nlohmann/json.hpp


