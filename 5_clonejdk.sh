#!/bin/bash
set -e

if [[ $TARGET_VERSION -eq 21 ]]; then
    git clone --branch "jdk-21.0.13.1-ga" --depth 1 https://github.com/openjdk/jdk21u openjdk-21
elif [[ $TARGET_VERSION -eq 25 ]]; then
    git clone --revision 48fac6626c605f4679544e3dd24d5ad70561494a --depth 1 https://github.com/openjdk/jdk25u openjdk-25
else
    git clone --branch "jdk-17.0.21.1-ga" --depth 1 https://github.com/openjdk/jdk17u openjdk-17
fi
