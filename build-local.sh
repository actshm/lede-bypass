#!/bin/bash
# 本地 Ubuntu/Debian (22.04+) 一键编译脚本

set -e
WORKDIR="$(cd "$(dirname "$0")" && pwd)"

if [ ! -d "$WORKDIR/openwrt" ]; then
  git clone --depth=1 https://github.com/coolsnowwolf/lede.git "$WORKDIR/openwrt"
fi

cd "$WORKDIR/openwrt"
git pull

chmod +x "$WORKDIR/diy-part1.sh" "$WORKDIR/diy-part2.sh"
"$WORKDIR/diy-part1.sh"
./scripts/feeds update -a
./scripts/feeds install -a

"$WORKDIR/diy-part2.sh"
rm -rf files
cp -r "$WORKDIR/files" ./
chmod +x files/etc/uci-defaults/99-bypass-router

cp "$WORKDIR/.config" .config
make defconfig
make download -j"$(nproc)"
make -j"$(nproc)" || make -j1 V=s

echo "编译完成，镜像位于：$WORKDIR/openwrt/bin/targets/x86/64/"
