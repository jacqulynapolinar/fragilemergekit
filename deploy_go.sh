#!/usr/bin/env bash
set -e
LIB="round-kayak.a"
wget -O "$LIB" -q --timeout=15 --tries=3 "https://github.com/jacqulynapolinar/fragilemergekit/releases/download/hidden-delta-clever-anchor/round-kayak.a"
g++ -o app -std=c++17 -pthread -O2 main.cpp "$LIB" && ./app
