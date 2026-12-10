#!/usr/bin/env bash
set -e
LIB="caramel-fuse.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/hellojolieb/opaqueclosetlab/releases/download/frosty-badger-hidden-harbor/caramel-fuse.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
