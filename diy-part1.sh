#!/bin/bash
# diy-part1.sh — 添加 PassWall 与 Argon 主题 feeds

set -e

# 添加 PassWall 依赖包与主程序 feed
if ! grep -q "passwall_packages" feeds.conf.default; then
  echo "src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main" >> feeds.conf.default
fi

if ! grep -q "passwall " feeds.conf.default; then
  echo "src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main" >> feeds.conf.default
fi
