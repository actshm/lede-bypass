#!/bin/bash
# diy-part1.sh — 添加 PassWall 官方 feeds

set -e

if ! grep -q "passwall_packages" feeds.conf.default; then
  echo "src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main" >> feeds.conf.default
fi

if ! grep -q "passwall_luci" feeds.conf.default; then
  echo "src-git passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main" >> feeds.conf.default
fi
