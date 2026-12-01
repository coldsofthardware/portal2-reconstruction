#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  SUDO=sudo
else
  SUDO=
fi

$SUDO dpkg --add-architecture i386
$SUDO apt-get update
$SUDO apt-get install -y \
  build-essential gcc-multilib g++-multilib gcc-11-multilib g++-11-multilib \
  python3 python3-pip rsync p7zip-full unzip curl ca-certificates git \
  libc6-dev:i386 zlib1g-dev:i386 libpng-dev:i386 uuid-dev:i386 \
  libgl-dev:i386 libglu1-mesa-dev:i386 libx11-dev:i386 \
  libsdl2-dev:i386 libsdl2-mixer-dev \
  libasound2-dev:i386 libpulse-dev:i386

echo "Ubuntu build dependencies installed"
