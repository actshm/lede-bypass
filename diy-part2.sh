#!/bin/bash
# diy-part2.sh — 旁路由 IP、默认主题与主机名定制

set -e

# 1. 修改默认后台 IP 为 192.168.1.252
sed -i 's/192.168.1.1/192.168.1.252/g' package/base-files/files/bin/config_generate

# 2. 修改主机名为 LEDE-Bypass
sed -i 's/OpenWrt/LEDE-Bypass/g' package/base-files/files/bin/config_generate

# 3. 将默认主题设为 Argon（使用 LEDE 自带与当前 LuCI 版本匹配的 Argon 包）
if [ -f feeds/luci/collections/luci/Makefile ]; then
  sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile
fi
if [ -f feeds/luci/collections/luci-light/Makefile ]; then
  sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci-light/Makefile
fi
