#!/bin/bash
# diy-part2.sh — 旁路由 IP、默认主题与插件源码定制

set -e

# 1. 修改默认后台 IP 为 192.168.1.252
sed -i 's/192.168.1.1/192.168.1.252/g' package/base-files/files/bin/config_generate

# 2. 修改主机名为 LEDE-Bypass
sed -i 's/OpenWrt/LEDE-Bypass/g' package/base-files/files/bin/config_generate

# 3. 替换为最新版 Argon 主题 (18.06 分支适配 LEDE) 并设为默认主题
rm -rf feeds/luci/themes/luci-theme-argon
rm -rf package/lean/luci-theme-argon
git clone --depth=1 -b 18.06 https://github.com/jerrykuku/luci-theme-argon.git package/luci-theme-argon
git clone --depth=1 https://github.com/jerrykuku/luci-app-argon-config.git package/luci-app-argon-config
sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile
