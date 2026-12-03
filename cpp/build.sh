#!/usr/bin/env bash
# Builds Firmament in C++ on Linux (cmake, a C++17 compiler, libsdl2-dev), with stable-diffusion.cpp built as a shared
# library in SDCPP/build-vulkan (cmake -DSD_VULKAN=ON -DSD_BUILD_SHARED_LIBS=ON; libvulkan-dev and glslc), for NVIDIA
# and AMD alike - or SDCPP/build-cuda (-DSD_CUDA=ON) with ./build.sh cuda.
set -e
cd "$(dirname "$0")"
GPU="${1:-vulkan}"
cmake -B build -DCMAKE_BUILD_TYPE=Release -DSDCPP="${SDCPP:-$HOME/stable-diffusion.cpp}" -DSDCPP_GPU="$GPU" \
      -DSDCPP_BUILD="${SDCPP:-$HOME/stable-diffusion.cpp}/build-$GPU"
cmake --build build -j
echo "Built: build/Firmament"
