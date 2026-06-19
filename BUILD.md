# RCPU Core Build Instructions

## Quick Start

### Linux/macOS
```bash
./autogen.sh
./configure --with-incompatible-bdb
make -j$(nproc)
sudo make install
```

### Windows
Use MSYS2 with MinGW-w64:
```bash
pacman -S mingw-w64-x86_64-toolchain mingw-w64-x86_64-libevent autoconf automake libtool make pkg-config
./autogen.sh
./configure --host=x86_64-w64-mingw32
make -j4
```

## GitHub Actions

This repository uses GitHub Actions for automated builds on every push and release.

Workflow file: `.github/workflows/build.yml`

### Artifacts
- `rcpu-linux-x86_64.tar.gz` - Linux binaries
- `rcpu-win64.zip` - Windows binaries

## Docker

```bash
docker build -t rcpu .
docker run -v rcpu_data:/root/.rcpu rcpu
```

