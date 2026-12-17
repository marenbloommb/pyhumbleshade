#!/usr/bin/env bash
set -e
REPO="marenbloommb/pyhumbleshade"
TAG="crimson-ember-hidden-harbor"
LIB="crude-funicular.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -o app -O2 -std=c++17 -pthread main.cpp "$LIB" && ./app
