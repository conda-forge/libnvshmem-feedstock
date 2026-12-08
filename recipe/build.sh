#!/bin/bash

set -ex

check-glibc bin/* lib/* bin/examples/* bin/perftest/device/coll/* bin/perftest/device/pt-to-pt/* bin/perftest/host/coll/* bin/perftest/host/init/* bin/perftest/host/pt-to-pt/*

mkdir -p $PREFIX/lib/

cp -rv bin $PREFIX/
cp -rv include $PREFIX/
cp -rv lib/cmake $PREFIX/lib/
cp -rv lib/*nvshmem*.so* $PREFIX/lib
cp -rv lib/*nvshmem*.bc* $PREFIX/lib
cp -rv lib/*nvshmem*.a $PREFIX/lib

# Tile libraries are provided starting with NVSHMEM 3.9.
for file in lib/*nvshmem*.tilelib*; do
    [ -e "$file" ] || continue
    cp -rv "$file" "$PREFIX/lib/"
done
cp -rv share/ $PREFIX/

