#!/usr/bin/env bash
# Builds a relocatable Wine tarball: wine-11.23 + Wine Staging + patches/.
set -euo pipefail

VERSION=11.23
SOURCE_SHA256=b3eeee8837383b3eefb65e5b95851a2568d1dc54702cb100207dd0082b1a227f
STAGING_COMMIT=9fbb624cd3dccb18237d7069a3ddb638aadaaa73
NAME=wineforline-$VERSION-amd64-wow64

root=$(cd "$(dirname "$0")" && pwd)
work=$root/build
rm -rf "$work"
mkdir -p "$work/obj"
cd "$work"

curl --proto '=https' --tlsv1.2 -fL --retry 3 "https://dl.winehq.org/wine/source/11.x/wine-$VERSION.tar.xz" -o wine.tar.xz
echo "$SOURCE_SHA256  wine.tar.xz" | sha256sum -c -
tar -xJf wine.tar.xz

git clone --depth 1 --branch "v$VERSION" https://gitlab.winehq.org/wine/wine-staging.git
[[ $(git -C wine-staging rev-parse HEAD) == "$STAGING_COMMIT" ]] || { echo "wine-staging commit mismatch" >&2; exit 1; }
python3 wine-staging/staging/patchinstall.py DESTDIR="$work/wine-$VERSION" --all

for patch in "$root"/patches/*.patch; do
  patch -d "wine-$VERSION" -p1 --fuzz=0 -i "$patch"
done

cd obj
# no -g: debug symbols make the tree several times larger
"../wine-$VERSION/configure" --enable-archs=i386,x86_64 --disable-tests --prefix=/ CFLAGS=-O2 CROSSCFLAGS=-O2
make -j"$(nproc)"
make install-lib DESTDIR="$work/$NAME"

cd "$work"
cp "$root/COPYING.LIB" "$NAME/"
tar -cJf "$NAME.tar.xz" "$NAME"
sha256sum "$NAME.tar.xz"
